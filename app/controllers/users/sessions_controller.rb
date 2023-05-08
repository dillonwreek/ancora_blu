class Users::SessionsController < Devise::SessionsController
    private
  
    def find_for_authentication(warden_conditions)
      User.find_by(name: warden_conditions[:name])
    end
  end
  