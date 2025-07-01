class ApplicationController < ActionController::API
  before_action :load_user

  private

  def load_user
    return unless params[:user_id]

    @user = User.find_by(id: params[:user_id])
    unless @user
      render json: { error: 'User not found' }, status: :not_found
    end
  end
end
