Cybertrain::Routes.draw do
  resources :articles
  # jobs_page "/admin/jobs", before_action: :require_admin
end
