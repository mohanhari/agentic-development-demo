import { useState } from "react";
import { ProjectList } from "./components/ProjectList";
import { ProjectView } from "./components/ProjectView";
import { UserSwitcher } from "./components/UserSwitcher";

export default function App() {
  const [selectedId, setSelectedId] = useState<number | null>(null);

  return (
    <div className="app">
      <header className="topbar">
        <h1>Acme Projects</h1>
        <UserSwitcher />
      </header>
      <div className="layout">
        <aside className="sidebar">
          <ProjectList selectedId={selectedId} onSelect={setSelectedId} />
        </aside>
        <main className="main">
          {selectedId ? (
            <ProjectView projectId={selectedId} />
          ) : (
            <p className="muted">Pick a project on the left.</p>
          )}
        </main>
      </div>
    </div>
  );
}
