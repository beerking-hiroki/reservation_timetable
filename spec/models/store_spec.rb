require "rails_helper"

RSpec.describe Store, type: :model do
  it "ファクトリーで作った店舗は有効" do
    expect(build(:store)).to be_valid
  end

  it "店舗名が空だと無効" do
    expect(build(:store, name: nil)).to be_invalid
  end

  it "emailが空だと無効" do
    expect(build(:store, email: nil)).to be_invalid
  end

  it "営業開始時間が空だと無効" do
    expect(build(:store, open_time: nil)).to be_invalid
  end

  it "営業終了時間が空だと無効" do
    expect(build(:store, close_time: nil)).to be_invalid
  end

  describe "#opening_hours" do
    it "営業時間が9:00-19:00のとき、同じ日の9:00-19:00を返す" do
      store = build(:store, close_time: "19:00")
      range = store.opening_hours(Date.new(2026, 12, 1))
      expect(range.begin).to eq(Time.zone.local(2026, 12, 1, 9, 0))
      expect(range.end).to eq(Time.zone.local(2026, 12, 1, 19, 0))
    end

    it "営業時間が9:00-5:00のとき、営業終了時間は翌日の5:00を返す" do
      store = build(:store)
      range = store.opening_hours(Date.new(2026, 12, 1))
      expect(range.begin).to eq(Time.zone.local(2026, 12, 1, 9, 0))
      expect(range.end).to eq(Time.zone.local(2026, 12, 2, 5, 0))
    end
  end

  describe "#timeline_range" do
    it "営業開始・終了が9:00-19:00のとき、前後1時間が追加される" do
      store = build(:store, close_time: "19:00")
      range = store.timeline_range(Date.new(2026, 12, 1))
      expect(range.begin).to eq(Time.zone.local(2026, 12, 1, 8, 0))
      expect(range.end).to eq(Time.zone.local(2026, 12, 1, 20, 0))
    end

    it "営業開始・終了が9:00-5:00のとき、前後1時間が追加される" do
      store = build(:store)
      range = store.timeline_range(Date.new(2026, 12, 1))
      expect(range.begin).to eq(Time.zone.local(2026, 12, 1, 8, 0))
      expect(range.end).to eq(Time.zone.local(2026, 12, 2, 6, 0))
    end
  end
end
