class ClientsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_client, only: [:show, :edit, :update, :destroy]

  def index
    @clients = current_user.clients.includes(:emails, :phones, :projects).order(created_at: :desc)
  end

  def show
    @projects = @client.projects.includes(:screenshots)
  end

  def new
    @client = current_user.clients.build
    @client.emails.build
    @client.phones.build
  end

  def create
    @client = current_user.clients.build(client_params)
    if @client.save
      redirect_to @client, notice: 'Client was successfully created.'
    else
      @client.emails.build if @client.emails.empty?
      @client.phones.build if @client.phones.empty?
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @client.emails.build if @client.emails.empty?
    @client.phones.build if @client.phones.empty?
  end

  def update
    if @client.update(client_params)
      redirect_to @client, notice: 'Client was successfully updated.'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @client.destroy
    redirect_to clients_url, notice: 'Client was successfully deleted.'
  end

  private

  def set_client
    @client = current_user.clients.find(params[:id])
  end

  def client_params
    params.require(:client).permit(
      :name, :fiverr_username, :info, :chat_history,
      emails_attributes: [:id, :address, :_destroy],
      phones_attributes: [:id, :number, :_destroy]
    )
  end
end
