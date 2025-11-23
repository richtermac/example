class ProjectsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_client
  before_action :set_project, only: [:show, :edit, :update, :destroy]

  def index
    @projects = @client.projects.unscoped.where(client: @client)

    # Apply filters
    case params[:filter]
    when 'in_progress'
      @projects = @projects.where(date_finished: nil)
    when 'completed'
      @projects = @projects.where.not(date_finished: nil)
    end

    # Apply ordering
    case params[:order]
    when 'date_started'
      @projects = @projects.order(date_started: :desc)
    when 'date_finished'
      @projects = @projects.order(date_finished: :desc)
    when 'price'
      @projects = @projects.order(price: :desc)
    when 'review_score'
      @projects = @projects.order(review_score: :desc)
    when 'name'
      @projects = @projects.order(name: :asc)
    else
      @projects = @projects.order(position: :asc)
    end
  end

  def show
  end

  def new
    @project = @client.projects.build
    @project.screenshots.build
  end

  def create
    @project = @client.projects.build(project_params)
    if @project.save
      redirect_to client_project_path(@client, @project), notice: 'Project was successfully created.'
    else
      @project.screenshots.build if @project.screenshots.empty?
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @project.screenshots.build if @project.screenshots.empty?
  end

  def update
    if @project.update(project_params)
      redirect_to client_project_path(@client, @project), notice: 'Project was successfully updated.'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @project.destroy
    redirect_to client_projects_url(@client), notice: 'Project was successfully deleted.'
  end

  def reorder
    params[:project_ids].each_with_index do |id, index|
      @client.projects.find(id).update_column(:position, index + 1)
    end
    head :ok
  end

  private

  def set_client
    @client = current_user.clients.find(params[:client_id])
  end

  def set_project
    @project = @client.projects.find(params[:id])
  end

  def project_params
    params.require(:project).permit(
      :name, :domain, :info, :date_started, :date_finished,
      :chat_history, :price, :tip, :review_score,
      screenshots_attributes: [:id, :page_name, :image, :_destroy]
    )
  end
end
