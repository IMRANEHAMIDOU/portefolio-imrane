Rails.application.routes.draw do
 root "pages#index"
 get '/admin', to:'admin#index'
end
