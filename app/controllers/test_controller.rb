class TestController < ApplicationController
  def show
    user = User.find_by(id: params[:user_id])
    if user
      render json: { message: "User loaded successfully", user_id: user.id }
    else
      render json: { error: "User not found" }, status: :not_found
    end
  end
end 