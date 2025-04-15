require 'rails_helper'

RSpec.describe Event, type: :model do
  subject {
    described_class.new(
      title: "Test Event",
      description: "This is a test event.",
      start_time: Time.now,
      end_time: Time.now + 1.hour,
      location: "Test Location",
      user: User.new(email_address: "test@example.com", password: "password")

    )
  }

  it "is valid with valid attributes" do
    expect(subject).to be_valid
  end

  it "is not valid without a title" do
    subject.title = nil
    expect(subject).to_not be_valid
  end

  it "is not valid without a description" do
    subject.description = nil
    expect(subject).to_not be_valid
  end

  it "is not valid without a start_time" do
    subject.start_time = nil
    expect(subject).to_not be_valid
  end

  it "is not valid without an end_time" do
    subject.end_time = nil
    expect(subject).to_not be_valid
  end

  it "is not valid without a location" do
    subject.location = nil
    expect(subject).to_not be_valid
  end

  it "is not valid without a user" do
    subject.user = nil
    expect(subject).to_not be_valid
  end
end