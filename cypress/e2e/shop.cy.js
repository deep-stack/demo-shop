describe("Basket", () => {
  it("adds up the chosen items", () => {
    cy.visit("/index.html");
    cy.contains("button", "Add apples").click();
    cy.contains("button", "Add bread").click();
    cy.get("#basket-count").should("have.text", "2");
    cy.get("#basket-total").should("have.text", "£5.70");
  });
});

describe("Order", () => {
  it("asks for at least one item", () => {
    cy.visit("/order.html");
    cy.contains("button", "Pay and order")
      .click();
    cy.get("#order-message").should("have.text", "Choose at least one item.");
  });

  it("clicks a button that is not there (fails on purpose)", () => {
    cy.visit("/order.html");
    cy.get("#not-a-button", { timeout: 1000 }).click();
  });
});
