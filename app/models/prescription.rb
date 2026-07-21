class Prescription
  attr_reader :patient_name, :drug_name, :events

  def initialize(patient_name, drug_name)
    @patient_name = patient_name
    @drug_name = drug_name
    @events = []
  end

  def add_event(event_name)
    @events << PrescriptionEvent.new(event_name, Time.current)
  end

  def created?
    events.any? { |event| event.name == 'created' }
  end

  def valid_events
    return [] unless created?
    
    # Filter out events before the creation event
    created_index = events.find_index { |event| event.name == 'created' }
    events[created_index..-1]
  end

  def fill_count
    valid_events.count { |event| event.name == 'filled' }
  end

  def return_count
    valid_events.count { |event| event.name == 'returned' }
  end

  def income
    (fill_count * 5) - (return_count * 1)
  end

  def identifier
    "#{patient_name}-#{drug_name}"
  end
end