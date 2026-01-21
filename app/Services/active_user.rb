class ActiveUser
  def initialize(**params)
    @activate_params = params[:active_params]
    @user = User.find(params[:user_id])
  end

  def call
    raise "Invalid activation token" unless @user.authenticated?(:activation, @activate_params[:activation_token])
    raise "User already activated" if @user.activated?
    User.transaction do
      update_password
      active_user
    end
  end

  private
  def active_user
    @user.activate
  end
  def update_password
    @user.update!(password: @activate_params[:password], confirmation_password: @activate_params[:confirmation_password])
  end
end