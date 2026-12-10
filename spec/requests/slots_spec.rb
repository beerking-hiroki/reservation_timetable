require "rails_helper"

RSpec.describe "Slots", type: :request do
  let(:store) { create(:store) }
  let(:room) { create(:room, store: store) }
  let(:slot) { create(:slot, room: room) }
  let(:new_time) { Time.zone.local(2026, 12, 1, 15, 0) }
  
  it "未ログインの場合、ログイン画面へ" do
    patch move_slot_path(slot)
    expect(response).to redirect_to(login_path)
  end

  it "ログイン済みなら枠をタイムテーブルから動かせる" do
    login_as(store)
    patch move_slot_path(slot), params: {slot: { room_id: room.id, start_at: new_time }}
    expect(response).to redirect_to(root_path(date: new_time.to_date))
    expect(slot.reload.start_at).to eq(new_time)
    expect(slot.reload.end_at).to eq(new_time + 2.hours)
  end
end
