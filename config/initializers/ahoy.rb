class Ahoy::Store < Ahoy::Stores::ActiveRecordTokenStore
  # customize here
  Ahoy.visit_duration = 30.minutes
end
