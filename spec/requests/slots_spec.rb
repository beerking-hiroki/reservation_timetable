require "rails_helper"

RSpec.describe "Slots", type: :request do
  let(:store) { create(:store) }
  let(:room) { create(:room, store: store) }
  let(:slot) { create(:slot, room: room) }
  let(:other_store) { create(:store) }
  let(:other_room) { create(:room, store: other_store) }
  let(:other_slot) { create(:slot, room: other_room) }
  let(:new_time) { Time.zone.local(2026, 12, 1, 15, 0) }

  it "未ログインの場合、ログイン画面へ" do
    patch move_slot_path(slot)
    expect(response).to redirect_to(login_path)
  end

  it "ログイン済みの場合、枠をタイムテーブルから動かせる" do
    login_as(store)
    patch move_slot_path(slot), params: { slot: { room_id: room.id, start_at: new_time } }
    expect(response).to redirect_to(root_path(date: new_time.to_date))
    expect(slot.reload.start_at).to eq(new_time)
    expect(slot.reload.end_at).to eq(new_time + 2.hours)
  end

  it "ログイン済みの場合、終了時間がプランの終了時間になる" do
    login_as(store)
    plan = create(:plan, :time_range, store: store)
    plan_slot = create(:slot, :reservation, room: room, plan: plan)
    patch move_slot_path(plan_slot), params: { slot: { room_id: room.id, start_at: new_time } }
    expect(plan_slot.reload.end_at).to eq(Time.zone.local(2026, 12, 1, 18, 0))
  end

  it "ログイン済みの場合、予約を削除できる" do
    login_as(store)
    delete slot_path(slot)
    expect(Slot.exists?(slot.id)).to be false
    expect(response).to redirect_to(root_path)
  end

  it "ログイン済みの場合、予約情報更新できる" do
    login_as(store)
    reservation_slot = create(:slot, :reservation, room: room, name: "田中")
    patch slot_path(reservation_slot), params: { slot: { room_id: room.id, name: "佐藤" } }
    expect(reservation_slot.reload.name).to eq("佐藤")
    expect(response).to redirect_to(root_path(date: reservation_slot.start_at.to_date))
  end

  it "ログイン済みでも、他の店舗の枠は削除できない" do
    login_as(store)
    delete slot_path(other_slot)
    expect(Slot.exists?(other_slot.id)).to be true
    expect(response).to have_http_status(:not_found)
  end

  it "ログイン済みでも、他の店舗の枠は移動できない" do
    login_as(store)
    patch move_slot_path(other_slot), params: { slot: { room_id: room.id, start_at: new_time } }
    expect(other_slot.reload.start_at).to eq(Time.zone.local(2026, 12, 1, 12, 0))
    expect(response).to have_http_status(:not_found)
  end

  it "ログイン済みでも、他の店舗の枠は更新できない" do
    login_as(store)
    patch slot_path(other_slot), params: { slot: { room_id: room.id, name: "佐藤" } }
    expect(other_slot.reload.name).to be_nil
    expect(response).to have_http_status(:not_found)
  end

  it "夜から朝までの時間帯プラン(22:00〜翌5:00)の予約を、22:00 → 23:00 に動かしたとき、終了が、翌日の5:00になるか" do
    login_as(store)
    plan = create(:plan, :time_range, store: store, start_time: "22:00", end_time: "5:00")
    reservation_slot = create(:slot, :reservation, room: room, plan: plan, start_at: Time.zone.local(2026, 12, 1, 22, 0))

    patch move_slot_path(reservation_slot), params: { slot: { room_id: room.id, start_at: Time.zone.local(2026, 12, 1, 23, 0) } }
    expect(response).to redirect_to(root_path(date: new_time.to_date))
    expect(reservation_slot.reload.start_at).to eq(Time.zone.local(2026, 12, 1, 23, 0))
    expect(reservation_slot.reload.end_at).to eq(Time.zone.local(2026, 12, 2, 5, 0))
  end
end
