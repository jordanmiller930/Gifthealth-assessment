class PrescriptionProcessor
  def initialize
    @prescriptions = {}
  end

  def process_event(patient_name, drug_name, event_name)
    prescription_id = "#{patient_name}-#{drug_name}"
    
    @prescriptions[prescription_id] ||= Prescription.new(patient_name, drug_name)
    @prescriptions[prescription_id].add_event(event_name)
  end

  def process_events(events)
    events.each do |event|
      process_event(event[:patient_name], event[:drug_name], event[:event_name])
    end
  end

  def prescriptions
    @prescriptions.values
  end

  def valid_prescriptions
    prescriptions.select(&:created?)
  end
end