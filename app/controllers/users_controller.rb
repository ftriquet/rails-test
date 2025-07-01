class UsersController < ApplicationController
  def show
    render json: { 
      user_id: @user.id,
      created_at: @user.created_at,
      updated_at: @user.updated_at
    }
  end
  private

  def load_user
    return unless params[:id]

    @user = User.find_by(id: params[:id])
    unless @user
      render json: { error: 'User not found' }, status: :not_found
    end
  end
end 