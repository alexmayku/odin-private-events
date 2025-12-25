class InvitationMailer < ApplicationMailer
  # Subject can be set in your I18n file at config/locales/en.yml
  # with the following lookup:
  #
  #   en.invitation_mailer.signup_invite.subject
  #
  def signup_invite(email)
      @signup_url = new_user_registration_url

      mail(
        to: email,
        subject: "You’re invited to join an event"
      )
  end
end
