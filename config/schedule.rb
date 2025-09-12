every 1.day, at: '9:00 am' do
  runner "DueSoonMailerJob.perform_now"
end
