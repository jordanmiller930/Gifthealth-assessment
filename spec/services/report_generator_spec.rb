require 'rails_helper'

RSpec.describe ReportGenerator do
  describe 'generate' do
    it 'generates a report for each patient' do
      prescriptions = [
        create_prescription('Mark', 2, 1),
        create_prescription('John', 0, -1),
        create_prescription('Nick', 0, 0)
      ]
      
      generator = ReportGenerator.new(prescriptions)
      reports = generator.generate
      
      expect(reports.count).to eq(3)
      expect(reports[0].patient_name).to eq('John')
      expect(reports[1].patient_name).to eq('Mark')
      expect(reports[2].patient_name).to eq('Nick')
    end

    it 'aggregates fills and income by patient across prescriptions' do
      prescription1 = build_prescription('Mark', 'A', 1, 0, 5)
      prescription2 = build_prescription('Mark', 'B', 1, 1, 4)
      
      generator = ReportGenerator.new([prescription1, prescription2])
      reports = generator.generate
      
      expect(reports.first.total_fills).to eq(2)
      expect(reports.first.income).to eq(9)
    end

    it 'sorts reports by patient name alphabetically' do
      prescriptions = [
        create_prescription('Zoe', 1, 5),
        create_prescription('Alice', 2, 10),
        create_prescription('Mark', 3, 15)
      ]
      
      generator = ReportGenerator.new(prescriptions)
      reports = generator.generate
      
      names = reports.map(&:patient_name)
      expect(names).to eq(['Alice', 'Mark', 'Zoe'])
    end
  end

  private

  def create_prescription(patient_name, fills, returns)
    prescription = Prescription.new(patient_name, "Drug")
    prescription.add_event('created')
    fills.times { prescription.add_event('filled') }
    returns.times { prescription.add_event('returned') }
    prescription
  end

  def build_prescription(patient_name, drug_name, fills, returns, expected_income)
    prescription = Prescription.new(patient_name, drug_name)
    prescription.add_event('created')
    fills.times { prescription.add_event('filled') }
    returns.times { prescription.add_event('returned') }
    prescription
  end
end