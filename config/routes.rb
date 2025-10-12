Rails.application.routes.draw do
  root 'home#index'
  get "/home" => "home#index"
  get "/hello" => "hello#index"
end
