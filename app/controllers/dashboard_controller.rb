class DashboardController < ApplicationController
  before_action :authenticate_user!

  def index
    @clients_count = current_user.clients.count
    @projects_count = Project.joins(:client).where(clients: { user_id: current_user.id }).count
    @recent_clients = current_user.clients.order(created_at: :desc).limit(5)
    @in_progress_projects = Project.joins(:client)
                                   .where(clients: { user_id: current_user.id })
                                   .where(date_finished: nil)
                                   .order(created_at: :desc)
                                   .limit(5)
  end
end
