require "rails_helper"

RSpec.describe Store, type: :model do
  it "ファクトリーで作った店舗は有効" do
    expect(build(:store)).to be_valid
  end
end
