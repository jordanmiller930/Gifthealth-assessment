require 'rails_helper'

RSpec.describe ProcessPrescriptions do
  describe 'call' do
    it 'processes the sample input correctly' do
      input = <<~INPUT
        Nick A created
        Mark B created
        Mark B filled
        Mark C filled
        Mark B returned
        John E created
        Mark B filled
        Mark B filled
        Paul D filled
        John E filled
        John E returned
      INPUT
      
      command = ProcessPrescriptions.new(input)
      reports = command.call
      
      mark_report = reports.find { |r| r.patient_name == 'Mark' }
      john_report = reports.find { |r| r.patient_name == 'John' }
      nick_report = reports.find { |r| r.patient_name == 'Nick' }
      paul_report = reports.find { |r| r.patient_name == 'Paul' }
      
      expect(mark_report.total_fills).to eq(2)
      expect(mark_report.income).to eq(9)
      
      expect(john_report.total_fills).to eq(0)
      expect(john_report.income).to eq(-1)
      
      expect(nick_report.total_fills).to eq(0)
      expect(nick_report.income).to eq(0)
      
      # Paul has no created event, so shouldn't appear in results
      expect(paul_report).to be_nil
    end

    it 'handles multiple prescriptions per patient' do
      input = <<~INPUT
        Alice A created
        Alice A filled
        Alice B created
        Alice B filled
        Alice A filled
      INPUT
      
      command = ProcessPrescriptions.new(input)
      reports = command.call
      
      alice_report = reports.find { |r| r.patient_name == 'Alice' }
      expect(alice_report.total_fills).to eq(3)
      expect(alice_report.income).to eq(15)
    end

    it 'filters out events before creation' do
      input = <<~INPUT
        Bob X filled
        Bob X returned
        Bob X created
        Bob X filled
      INPUT
      
      command = ProcessPrescriptions.new(input)
      reports = command.call
      
      bob_report = reports.find { |r| r.patient_name == 'Bob' }
      expect(bob_report.total_fills).to eq(1)
      expect(bob_report.income).to eq(5)
    end
  end
end