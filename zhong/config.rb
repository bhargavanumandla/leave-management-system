def Zhong.configure!
  Zhong.schedule do
    category 'confirmation_instructions' do
      every 30.seconds, 'user_confirmation' do
        puts "**--**--**--**"
        UserConfirmationJob.perform_now
      end
    end
  end
end
