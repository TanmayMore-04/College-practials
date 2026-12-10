# Practicals — Web Technology & Advanced Database (`CMP51104A`)

Structured practical solutions based on [Web Tech & ADB lab.pdf](../Web%20Tech%20%26%20ADB%20lab.pdf).

## Directory Structure

- `Frontend-React-HTML/`
  - `Assignment-1-JavaScript-ES6-Features/` (Set A: Q1–Q4, Set B: Q1–Q3)
  - `Assignment-2-Promises-and-Async-Await/` (Set A: Q1–Q4, Set B: Q1–Q4)
  - `Assignment-3-Nodejs-HTTP-Server-and-Modules/` (Set A: Q1–Q4, Set B: Q1–Q5)
  - `Assignment-4-Reactjs-Fundamentals/` (Set A: Q1–Q5, Set B: Q1–Q7)
- `Advanced-Databases/`
  - `common_schema_and_seed.sql`
  - `Assignment-1-Nested-Queries/` (Set A: Q1–Q4, Set B: Q1–Q3)
  - `Assignment-2-Stored-Functions/` (Set A: Q1–Q4, Set B: Q1–Q3)
  - `Assignment-3-Cursors/` (Set A: Q1–Q3, Set B: Q1–Q2)
  - `Assignment-4-Triggers/` (Set A: Q1–Q3, Set B: Q1–Q2)

## How to Run

### 1. JavaScript & Node.js (Assignments 1–3)
```bash
node index.js
# or for Assignment 3:
node app.js
node server.js
```

### 2. React.js (Assignment 4)
Inside any question folder (e.g., `Set-A/Q1-React-Application`):
```bash
npm install
npm run dev
```

### 3. PostgreSQL & PL/pgSQL (Advanced Databases Assignments 1–4)
Each `solution.sql` file is self-contained (includes `CREATE TABLE`, sample `INSERT` statements, and the query/function/cursor/trigger + test calls):
```bash
psql -U postgres -d your_database -f solution.sql
```
