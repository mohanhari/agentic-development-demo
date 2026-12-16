module Api
  class BaseController < ApplicationController
    before_action :authenticate_user!
    after_action :verify_authorized

    rescue_from Pundit::NotAuthorizedError, with: :render_forbidden
    rescue_from ActiveRecord::RecordNotFound, with: :render_not_found

    private

    attr_reader :current_user

    # DEMO ONLY: the React app sends the acting user's id in X-User-Id.
    # A real app would use sessions or tokens here.
    def authenticate_user!
      @current_user = User.find_by(id: request.headers["X-User-Id"])
      render json: { error: "Unauthorized" }, status: :unauthorized unless @current_user
    end

    def render_forbidden
      render json: { error: "Forbidden" }, status: :forbidden
    end

    def render_not_found
      render json: { error: "Not found" }, status: :not_found
    end

    def render_errors(record)
      render json: { errors: record.errors.full_messages }, status: :unprocessable_entity
    end
  end
end
