// Assignment 4 - Set A - Q3: Student component receiving props

function Student({ name, course }) {
  return (
    <div style={{ border: "1px solid #ccc", padding: "1rem", marginBottom: "1rem", borderRadius: "8px" }}>
      <h3>{name}</h3>
      <p><strong>Course:</strong> {course}</p>
    </div>
  );
}

export default Student;
