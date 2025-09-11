class DueSoonMailerJob < ApplicationJob
  queue_as :default

  def perform
    # 今日から2日後が返却日の本を探す
    books = Book.where(due_date: Date.today + 2)
    books.each do |book|
      BookMailer.due_soon_email(book).deliver_now
    end
  end
end
