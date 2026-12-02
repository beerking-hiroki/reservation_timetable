require "rails_helper"

RSpec.describe Room, type: :model do

  it "ファクトリーで作った部屋は有効" do
    expect(build(:room)).to be_valid
  end

  it "名前がないと無効" do
    expect(build(:room, name: nil)).to be_invalid
  end

  it "最小人数がないと無効" do
    expect(build(:room, min_capacity: nil)).to be_invalid
  end

  it "最大人数がないと無効" do
    expect(build(:room, max_capacity: nil)).to be_invalid
  end

  it "最大人数が最小人数より小さいと無効" do
    room = build(:room, max_capacity: 1)
    expect(room).to be_invalid
  end

  it "最小人数と最大人数が同じは有効" do
    room = build(:room, min_capacity: 1, max_capacity: 1)
    expect(room).to be_valid
  end

  it "最小人数が0の場合は無効" do
    room = build(:room, min_capacity: 0)
    expect(room).to be_invalid
  end

  it "最小人数がマイナス値の場合は無効" do
    room = build(:room, min_capacity: -1)
    expect(room).to be_invalid
  end

end
