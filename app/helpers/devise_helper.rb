module DeviseHelper
  def devise_error_messages!
    render 'users/shared/error_messages', resource: resource
  end
end
