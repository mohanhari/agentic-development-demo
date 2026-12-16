const USER_KEY = "acme.userId";

// DEMO ONLY: who we are acting as. The API reads this from the X-User-Id header.
export const DEMO_USERS = [
  { id: "1", name: "Asha" },
  { id: "2", name: "Ben" },
] as const;

export function getUserId(): string {
  try {
    return localStorage.getItem(USER_KEY) ?? DEMO_USERS[0].id;
  } catch {
    return DEMO_USERS[0].id;
  }
}

export function setUserId(id: string): void {
  try {
    localStorage.setItem(USER_KEY, id);
  } catch {
    // Storage can be unavailable (private mode); the default user is used instead.
  }
}

export class ApiError extends Error {
  readonly status: number;

  constructor(status: number, message: string) {
    super(message);
    this.status = status;
  }
}

export async function apiFetch<T>(path: string, init: RequestInit = {}): Promise<T> {
  const response = await fetch(`/api${path}`, {
    ...init,
    headers: {
      "Content-Type": "application/json",
      "X-User-Id": getUserId(),
      ...init.headers,
    },
  });

  if (!response.ok) {
    const body = await response.json().catch(() => ({}));
    throw new ApiError(response.status, body.error ?? `Request failed (${response.status})`);
  }

  return (await response.json()) as T;
}
