class AddEmailToInvitationsAndMakeUserOptional < ActiveRecord::Migration[8.1]
  def change
    add_column :invitations, :email, :string, null: false

    change_column_null :invitations, :user_id, true
  end
end
