# frozen_string_literal: true

# The one-page guestbook. The index action renders the form and the wall;
# create saves a new message and bounces back to the wall, newest first.
class MessagesController < ApplicationController
  def index
    @messages = Message.newest_first
    @message = Message.new
  end

  def create
    @message = Message.new(message_params)

    if @message.save
      redirect_to root_path, notice: "Thanks — your note is on the wall."
    else
      @messages = Message.newest_first
      render :index, status: :unprocessable_entity
    end
  end

  private

  def message_params
    params.require(:message).permit(:name, :body)
  end
end
