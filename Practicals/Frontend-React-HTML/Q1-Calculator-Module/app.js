// Assignment 3 - Set B - Q1: Use Calculator Module

const calc = require("./calculator");

const x = 20;
const y = 5;

console.log(`Addition (${x} + ${y})       :`, calc.add(x, y));
console.log(`Subtraction (${x} - ${y})    :`, calc.subtract(x, y));
console.log(`Multiplication (${x} * ${y}) :`, calc.multiply(x, y));
console.log(`Division (${x} / ${y})       :`, calc.divide(x, y));
