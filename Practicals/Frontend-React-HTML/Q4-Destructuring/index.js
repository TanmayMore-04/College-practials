// Assignment 1 - Set A - Q4: Destructuring
// Create a student object ({name, age, course, marks}) and extract
// name and marks into standalone variables using object destructuring.

const student = {
  name: "Priya Deshmukh",
  age: 22,
  course: "M.Sc. (Computer Applications)",
  marks: 91,
};

const { name, marks } = student;

console.log("Student Object:", student);
console.log("Extracted Name:", name);
console.log("Extracted Marks:", marks);
