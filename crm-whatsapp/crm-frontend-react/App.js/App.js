import React from "react";

function App() {
  return (
    <div style={{ padding: "20px", fontFamily: "Arial" }}>
      <h1>CRM Frontend Operational</h1>
      <p>Le backend est connecté à : {process.env.REACT_APP_BACKEND_URL}</p>
    </div>
  );
}

export default App;
