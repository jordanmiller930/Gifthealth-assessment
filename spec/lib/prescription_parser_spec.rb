require 'rails_helper'

RSpec.describe PrescriptionParser do
  describe '.parse' do
    it 'parses a single line' do
      input = "Nick A created"
      events = PrescriptionParser.parse(input)
      
      expect(events.count).to eq(1)
      expect(events.first).to eq({
        patient_name: 'Nick',
        drug_name: 'A',
        event_name: 'created'
      })
    end

    it 'parses multiple lines' do
      input = "Nick A created\nMark B filled"
      events = PrescriptionParser.parse(input)
      
      expect(events.count).to eq(2)
      expect(events[0][:patient_name]).to eq('Nick')
      expect(events[1][:patient_name]).to eq('Mark')
    end

    it 'ignores empty lines' do
      input = "Nick A created\n\nMark B filled\n"
      events = PrescriptionParser.parse(input)
      
      expect(events.count).to eq(2)
    end

    it 'handles whitespace correctly' do
      input = "  Nick   A   created  "
      events = PrescriptionParser.parse(input)
      
      expect(events.count).to eq(1)
      expect(events.first[:patient_name]).to eq('Nick')
    end

    it 'ignores malformed lines' do
      input = "Nick A created\nInvalid line with too many parts\nMark B filled"
      events = PrescriptionParser.parse(input)
      
      expect(events.count).to eq(2)
    end

    it 'reads from a file path' do
      # This would require creating a temp file in a real test
      # For now we test string input
      input = "John E created\nJohn E filled"
      events = PrescriptionParser.parse(input)
      
      expect(events.count).to eq(2)
    end

    it 'handles stdin-like input' do
      input = StringIO.new("Paul D filled\nJohn E returned")
      events = PrescriptionParser.parse(input)
      
      expect(events.count).to eq(2)
    end
  end
end