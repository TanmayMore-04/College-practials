// Assignment 2 - Set A - Q4: Async/Await with try...catch
// Handle a successful or rejected Promise using async, await, and try...catch.

function simulateTask(shouldSucceed) {
  return new Promise((resolve, reject) => {
    setTimeout(() => {
      if (shouldSucceed) {
        resolve("Task completed successfully!");
      } else {
        reject(new Error("Task failed due to an unexpected error."));
      }
    }, 500);
  });
}

async function runTask(shouldSucceed) {
  try {
    const result = await simulateTask(shouldSucceed);
    console.log("Success:", result);
  } catch (error) {
    console.error("Caught Error:", error.message);
  }
}

runTask(true);
runTask(false);
