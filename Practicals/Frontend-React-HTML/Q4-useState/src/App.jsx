// Assignment 4 - Set A - Q4: Counter using useState with Increment button

import { useState } from "react";

function App() {
  const [count, setCount] = useState(0);

  return (
    <div style={{ fontFamily: "sans-serif", padding: "2rem" }}>
      <h1>Simple Counter</h1>
      <p style={{ fontSize: "1.5rem" }}>Count: {count}</p>
      <button onClick={() => setCount((c) => c + 1)}>Increment</button>
    </div>
  );
}

export default App;
