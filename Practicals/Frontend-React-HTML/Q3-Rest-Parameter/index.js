// Assignment 1 - Set B - Q3: Rest Parameter
// sumNumbers(...nums) accepts arbitrary numeric arguments and returns their sum.

function sumNumbers(...nums) {
  return nums.reduce((total, current) => total + current, 0);
}

console.log("sumNumbers(10, 20):", sumNumbers(10, 20));
console.log("sumNumbers(1, 2, 3, 4, 5):", sumNumbers(1, 2, 3, 4, 5));
console.log("sumNumbers():", sumNumbers());
