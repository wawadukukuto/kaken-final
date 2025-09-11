class HomeController < ApplicationController
  def top
    @user=User.find_by(id:params[:id])
  end
  def login
  end
  def signup
  end
   

end
