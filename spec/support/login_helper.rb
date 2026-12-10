module LoginHelper
  def login_as(store, password: "password")
    post login_path, params: { email: store.email, password: password }
  end
end
