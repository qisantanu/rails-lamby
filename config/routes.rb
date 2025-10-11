Rails.application.routes.draw do
  get "/" => "hello#index"
  get "/hello" => "hello#index"
end
