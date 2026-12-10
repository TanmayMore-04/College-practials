// Assignment 4 - Set B - Q3: Display three student names using map()

function App() {
  const students = ["Aarav Sharma", "Priya Deshmukh", "Rohan Kulkarni"];

  return (
    <div style={{ fontFamily: "sans-serif", padding: "2rem" }}>
      <h1>Student List</h1>
      <ul>
        {students.map((name, index) => (
          <li key={index}>{name}</li>
        ))}
      </ul>
    </div>
  );
}

export default App;
