require "yaml"

path = Rails.root.join("db", "seed_data", "teachers.yml")
if File.exist?(path)
  teachers = YAML.load_file(path)

  teachers.each do |t|
    teacher = Teacher.find_or_initialize_by(barcode_number: t["barcode_number"])
    teacher.subject = t["subject"]
    teacher.name = t["name"]
    teacher.save!
  end
end
