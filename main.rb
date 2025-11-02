# Exercise 5

class LaunchDiscussionWorkflow

  def initialize(discussion)
    @discussion = discussion
  end

  # Expects @participants array to be filled with User objects
  def initialize_discussion
    return unless valid?
    run_callbacks(:create) do
      ActiveRecord::Base.transaction do
        discussion.save!
        create_discussion_roles!
        @successful = true
      end
    end
  end

end


class ManageDiscussion
  def initialize()
    @participants = []
  end 

  # Generates an array of users
  def generate_participants(participants_list)
      return if participants_list.blank?
        do |email_address|
          @participants.push(User.create(email: email_address.downcase, password: Devise.friendly_token))
        
      end
      return @participants
  end
end


class StringManipulation

  def parse_participant_emails(string)
    return string.split.uniq.map
  end
end



discussion = Discussion.new(title: "fake", ...)

stringManipulator = StringManipulation.new
participants = stringManipulator.parse_participant_emails("fake1@example.com\nfake2@example.com\nfake3@example.com")

workflow = LaunchDiscussionWorkflow.new(discussion)
workflow.initialize_discussion

discussionManager = ManageDiscussion.new
discussionManager.generate_participants(participants)



