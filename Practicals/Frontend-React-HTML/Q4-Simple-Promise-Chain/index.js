// Assignment 2 - Set B - Q4: Simple Promise Chain
// Use two simple Promises and execute the second Promise after the first completes.

function firstStep() {
  return new Promise((resolve) => {
    setTimeout(() => {
      console.log("First Promise completed: User verified.");
      resolve({ userId: 101, name: "Sneha Patil" });
    }, 500);
  });
}

function secondStep(user) {
  return new Promise((resolve) => {
    setTimeout(() => {
      console.log(`Second Promise completed: Profile loaded for ${user.name}.`);
      resolve(`Welcome, ${user.name} (ID: ${user.userId})`);
    }, 500);
  });
}

firstStep()
  .then((user) => secondStep(user))
  .then((finalMessage) => console.log("Final Output:", finalMessage))
  .catch((error) => console.error("Error in chain:", error));
