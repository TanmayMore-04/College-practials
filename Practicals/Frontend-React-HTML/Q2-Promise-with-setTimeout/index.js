// Assignment 2 - Set A - Q2: Promise with setTimeout()
// Display "Data fetched successfully" after 2 seconds using setTimeout().

function fetchData() {
  return new Promise((resolve) => {
    setTimeout(() => {
      resolve("Data fetched successfully");
    }, 2000);
  });
}

console.log("Fetching data...");
fetchData().then((message) => {
  console.log(message);
});
