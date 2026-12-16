import { useState } from "react";
import { useQueryClient } from "@tanstack/react-query";
import { DEMO_USERS, getUserId, setUserId } from "../api/client";

export function UserSwitcher() {
  const queryClient = useQueryClient();
  const [userId, setLocalUserId] = useState(getUserId);

  function handleChange(id: string) {
    setUserId(id);
    setLocalUserId(id);
    queryClient.invalidateQueries();
  }

  return (
    <label className="user-switcher">
      Acting as{" "}
      <select value={userId} onChange={(event) => handleChange(event.target.value)}>
        {DEMO_USERS.map((user) => (
          <option key={user.id} value={user.id}>
            {user.name}
          </option>
        ))}
      </select>
    </label>
  );
}
