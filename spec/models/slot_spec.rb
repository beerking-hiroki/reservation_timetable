require "rails_helper"

RSpec.describe Slot, type: :model do
  context "ウォークインの場合" do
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

  context "予約の場合" do
    it "予約として有効" do
      expect(build(:slot, :reservation)).to be_valid
    end

    it "名前がないと無効" do
    expect(build(:slot, :reservation, name: nil)).to be_invalid
    end

    it "電話番号がないと無効" do
    expect(build(:slot, :reservation, tel: nil)).to be_invalid
    end

    it "利用人数がないと無効" do
    expect(build(:slot, :reservation, headcount: nil)).to be_invalid
    end

    it "利用人数が0だと無効" do
      slot = build(:slot, :reservation, headcount: 0)
      expect(slot).to be_invalid
    end

    it "プランがないと無効" do
    expect(build(:slot, :reservation, plan: nil)).to be_invalid
    end
  end

  describe "#overlaps_with?" do
    it "予約が重なる場合はtrue" do
      slot_a = build(:slot)
      slot_b = build(:slot, start_at: Time.zone.local(2026, 12, 1, 13, 0))
      expect(slot_a.overlaps_with?(slot_b)).to be true
    end

    it "予約同士が重ならない場合はfalse" do
      slot_a = build(:slot)
      slot_b = build(:slot, start_at: Time.zone.local(2026, 12, 1, 15, 0))
      expect(slot_a.overlaps_with?(slot_b)).to be false
    end

    it "2つの予約の終了時間と開始時間がちょうどに重なってる場合true(清掃時間のためちょうどでも重なり扱い)" do
      slot_a = build(:slot)
      slot_b = build(:slot, start_at: Time.zone.local(2026, 12, 1, 14, 0))
      expect(slot_a.overlaps_with?(slot_b)).to be true
    end

    it "予約時間の範囲の中に予約が入る場合はtrue" do
      slot_a = build(:slot)
      slot_b = build(:slot, start_at: Time.zone.local(2026, 12, 1, 13, 0), end_at: Time.zone.local(2026, 12, 1, 13, 30))
      expect(slot_a.overlaps_with?(slot_b)).to be true
    end
  end

  describe "#display_name" do
    it "予約の場合は名前がある" do
      slot = build(:slot, :reservation, name: "田中")
      expect(slot.display_name).to eq("田中")
    end

    it "名前がなくウォークインの場合はウォークインと表示" do
      slot = build(:slot, name: nil)
      expect(slot.display_name).to eq("ウォークイン")
    end

    it "名前がなくブロックの場合はブロックと表示" do
      slot = build(:slot, kind: :block, name: nil)
      expect(slot.display_name).to eq("ブロック")
    end
  end
end
