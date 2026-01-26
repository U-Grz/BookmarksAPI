Rails.application.routes.draw do
  resources :bookmarks

  get "/health", to: proc { [200, {}, ["OK"]] }
end
