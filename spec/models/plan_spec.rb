require "rails_helper"

RSpec.describe Plan, type: :model do
  it "ファクトリーで作ったプランは有効" do
    expect(build(:plan)).to be_valid
  end

  it "名前がないと無効" do
    expect(build(:plan, name: nil)).to be_invalid
  end

  it "長さも時間帯もないと無効" do
    plan = build(:plan, duration_minutes: nil)
    expect(plan).to be_invalid
  end

  it "開始時間と終了時間の両方入力は有効" do
    plan = build(:plan, duration_minutes: nil, start_time: "13:00", end_time: "19:00")
    expect(plan).to be_valid
  end

  it "終了時間だけは無効" do
    plan = build(:plan, duration_minutes: nil, end_time: "19:00")
    expect(plan).to be_invalid
  end

  it "長さと時間帯の両方は無効" do
    plan = build(:plan, start_time: "13:00", end_time: "19:00")
    plan.valid?
    expect(plan.errors[:base]).to include("長さか時間帯の、どちらか一方だけを入力してください")
  end

  it "開始時間だけの場合は無効" do
    plan = build(:plan, duration_minutes: nil, start_time: "10:00")
    expect(plan).to be_invalid
  end

  it "長さが0の場合は無効" do
    plan = build(:plan, duration_minutes: 0)
    expect(plan).to be_invalid
  end

  it "長さがマイナス値の場合は無効" do
      plan = build(:plan, duration_minutes: -1)
      expect(plan).to be_invalid
  end
end
