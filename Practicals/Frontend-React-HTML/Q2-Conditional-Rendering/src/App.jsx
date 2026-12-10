// Assignment 4 - Set B - Q2: Conditional Rendering (Pass if marks >= 40, else Fail)

import { useState } from "react";

function App() {
  const [marks, setMarks] = useState("");
  const numericMarks = Number(marks);
  const hasValidMarks = marks.trim() !== "" && !Number.isNaN(numericMarks);

  return (
    <div style={{ fontFamily: "sans-serif", padding: "2rem" }}>
      <h1>Student Result Checker</h1>
      <label htmlFor="marks">Enter Marks: </label>
      <input
        id="marks"
        type="number"
        min="0"
        max="100"
        value={marks}
        onChange={(e) => setMarks(e.target.value)}
        placeholder="0 - 100"
      />
      {hasValidMarks && (
        <h2 style={{ color: numericMarks >= 40 ? "green" : "red" }}>
          Result: {numericMarks >= 40 ? "Pass" : "Fail"}
        </h2>
      )}
    </div>
  );
}

export default App;
