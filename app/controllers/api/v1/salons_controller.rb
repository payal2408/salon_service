module Api
  module V1
    class SalonsController < ApplicationController
      skip_before_action :authenticate_request, only: [:index, :show]
      before_action :set_salon, only: [:show, :update, :destroy, :summary]

      # GET /api/v1/salons
      def index
        salons = Salon.active.includes(:services)
        salons = salons.where('city ILIKE ?', "%#{params[:city]}%") if params[:city].present?
        salons = salons.where('name ILIKE ?', "%#{params[:q]}%")    if params[:q].present?
        salons = salons.order(created_at: :desc)

        render json: { salons: salons.map { |s| serialize_salon(s) }, total: salons.count }
      end

      # GET /api/v1/salons/:id
      def show
        render json: { salon: serialize_salon(@salon) }
      end

      # POST /api/v1/salons
      def create
        require_role('salon_owner', 'admin')
        return if performed?

        salon = Salon.new(salon_params.merge(owner_id: current_user_id))
        if salon.save
          render json: { message: 'Salon created', salon: serialize_salon(salon) }, status: :created
        else
          render_error(salon.errors.full_messages, :unprocessable_entity)
        end
      end

      # PUT /api/v1/salons/:id
      def update
        require_role('salon_owner', 'admin')
        return if performed?

        unless current_user_role == 'admin' || @salon.owner_id == current_user_id
          return render_error('Forbidden — not your salon', :forbidden)
        end

        if @salon.update(salon_params)
          render json: { message: 'Salon updated', salon: serialize_salon(@salon) }
        else
          render_error(@salon.errors.full_messages, :unprocessable_entity)
        end
      end

      # DELETE /api/v1/salons/:id
      def destroy
        require_role('admin')
        return if performed?

        @salon.update!(active: false)
        render json: { message: 'Salon deactivated' }
      end

      # GET /api/v1/salons/:id/summary
      def summary
        render json: {
          salon: serialize_salon(@salon),
          services: @salon.services.active.map { |s| serialize_service(s) },
          staff: @salon.staff_members.active.map { |m| serialize_staff(m) }
        }
      end

      private

      def set_salon
        @salon = Salon.find_by(id: params[:id])
        render_error('Salon not found', :not_found) unless @salon
      end

      def salon_params
        params.permit(:name, :description, :address, :city, :state,
                      :zip_code, :phone, :email, :website, :opening_time, :closing_time)
      end

      def serialize_salon(salon)
        {
          id: salon.id,
          name: salon.name,
          description: salon.description,
          address: salon.address,
          city: salon.city,
          state: salon.state,
          zip_code: salon.zip_code,
          phone: salon.phone,
          email: salon.email,
          website: salon.website,
          opening_time: salon.opening_time,
          closing_time: salon.closing_time,
          owner_id: salon.owner_id,
          active: salon.active,
          services_count: salon.services.active.count,
          created_at: salon.created_at
        }
      end

      def serialize_service(service)
        {
          id: service.id,
          name: service.name,
          category: service.category,
          duration_minutes: service.duration_minutes,
          price: service.price.to_s
        }
      end

      def serialize_staff(member)
        {
          id: member.id,
          user_id: member.user_id,
          specialization: member.specialization
        }
      end
    end
  end
end
