Rails.application.routes.draw do
  devise_for :users, controllers: {
    sessions: 'users/sessions',
    registrations: 'users/registrations'
  }

   root "home#index"
   resources :employees
   resources :documents
   get "about_us", to: "pages#about_us"
   get "contact_us", to:  "pages#contact_us"
   get "privacy_policy", to: "pages#privacy_policy"
   get "terms_and_conditions", to: "pages#terms_and_condtions"  
end
 