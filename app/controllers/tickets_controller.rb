class TicketsController < ApplicationController
  before_action :set_ticket, only: [:show, :edit, :update, :transition, :assign]
  before_action :set_project, only: [:create, :new]
  before_action :authorize_user!

  def index
    @tickets = Ticket.all
    filter_tickets
  end

  def create
    @ticket = @project.tickets.new(ticket_params)
    if @ticket.save
      redirect_to @ticket, notice: 'Ticket successfully created.'
    else
      render :new
    end
  end

  def update
    if @ticket.update(ticket_params)
      redirect_to @ticket, notice: 'Ticket successfully updated.'
    else
      render :edit
    end
  end

  def transition
    if TransitionTicketService.new(@ticket, params[:status]).call
      redirect_to @ticket, notice: 'Ticket status updated.'
    else
      redirect_to @ticket, alert: 'Invalid status transition.'
    end
  end

  def assign
    if AssignUserService.new(@ticket, params[:assigned_to_id]).call
      redirect_to @ticket, notice: 'Ticket assigned.'
    else
      redirect_to @ticket, alert: 'Failed to assign ticket.'
    end
  end

  private

  def set_ticket
    @ticket = Ticket.find(params[:id])
  end

  def set_project
    @project = Project.find(params[:project_id])
  end

  def ticket_params
    params.require(:ticket).permit(:title, :description, :status, :priority, :assigned_to_id, :reporter_id)
  end

  def filter_tickets
    @tickets = @tickets.by_status(params[:status]) if params[:status].present?
    @tickets = @tickets.by_priority(params[:priority]) if params[:priority].present?
    @tickets = @tickets.by_assignee(params[:assigned_to_id]) if params[:assigned_to_id].present?
  end

  def authorize_user!
    authorize Ticket
  end
end