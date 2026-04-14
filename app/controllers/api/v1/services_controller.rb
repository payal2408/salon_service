module Api
  module V1
    class ServicesController < ApplicationController
      skip_before_action :authenticate_request, only: [:index, :show]
      before_action :set_salon
      before_action :set_service, only: [:show, :update, :destroy]

      # GET /api/v1/salons/:salon_id/services
      def index
        services = @salon.services.active.order(:category, :name)
        services = services.where(category: params[:category]) if params[:category].present?

        render json: { services: services.map { |s| serialize_service(s) } }
      end

      # GET /api/v1/salons/:salon_id/services/:id
      def show
        render json: { service: serialize_service(@service) }
      end

      # POST /api/v1/salons/:salon_id/services
      def create
        require_role('salon_owner', 'admin')
        return if performed?

        service = @salon.services.new(service_params)
        if service.save
          render json: { message: 'Service added', service: serialize_service(service) }, status: :created
        else
          render_error(service.errors.full_messages, :unprocessable_entity)
        end
      end

      # PUT /api/v1/salons/:salon_id/services/:id
      def update
        require_role('salon_owner', 'admin')
        return if performed?

        if @service.update(service_params)
          render json: { message: 'Service updated', service: serialize_service(@service) }
        else
          render_error(@service.errors.full_messages, :unprocessable_entity)
        end
      end

      # DELETE /api/v1/salons/:salon_id/services/:id
      def destroy
        require_role('salon_owner', 'admin')
        return if performed?

        @service.update!(active: false)
        render json: { message: 'Service deactivated' }
      end

      private

      def set_salon
        @salon = Salon.find_by(id: params[:salon_id])
        render_error('Salon not found', :not_found) unless @salon
      end

      def set_service
        @service = @salon.services.find_by(id: params[:id])
        render_error('Service not found', :not_found) unless @service
      end

      def service_params
        params.permit(:name, :description, :category, :duration_minutes, :price)
      end

      def serialize_service(service)
        {
          id: service.id,
          salon_id: service.salon_id,
          name: service.name,
          description: service.description,
          category: service.category,
          duration_minutes: service.duration_minutes,
          price: service.price.to_s,
          active: service.active,
          created_at: service.created_at
        }
      end
    end
  end
end
