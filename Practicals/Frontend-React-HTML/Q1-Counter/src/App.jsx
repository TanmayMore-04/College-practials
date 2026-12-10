// Assignment 4 - Set B - Q1: Counter with Increment and Decrement buttons

import { useState } from "react";

function App() {
  const [count, setCount] = useState(0);

  return (
    <div style={{ fontFamily: "sans-serif", padding: "2rem" }}>
      <h1>Counter App</h1>
      <p style={{ fontSize: "1.5rem" }}>Count: {count}</p>
      <button onClick={() => setCount((c) => c + 1)}>Increment</button>
      <button onClick={() => setCount((c) => c - 1)} style={{ marginLeft: "0.5rem" }}>
        Decrement
      </button>
    </div>
  );
}

export default App;
