class PrescriptionParser
  def self.parse(input_source)
    lines = read_input(input_source)
    lines.map { |line| parse_line(line) }.compact
  end

  private

  def self.read_input(input_source)
    if input_source.is_a?(String) && File.exist?(input_source)
      File.readlines(input_source)
    elsif input_source.is_a?(String)
      input_source.split("\n")
    else
      input_source.readlines
    end
  end

  def self.parse_line(line)
    line = line.strip
    return nil if line.empty?

    parts = line.split
    return nil unless parts.length == 3

    patient_name, drug_name, event_name = parts
    
    {
      patient_name: patient_name,
      drug_name: drug_name,
      event_name: event_name
    }
  end
end