class InvitationsController < ApplicationController
  before_action :set_event
  before_action :require_host!

  def new
    @invitation = @event.invitations.build
  end

  def create
    email = params[:invitation][:email]
    email = email.downcase.strip
    @invitation = @event.invitations.build(email: email)
    user = User.find_by(email: email)
    if user
      @invitation.user = user
    else
      InvitationMailer.signup_invite(email).deliver_later
    end

    if @invitation.save
      redirect_to @event, notice: "Invitation sent"
    else
      render :new, status: :unprocessable_entity
    end
    # if they're a user add them to the event
    # if they're not a user send them an email to
    # signup and then when they sign up add them to the event
  end

  private

  def set_event
    @event = Event.find(params[:event_id])
  end

  def require_host!
    return if current_user == @event.host

    redirect_to @event, alert: "Not allowed"
  end
end
