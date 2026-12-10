// Assignment 1 - Set A - Q1: let and const
// Demonstrate block scope differences between let and const,
// proving const re-assignment throws a TypeError while let allows re-assignment.

console.log("=== Block Scope Demonstration ===");
{
  let blockLet = "Inside block (let)";
  const blockConst = "Inside block (const)";
  console.log(blockLet);
  console.log(blockConst);

  // Re-assigning let inside the block works
  blockLet = "Updated inside block (let)";
  console.log("After reassignment:", blockLet);
}

try {
  console.log(blockLet);
} catch (err) {
  console.log("Accessing blockLet outside block:", err.name, "-", err.message);
}

try {
  console.log(blockConst);
} catch (err) {
  console.log("Accessing blockConst outside block:", err.name, "-", err.message);
}

console.log("\n=== Re-assignment Demonstration ===");
let count = 10;
console.log("Initial let count:", count);
count = 20;
console.log("Reassigned let count:", count);

const pi = 3.14;
console.log("Initial const pi:", pi);
try {
  pi = 3.14159;
} catch (err) {
  console.log("Reassigning const threw:", err.name, "-", err.message);
}
