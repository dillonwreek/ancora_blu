class ErrorsController < ApplicationController
    def not_found
      render plain: "not found or coming soon", status: 404
    end

    def direct_access
      render plain: "dont use direct access", status: :unauthorized
    end

    def fuck_you
      render plain: "bad bot", status: :unauthorized
    end
  end
  