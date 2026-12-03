require 'rails_helper'

RSpec.describe "Ratings", type: :request do
  def create_user(username, email)
    User.create!(username: username, email: email, password: "Rei123")
  end

  def create_product(user)
    category = Category.create!(name: "Doce")
    product = Product.new(
      name: "Cone trufado",
      price: 6.00,
      description: "Um delicioso cone trufado!",
      user: user
    )
    product.categories << category
    product.photo = fixture_file_upload(Rails.root.join("public/cone.jpg"), "image/jpeg")
    product.save!
    product
  end

  def sign_in(user)
    post "/login/authenticate", params: { user: user.username, password: "Rei123" }
  end

  describe "Acessar página de avaliações" do
    it "redireciona para o login quando não está logado" do
      seller = create_user("vendedor", "vendedor@example.com")
      product = create_product(seller)

      get new_product_rating_path(product_id: product.id)

      expect(response).to redirect_to(login_index_path)
    end

    it "mostra o formulário quando está logado" do
      seller = create_user("vendedor", "vendedor@example.com")
      buyer = create_user("comprador", "comprador@example.com")
      product = create_product(seller)
      sign_in(buyer)

      get new_product_rating_path(product_id: product.id)

      expect(response).to have_http_status(:ok)
      expect(response).to render_template(:new)
    end
  end

  describe "Fazer uma avaliação" do
    it "redireciona para o login e não grava quando não está logado" do
      seller = create_user("vendedor", "vendedor@example.com")
      product = create_product(seller)

      expect {
        post product_ratings_path(product_id: product.id), params: { rate_value: 5, commentary: "Muito Bom!" }
      }.not_to change(Rating, :count)

      expect(response).to redirect_to(login_index_path)
    end

    it "grava a nota, o comentário, o usuário e o produto e redireciona" do
      seller = create_user("vendedor", "vendedor@example.com")
      buyer = create_user("comprador", "comprador@example.com")
      product = create_product(seller)
      sign_in(buyer)

      expect {
        post product_ratings_path(product_id: product.id), params: { rate_value: 5, commentary: "Muito Bom!" }
      }.to change(Rating, :count).by(1)

      rating = Rating.last
      expect(rating.rate_value).to eq(5)
      expect(rating.commentary).to eq("Muito Bom!")
      expect(rating.user).to eq(buyer)
      expect(rating.product).to eq(product)
      expect(response).to redirect_to(product_path(id: product.id))
    end

    it "não grava uma segunda avaliação do mesmo usuário no mesmo produto" do
      seller = create_user("vendedor", "vendedor@example.com")
      buyer = create_user("comprador", "comprador@example.com")
      product = create_product(seller)
      sign_in(buyer)
      post product_ratings_path(product_id: product.id), params: { rate_value: 5, commentary: "Muito Bom!" }

      expect {
        post product_ratings_path(product_id: product.id), params: { rate_value: 4, commentary: "Bom também" }
      }.not_to change(Rating, :count)

      expect(response.body).to include("Você já avaliou este produto")
    end

    it "permite que outro usuário avalie o mesmo produto" do
      seller = create_user("vendedor", "vendedor@example.com")
      buyer = create_user("comprador", "comprador@example.com")
      other = create_user("outro", "outro@example.com")
      product = create_product(seller)

      sign_in(buyer)
      post product_ratings_path(product_id: product.id), params: { rate_value: 5, commentary: "Muito Bom!" }
      sign_in(other)

      expect {
        post product_ratings_path(product_id: product.id), params: { rate_value: 3, commentary: "Regular" }
      }.to change(Rating, :count).by(1)
    end

    it "avisa com as mensagens de validação quando a avaliação é inválida" do
      seller = create_user("vendedor", "vendedor@example.com")
      buyer = create_user("comprador", "comprador@example.com")
      product = create_product(seller)
      sign_in(buyer)

      expect {
        post product_ratings_path(product_id: product.id), params: { rate_value: 5, commentary: "" }
      }.not_to change(Rating, :count)

      expect(response.body).to include("alert(")
      expect(response.body).to include("A avaliação precisa ter um comentário!")
    end
  end

  describe "ver uma avaliação" do
    it "mostra uma mensagem quando não há avaliações" do
      seller = create_user("vendedor", "vendedor@example.com")
      product = create_product(seller)

      get product_ratings_path(product_id: product.id)

      expect(response.body).to include("Não há avaliações para este produto")
    end

    it "mostra as avaliações gravadas" do
      seller = create_user("vendedor", "vendedor@example.com")
      buyer = create_user("Zé linguiçeiro", "ze@example.com")
      product = create_product(seller)
      Rating.create!(rate_value: 5, commentary: "Que linguiçona!", user: buyer, product: product)

      get product_ratings_path(product_id: product.id)

      expect(response.body).to include("Zé linguiçeiro")
      expect(response.body).to include("Que linguiçona!")
      expect(response.body).to include(">5<")
    end
  end
end
