class BooksController < ApplicationController
    before_action :authenticate_user!
  
  def index
    @books = current_user.books
  end
  def new
    @book = Book.new
  end

  def create
    @book = current_user.books.build(book_params)
    @book.due_date = Date.today + 14.days  # 登録日から2週間後を自動計算
    if @book.save
      redirect_to books_path, notice: "本を登録しました！"
    else
      render :new
    end
  end
  def destroy
    @book = current_user.books.find(params[:id]) # 自分の本だけ削除可能
    @book.destroy
    redirect_to books_path, notice: "返却しました！"
  end

  private

  def book_params
    params.require(:book).permit(:title)
  end
end
