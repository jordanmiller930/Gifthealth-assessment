class PatientReport
  attr_reader :patient_name, :total_fills, :income

  def initialize(patient_name, total_fills, income)
    @patient_name = patient_name
    @total_fills = total_fills
    @income = income
  end

  def to_s
    income_str = income >= 0 ? "$#{income}" : "-$#{income.abs}"
    "#{patient_name}: #{total_fills} fills #{income_str} income"
  end
end