class PrescriptionEvent
  attr_reader :name, :timestamp

  VALID_EVENTS = ['created', 'filled', 'returned'].freeze

  def initialize(name, timestamp = Time.current)
    validate_event_name(name)
    @name = name
    @timestamp = timestamp
  end

  private

  def validate_event_name(name)
    raise ArgumentError, "Invalid event name: #{name}" unless VALID_EVENTS.include?(name)
  end
end