class HelloController < ActionController::API
  def index
    render json: { message: "All is well from Rails on Lambda!", time: Time.now.utc }
  end
end
