class ErrorsController < ApplicationController
    def not_found
      render plain: "not found or coming soon", status: 404
    end
  end
  