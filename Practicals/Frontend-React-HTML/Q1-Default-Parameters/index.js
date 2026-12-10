// Assignment 1 - Set B - Q1: Default Parameters
// calculateTotalBill(price, taxRate = 18, discount = 5)

function calculateTotalBill(price, taxRate = 18, discount = 5) {
  const discountAmount = (price * discount) / 100;
  const priceAfterDiscount = price - discountAmount;
  const taxAmount = (priceAfterDiscount * taxRate) / 100;
  const finalAmount = priceAfterDiscount + taxAmount;

  return Number(finalAmount.toFixed(2));
}

console.log("Default tax (18%) & discount (5%) on 1000:", calculateTotalBill(1000));
console.log("Custom tax (12%) & default discount (5%) on 1000:", calculateTotalBill(1000, 12));
console.log("Custom tax (10%) & custom discount (10%) on 1000:", calculateTotalBill(1000, 10, 10));
