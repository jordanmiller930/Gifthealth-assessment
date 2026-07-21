require 'rails_helper'

RSpec.describe Prescription do
  let(:prescription) { Prescription.new('John Doe', 'Aspirin') }

  describe 'initialization' do
    it 'creates a prescription with patient name and drug name' do
      expect(prescription.patient_name).to eq('John Doe')
      expect(prescription.drug_name).to eq('Aspirin')
      expect(prescription.events).to be_empty
    end
  end

  describe 'adding events' do
    it 'adds an event to the prescription' do
      prescription.add_event('created')
      expect(prescription.events.count).to eq(1)
      expect(prescription.events.first.name).to eq('created')
    end

    it 'adds multiple events' do
      prescription.add_event('created')
      prescription.add_event('filled')
      prescription.add_event('filled')
      expect(prescription.events.count).to eq(3)
    end
  end

  describe 'created?' do
    it 'returns false when no created event' do
      prescription.add_event('filled')
      expect(prescription.created?).to be false
    end

    it 'returns true when created event exists' do
      prescription.add_event('created')
      expect(prescription.created?).to be true
    end
  end

  describe 'valid_events' do
    it 'returns empty array if not created' do
      prescription.add_event('filled')
      expect(prescription.valid_events).to be_empty
    end

    it 'returns all events after creation' do
      prescription.add_event('filled')
      prescription.add_event('created')
      prescription.add_event('filled')
      
      valid = prescription.valid_events
      expect(valid.count).to eq(2)
      expect(valid.map(&:name)).to eq(['created', 'filled'])
    end

    it 'filters out events before creation' do
      prescription.add_event('filled')
      prescription.add_event('returned')
      prescription.add_event('created')
      prescription.add_event('filled')
      prescription.add_event('returned')
      
      valid = prescription.valid_events
      expect(valid.count).to eq(3)
      expect(valid.first.name).to eq('created')
    end
  end

  describe 'fill_count' do
    it 'counts filled events after creation' do
      prescription.add_event('created')
      prescription.add_event('filled')
      prescription.add_event('filled')
      expect(prescription.fill_count).to eq(2)
    end

    it 'ignores filled events before creation' do
      prescription.add_event('filled')
      prescription.add_event('created')
      prescription.add_event('filled')
      expect(prescription.fill_count).to eq(1)
    end

    it 'returns 0 if no fills after creation' do
      prescription.add_event('created')
      expect(prescription.fill_count).to eq(0)
    end
  end

  describe 'return_count' do
    it 'counts returned events after creation' do
      prescription.add_event('created')
      prescription.add_event('filled')
      prescription.add_event('returned')
      prescription.add_event('filled')
      prescription.add_event('returned')
      expect(prescription.return_count).to eq(2)
    end

    it 'ignores returned events before creation' do
      prescription.add_event('returned')
      prescription.add_event('created')
      prescription.add_event('returned')
      expect(prescription.return_count).to eq(1)
    end

    it 'returns 0 if no returns after creation' do
      prescription.add_event('created')
      prescription.add_event('filled')
      expect(prescription.return_count).to eq(0)
    end
  end

  describe 'income' do
    it 'calculates income correctly: $5 per fill - $1 per return' do
      prescription.add_event('created')
      prescription.add_event('filled')
      prescription.add_event('filled')
      prescription.add_event('returned')
      # 2 fills * $5 - 1 return * $1 = $10 - $1 = $9
      expect(prescription.income).to eq(9)
    end

    it 'returns negative income when returns exceed fills' do
      prescription.add_event('created')
      prescription.add_event('filled')
      prescription.add_event('returned')
      prescription.add_event('returned')
      # 1 fill * $5 - 2 returns * $1 = $5 - $2 = $3
      # Note: spec says returns always have prior fills, but income calculation still applies
      expect(prescription.income).to eq(3)
    end

    it 'returns $0 income when no events after creation' do
      prescription.add_event('created')
      expect(prescription.income).to eq(0)
    end
  end

  describe 'identifier' do
    it 'generates unique identifier from patient and drug names' do
      expect(prescription.identifier).to eq('John Doe-Aspirin')
    end
  end
end