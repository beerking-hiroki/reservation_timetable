require "rails_helper"

RSpec.describe "Slots", type: :request do
  let(:slot) { create(:slot) }
  
  it "未ログインの場合、ログイン画面へ" do
    patch move_slot_path(slot)
    expect(response).to redirect_to(login_path)
  end
end