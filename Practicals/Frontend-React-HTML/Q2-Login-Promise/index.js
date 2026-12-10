// Assignment 2 - Set B - Q2: Login Promise
// Check username and password; display "Login Successful" or "Invalid Login".

function authenticateUser(username, password) {
  const validUser = "admin";
  const validPass = "pass123";

  return new Promise((resolve, reject) => {
    if (username === validUser && password === validPass) {
      resolve("Login Successful");
    } else {
      reject("Invalid Login");
    }
  });
}

authenticateUser("admin", "pass123")
  .then((msg) => console.log("Attempt 1:", msg))
  .catch((err) => console.log("Attempt 1:", err));

authenticateUser("admin", "wrong")
  .then((msg) => console.log("Attempt 2:", msg))
  .catch((err) => console.log("Attempt 2:", err));
