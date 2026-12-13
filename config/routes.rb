Rails.application.routes.draw do
  root "welcome#index"
  get "welcome", to: "welcome#index"
  get "login", to: "sessions#new"
  post "login", to: "sessions#create"
  delete "logout", to: "sessions#destroy"

  get "instructor", to: "instructor#index"
  resource :profile, only: [ :edit, :update ]
  resources :students
  resources :courses do
    resources :assessments, except: :show
    resources :enrollments, only: [ :index, :create, :destroy ] do
      resources :grades, except: :show
    end
  end

  get "my", to: "my_courses#index"
  get "my/courses/:id", to: "my_courses#show", as: :my_course

  namespace :api do
    resources :students
    get "students/:id/transcript", to: "transcripts#show"
    post "grades", to: "grades#create"
  end
end
