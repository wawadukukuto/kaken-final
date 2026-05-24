class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :books, dependent: :destroy       
         
  enum :role, { student: 0, teacher: 1 }

  belongs_to :teacher, optional: true

  # 作成後に barcode を変えない（事故防止）
  attr_readonly :barcode_number

  SCHOOL_PREFIX = "7600"
  VALID_ADMISSION_YEARS = [2023, 2024, 2025].freeze

  FIRST_YEAR_CLASS_STARTS = {
    2025 => [1, 35, 68, 106, 137],
    2024 => [1, 38, 74, 107, 142],
    2023 => [1, 39, 76, 109, 149]
  }.freeze

  before_validation :assign_barcode_number, on: :create

  validates :role, presence: true
  validates :barcode_number, presence: true, uniqueness: true

  with_options if: :student? do
    validates :admission_year, inclusion: { in: VALID_ADMISSION_YEARS }
    validates :first_year_class_no, inclusion: { in: 1..5 }
    validates :first_year_number_in_class, numericality: { only_integer: true, greater_than_or_equal_to: 1 }
  end

  with_options if: :teacher? do
    validates :teacher_id, presence: true
  end

  private

  def assign_barcode_number
    return if barcode_number.present?

    if teacher?
      self.barcode_number = teacher&.barcode_number
      return
    end

    starts = FIRST_YEAR_CLASS_STARTS[admission_year]
    return if starts.nil?

    klass = first_year_class_no.to_i
    no    = first_year_number_in_class.to_i

    start = starts[klass - 1]
    roster = start + (no - 1)

    self.barcode_number = "#{SCHOOL_PREFIX}#{admission_year}#{roster.to_s.rjust(4, '0')}"
  end
end

