require "rails_helper"

RSpec.describe Slot, type: :model do
  it "ファクトリーで作ったスロットは有効" do
    expect(build(:slot)).to be_valid
  end

  it "種類が空の場合は無効" do
    expect(build(:slot, kind: nil)).to be_invalid
  end

  it "開始時間が空の場合は無効" do
    slot = (build(:slot, start_at: nil, end_at: Time.zone.local(2026, 12, 1, 12, 0)))
    expect(slot).to be_invalid
  end

  it "終了時間が空の場合は無効" do
    expect(build(:slot, end_at: nil)).to be_invalid
  end

  it "開始時間と終了時間が同じは無効" do
    slot = build(:slot, end_at: Time.zone.local(2026, 12, 1, 12, 0))
    expect(slot).to be_invalid
  end

  it "終了時間が開始時間より前は無効" do
    slot = build(:slot)
    slot.end_at = slot.start_at - 1.minutes
    expect(slot).to be_invalid
  end
end
