// Assignment 2 - Set A - Q3: Async/Await
// Use async and await to handle a Promise that displays "Welcome to JavaScript".

function getWelcomeMessage() {
  return new Promise((resolve) => {
    setTimeout(() => {
      resolve("Welcome to JavaScript");
    }, 500);
  });
}

async function displayWelcome() {
  const message = await getWelcomeMessage();
  console.log(message);
}

displayWelcome();
