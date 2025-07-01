class SubscriptionsController < ApplicationController
  def show
    if @user.subscription
      render json: {
        id: @user.subscription.id,
        external_id: @user.subscription.external_id,
        status: @user.subscription.status,
        level: @user.subscription.level,
        created_at: @user.subscription.created_at,
        updated_at: @user.subscription.updated_at
      }
    else
      render json: { error: 'No subscription found for this user' }, status: :not_found
    end
  end

  def create
    # Check if user already has a subscription
    if @user.subscription
      render json: { error: 'User already has a subscription' }, status: :unprocessable_entity
      return
    end

    # Validate required parameters
    unless params[:level] && ['lite', 'premium'].include?(params[:level])
      render json: { error: 'Level must be either "lite" or "premium"' }, status: :bad_request
      return
    end

    begin
      # Create subscription in payment processor
      payment_service = PaymentProcessingService.new
      payment_response = payment_service.create_subscription(
        user_id: @user.id,
        level: params[:level]
      )

      # Create local subscription record
      subscription = @user.build_subscription(
        external_id: payment_response[:id],
        status: payment_response[:status],
        level: params[:level]
      )

      if subscription.save
        render json: {
          id: subscription.id,
          external_id: subscription.external_id,
          status: subscription.status,
          level: subscription.level,
          created_at: subscription.created_at,
          updated_at: subscription.updated_at
        }, status: :created
      else
        render json: { error: subscription.errors.full_messages }, status: :unprocessable_entity
      end
    rescue => e
      render json: { error: 'Failed to create subscription' }, status: :internal_server_error
    end
  end

  private

  def subscription_params
    params.permit(:level)
  end
end 