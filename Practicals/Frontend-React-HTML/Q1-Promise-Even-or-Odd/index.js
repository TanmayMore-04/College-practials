// Assignment 2 - Set A - Q1: Promise - Even or Odd
// Resolve the Promise for an even number and reject it for an odd number.
// Handle the result using .then() and .catch().

function checkEvenOrOdd(num) {
  return new Promise((resolve, reject) => {
    if (num % 2 === 0) {
      resolve(`${num} is an Even number.`);
    } else {
      reject(`${num} is an Odd number.`);
    }
  });
}

checkEvenOrOdd(12)
  .then((message) => console.log("Resolved:", message))
  .catch((error) => console.log("Rejected:", error));

checkEvenOrOdd(7)
  .then((message) => console.log("Resolved:", message))
  .catch((error) => console.log("Rejected:", error));
