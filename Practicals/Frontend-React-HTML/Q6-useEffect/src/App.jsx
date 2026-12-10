// Assignment 4 - Set B - Q6: useEffect displaying "Component Loaded" on mount

import { useEffect, useState } from "react";

function App() {
  const [status, setStatus] = useState("Loading...");

  useEffect(() => {
    setStatus("Component Loaded");
    console.log("Component Loaded");
  }, []);

  return (
    <div style={{ fontFamily: "sans-serif", padding: "2rem" }}>
      <h1>useEffect Lifecycle Demo</h1>
      <p>{status}</p>
    </div>
  );
}

export default App;
