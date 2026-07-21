class ProcessPrescriptions
  def initialize(input_source)
    @input_source = input_source
  end

  def call
    events = parse_input
    prescriptions = process_events(events)
    generate_report(prescriptions)
  end

  private

  def parse_input
    PrescriptionParser.parse(@input_source)
  end

  def process_events(events)
    processor = PrescriptionProcessor.new
    processor.process_events(events)
    processor.valid_prescriptions
  end

  def generate_report(prescriptions)
    generator = ReportGenerator.new(prescriptions)
    generator.generate
  end
end