RSpec.describe "Basket", type: :feature do
  it "adds up the chosen items" do
    visit "/index.html"
    click_on "Add apples"
    click_on "Add bread"
    expect(page).to have_css("#basket-count", text: "2")
    expect(find("#basket-total")).to have_text("£5.70")
  end

  it "removes an item again", driver: :selenium_chrome_headless do
    visit "/index.html"
    click_on "Add milk"
    find("#basket-items")
      .click_on("Remove")
    expect(page).to have_content("Your basket is empty.")
  end
end

RSpec.describe "Help", type: :feature do
  it "asks for a question before sending" do
    visit "/support.html"
    click_on "Send question"
    expect(page).to have_content("Write your question first.")
  end

  it "clicks a button that is not there (fails on purpose)" do
    visit "/support.html"
    click_on "Not a button"
  end
end

RSpec.describe "Pages", type: :feature, driver: :rack_test do
  it "lists the prices" do
    visit "/index.html"
    expect(page).to have_content("Apples, £3.20")
  end
end
