// Assignment 1 - Set A - Q2: Arrow Functions
// Arrow function squareAndCube(num) returning an object with square and cube.

const squareAndCube = (num) => ({
  number: num,
  square: num ** 2,
  cube: num ** 3,
});

console.log("Input 4:", squareAndCube(4));
console.log("Input 7:", squareAndCube(7));
