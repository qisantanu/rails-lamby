class HelloController < ActionController::API
  def index
    render json: { message: "Hello from Rails on Lambda!", time: Time.now.utc }
  end
end
