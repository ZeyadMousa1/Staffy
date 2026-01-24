class UserController < ApplicationController
  skip_before_action :authorize_request, only: [:create]

  def create
    user, token = RegisterUser.new(user_params: user_params, device_id: params[:device_id], company_params: company_params).call
    render json: { user: UserSerializer.new(user), token: token}, status: :created if user.persisted? && token.present?
  end

  private

  def user_params
    params.require(:user).permit(%i[name email password password_confirmation title phone_number company_id])
  end

  def company_params
    params.require(:user).permit(company_attributes: %i[name timezone start_day])[:company_attributes]
  end
end
