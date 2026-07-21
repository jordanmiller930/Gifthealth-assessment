class ReportGenerator
  def initialize(prescriptions)
    @prescriptions = prescriptions
  end

  def generate
    reports = group_by_patient.map do |patient_name, patient_prescriptions|
      total_fills = patient_prescriptions.sum(&:fill_count)
      total_income = patient_prescriptions.sum(&:income)
      
      PatientReport.new(patient_name, total_fills, total_income)
    end

    reports.sort_by(&:patient_name)
  end

  private

  def group_by_patient
    @prescriptions.group_by(&:patient_name)
  end
end