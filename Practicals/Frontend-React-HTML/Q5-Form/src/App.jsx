// Assignment 4 - Set A - Q5: React Form to accept and display student name

import { useState } from "react";

function App() {
  const [studentName, setStudentName] = useState("");
  const [submittedName, setSubmittedName] = useState("");

  const handleSubmit = (e) => {
    e.preventDefault();
    setSubmittedName(studentName.trim());
  };

  return (
    <div style={{ fontFamily: "sans-serif", padding: "2rem" }}>
      <h1>Student Name Form</h1>
      <form onSubmit={handleSubmit}>
        <label htmlFor="studentName">Student Name: </label>
        <input
          id="studentName"
          type="text"
          value={studentName}
          onChange={(e) => setStudentName(e.target.value)}
          placeholder="Enter student name"
          required
        />
        <button type="submit" style={{ marginLeft: "0.5rem" }}>
          Submit
        </button>
      </form>
      <p style={{ marginTop: "1rem" }}>
        <strong>Live Input:</strong> {studentName || "None"}
      </p>
      {submittedName && (
        <p>
          <strong>Submitted Student Name:</strong> {submittedName}
        </p>
      )}
    </div>
  );
}

export default App;
