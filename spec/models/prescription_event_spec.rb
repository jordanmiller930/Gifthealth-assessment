require 'rails_helper'

RSpec.describe PrescriptionEvent do
  describe 'initialization' do
    it 'creates an event with a valid name' do
      event = PrescriptionEvent.new('created')
      expect(event.name).to eq('created')
      expect(event.timestamp).to be_a(Time)
    end

    it 'raises an error for invalid event names' do
      expect { PrescriptionEvent.new('invalid') }.to raise_error(ArgumentError)
    end

    it 'accepts custom timestamps' do
      time = Time.new(2024, 1, 1, 12, 0, 0)
      event = PrescriptionEvent.new('filled', time)
      expect(event.timestamp).to eq(time)
    end
  end

  describe 'valid events' do
    PrescriptionEvent::VALID_EVENTS.each do |event_name|
      it "allows #{event_name} event" do
        expect { PrescriptionEvent.new(event_name) }.not_to raise_error
      end
    end
  end
end