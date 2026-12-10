// Assignment 4 - Set B - Q4: List of subjects using map() with unique key

function App() {
  const subjects = [
    { id: "SUB101", name: "Web Technology" },
    { id: "SUB102", name: "Advanced Database Management Systems" },
    { id: "SUB103", name: "Research Methodology" },
    { id: "SUB104", name: "Java Programming" },
  ];

  return (
    <div style={{ fontFamily: "sans-serif", padding: "2rem" }}>
      <h1>Subject List</h1>
      <ul>
        {subjects.map((subject) => (
          <li key={subject.id}>
            <strong>{subject.id}:</strong> {subject.name}
          </li>
        ))}
      </ul>
    </div>
  );
}

export default App;
