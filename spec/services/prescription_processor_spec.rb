require 'rails_helper'

RSpec.describe PrescriptionProcessor do
  let(:processor) { PrescriptionProcessor.new }

  describe 'process_event' do
    it 'creates a new prescription and adds event' do
      processor.process_event('John', 'Aspirin', 'created')
      
      expect(processor.prescriptions.count).to eq(1)
      expect(processor.prescriptions.first.patient_name).to eq('John')
      expect(processor.prescriptions.first.drug_name).to eq('Aspirin')
    end

    it 'adds event to existing prescription' do
      processor.process_event('John', 'Aspirin', 'created')
      processor.process_event('John', 'Aspirin', 'filled')
      
      expect(processor.prescriptions.count).to eq(1)
      expect(processor.prescriptions.first.events.count).to eq(2)
    end

    it 'handles multiple patients and drugs' do
      processor.process_event('John', 'Aspirin', 'created')
      processor.process_event('Jane', 'Ibuprofen', 'created')
      processor.process_event('John', 'Ibuprofen', 'created')
      
      expect(processor.prescriptions.count).to eq(3)
    end
  end

  describe 'process_events' do
    it 'processes multiple events' do
      events = [
        { patient_name: 'Mark', drug_name: 'B', event_name: 'created' },
        { patient_name: 'Mark', drug_name: 'B', event_name: 'filled' },
        { patient_name: 'John', drug_name: 'E', event_name: 'created' }
      ]
      
      processor.process_events(events)
      
      expect(processor.prescriptions.count).to eq(2)
    end
  end

  describe 'valid_prescriptions' do
    it 'returns only prescriptions with created event' do
      processor.process_event('Mark', 'B', 'filled')
      processor.process_event('Mark', 'B', 'filled')
      processor.process_event('John', 'E', 'created')
      
      valid = processor.valid_prescriptions
      expect(valid.count).to eq(1)
      expect(valid.first.patient_name).to eq('John')
    end

    it 'returns empty array if no prescriptions are created' do
      processor.process_event('Mark', 'B', 'filled')
      
      expect(processor.valid_prescriptions).to be_empty
    end
  end
end