class NotificationsController < ApplicationController
    before_action :set_notification, only: [ :show, :read ]

    def index
        authorize Notification
        @pagy, @notifications  = pagy(policy_scope(Notification).all)
    end

    def show
        authorize @notification
    end

    def read
        authorize @notification
        respond_to do |format|
            @notification.update(read_at: Time.current) if @notification.read_at.nil?
            if @notification.errors.empty?
                format.html { redirect_to @notification, status: :see_other }
                format.json { render :show, status: :ok, location: @notification }
            else
                format.html { render :edit, status: :unprocessable_content }
                format.json { render json: @notification.errors, status: :unprocessable_content }
            end
        end
    end

    def destroy
        authorize @notification
        @notification.destroy!

        respond_to do |format|
            format.html { redirect_to notifications_path, notice: "Notification was successfully destroyed.", status: :see_other }
            format.json { head :no_content }
        end
    end

    private
    def set_notification
        @notification = policy_scope(Notification).find(id: notification_params.expect(:id))
    end
end
