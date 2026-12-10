import Student from "./components/Student.jsx";

function App() {
  return (
    <div style={{ fontFamily: "sans-serif", padding: "2rem" }}>
      <h1>Student Props Example</h1>
      <Student name="Aarav Joshi" course="M.Sc. (Computer Applications)" />
      <Student name="Neha Kulkarni" course="M.Sc. (Computer Science)" />
    </div>
  );
}

export default App;
