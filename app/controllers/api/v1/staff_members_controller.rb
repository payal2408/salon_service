module Api
  module V1
    class StaffMembersController < ApplicationController
      skip_before_action :authenticate_request, only: [:index, :show]
      before_action :set_salon
      before_action :set_staff_member, only: [:show, :update, :destroy]

      # GET /api/v1/salons/:salon_id/staff_members
      def index
        staff = @salon.staff_members.active.order(:created_at)
        render json: { staff: staff.map { |m| serialize_staff(m) } }
      end

      # GET /api/v1/salons/:salon_id/staff_members/:id
      def show
        render json: { staff_member: serialize_staff(@staff_member) }
      end

      # POST /api/v1/salons/:salon_id/staff_members
      def create
        require_role('salon_owner', 'admin')
        return if performed?

        member = @salon.staff_members.new(staff_params)
        if member.save
          render json: { message: 'Staff member added', staff_member: serialize_staff(member) }, status: :created
        else
          render_error(member.errors.full_messages, :unprocessable_entity)
        end
      end

      # PUT /api/v1/salons/:salon_id/staff_members/:id
      def update
        require_role('salon_owner', 'admin')
        return if performed?

        if @staff_member.update(staff_params)
          render json: { message: 'Staff member updated', staff_member: serialize_staff(@staff_member) }
        else
          render_error(@staff_member.errors.full_messages, :unprocessable_entity)
        end
      end

      # DELETE /api/v1/salons/:salon_id/staff_members/:id
      def destroy
        require_role('salon_owner', 'admin')
        return if performed?

        @staff_member.update!(active: false)
        render json: { message: 'Staff member deactivated' }
      end

      private

      def set_salon
        @salon = Salon.find_by(id: params[:salon_id])
        render_error('Salon not found', :not_found) unless @salon
      end

      def set_staff_member
        @staff_member = @salon.staff_members.find_by(id: params[:id])
        render_error('Staff member not found', :not_found) unless @staff_member
      end

      def staff_params
        params.permit(:user_id, :specialization, :bio, :experience_years)
      end

      def serialize_staff(member)
        {
          id: member.id,
          salon_id: member.salon_id,
          user_id: member.user_id,
          specialization: member.specialization,
          bio: member.bio,
          experience_years: member.experience_years,
          active: member.active,
          created_at: member.created_at
        }
      end
    end
  end
end
