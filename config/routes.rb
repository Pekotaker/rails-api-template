# frozen_string_literal: true

require 'sidekiq/web'

Rails.application.routes.draw do
  mount Sidekiq::Web => '/sidekiq' if Rails.env.development?

  get 'up', to: 'rails/health#show', as: :rails_health_check

  namespace :api do
    namespace :v1 do
      namespace :auth do
        devise_for :users,
                   path: '',
                   path_names: {
                     sign_in: 'sign_in',
                     sign_out: 'sign_out',
                     registration: 'sign_up'
                   },
                   controllers: {
                     sessions: 'api/v1/auth/sessions',
                     registrations: 'api/v1/auth/registrations'
                   }
      end
    end
  end
end
