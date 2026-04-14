# Shared JWT verification for microservices that do not issue tokens (salon, booking, etc.)
# All services share the same JWT_SECRET to verify tokens issued by user_service.
raise 'JWT_SECRET environment variable must be set!' if Rails.env.production? && ENV['JWT_SECRET'].blank?
