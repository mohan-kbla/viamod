Rails.application.routes.draw do
  devise_for :users

  # Dashboard
  root "dashboard#index"
  get "dashboard" => "dashboard#index"

  # Core Resources
  resources :employees
  resources :departments
  resources :branches
  resources :organizations, only: [:show, :edit, :update]

  # Time & Attendance
  resources :attendances, only: [:index] do
    collection do
      post :check_in
      post :check_out
      get :report
    end
  end

  resources :attendance_regularizations, only: [:index, :new, :create] do
    member do
      post :approve
      post :reject
    end
  end

  # Leave Management
  resources :leave_requests, only: [:index, :new, :create] do
    collection do
      get :review
    end
    member do
      post :approve
      post :reject
      post :cancel
      post :approve_cancellation
      post :reject_cancellation
    end
  end

  # Payroll
  resources :payrolls, only: [:index, :show, :create] do
    member do
      post :mark_as_paid
    end
  end

  # Tasks & Collaborations
  resources :tasks do
    member do
      post :update_status
    end
    resources :task_comments, only: [:create, :destroy]
  end

  # Performance & KRA Goals
  resources :quarterly_goals, only: [:index, :new, :create, :edit, :update] do
    member do
      post :submit_review
      post :review
    end
  end

  resources :performance_reviews, only: [:index, :new, :create]

  # Recruitment & Applications
  resources :job_postings
  resources :candidates do
    member do
      post :update_stage
    end
  end
  resources :job_applications do
    member do
      post :update_status
    end
  end

  # Real-time Chat
  resources :chats do
    collection do
      post :create_direct
      post :create_group
      post :create_announcement
    end
    resources :chat_messages, only: [:create]
  end

  # Notifications
  resources :notifications, only: [:index] do
    member do
      patch :mark_as_read
    end
    collection do
      post :mark_all_as_read
    end
  end

  # BPO & Campaigns
  resources :bpo_campaigns do
    resources :bpo_agents, only: [:create]
    resources :tickets, only: [:create]
  end

  resources :tickets, only: [] do
    member do
      post :update_status
    end
  end

  # Clients Management
  resources :clients

  # Excel Import Engine
  resources :import_clients do
    resources :import_schemas, only: [:create]
    resources :import_jobs, only: [:create]
  end

  resources :import_jobs, only: [:show, :destroy]
  resources :import_records, only: [:update]

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  get "up" => "rails/health#show", as: :rails_health_check
end
