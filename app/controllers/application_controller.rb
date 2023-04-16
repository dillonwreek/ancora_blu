class ApplicationController < ActionController::Base
    def template
        render template: 'layouts/home'
    end
end
