require "rails_helper"
describe User do

  before(:each) { @user = User.new(email: 'user@example.com') }

  subject { @user }

  it { should respond_to(:email) }

  it "#email returns a string" do
    expect(@user.email).to match 'user@example.com'
  end

  context 'validations' do
   it { should validate_presence_of(:name) }
   it { should validate_inclusion_of(:age).in_range(3..75) }
  end

  context 'associations' do
    it { should have_many(:theme_references) }
    it { should have_many(:themes).through(:theme_references) }

    it { should have_many(:genre_references) }
    it { should have_many(:genres).through(:genre_references) }

    it { should have_many(:violence_references) }
    it { should have_many(:violences).through(:violence_references) }
  end


end
