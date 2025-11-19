class CommentsController < ApplicationController
  before_action :set_ticket
  before_action :authorize_user!

  def create
    @comment = @ticket.comments.new(comment_params)
    @comment.user = current_user
    if @comment.save
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to ticket_path(@ticket), notice: 'Comment added.' }
      end
    else
      render :new
    end
  end

  private

  def set_ticket
    @ticket = Ticket.find(params[:ticket_id])
  end

  def comment_params
    params.require(:comment).permit(:content)
  end

  def authorize_user!
    authorize Comment
  end
end