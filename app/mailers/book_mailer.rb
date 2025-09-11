class BookMailer < ApplicationMailer
    default from: "noreply@example.com" # 送信元アドレス

  def due_soon_email(book)
    @book = book
    @user = book.user
    mail(to: @user.email, subject: "返却日が近づいています")
  end
end
