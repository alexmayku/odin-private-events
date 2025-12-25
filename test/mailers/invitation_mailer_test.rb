require "test_helper"

class InvitationMailerTest < ActionMailer::TestCase
  test "signup_invite" do
    mail = InvitationMailer.signup_invite
    assert_equal "Signup invite", mail.subject
    assert_equal [ "to@example.org" ], mail.to
    assert_equal [ "from@example.com" ], mail.from
    assert_match "Hi", mail.body.encoded
  end
end
