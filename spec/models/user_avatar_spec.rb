require "rails_helper"

RSpec.describe User, type: :model do
  let(:user) { build(:user) }

  it "accepts supported image uploads" do
    user.avatar.attach(
      io: StringIO.new("image data"),
      filename: "avatar.png",
      content_type: "image/png"
    )

    expect(user).to be_valid
  end

  it "rejects non-image uploads" do
    user.avatar.attach(
      io: StringIO.new("not an image"),
      filename: "avatar.txt",
      content_type: "text/plain"
    )

    expect(user).not_to be_valid
    expect(user.errors[:avatar]).to include("must be a JPEG, PNG, GIF, or WebP image")
  end

  it "rejects images larger than 5 MB" do
    user.avatar.attach(
      io: StringIO.new("x" * (5.megabytes + 1)),
      filename: "avatar.png",
      content_type: "image/png"
    )

    expect(user).not_to be_valid
    expect(user.errors[:avatar]).to include("must be smaller than 5 MB")
  end
end
