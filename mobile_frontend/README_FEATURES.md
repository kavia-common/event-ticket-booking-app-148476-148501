# Mobile Frontend Features

- Auth screens: Login, Register
- Events: List and Details
- Seat selection: placeholder grid with selectable seats
- Networking: http client with JSON handling
- JWT storage: SharedPreferences
- Backend base URL:
  - Read from `.env` key `API_BASE_URL` if present
  - Fallback: https://vscode-internal-28739-beta.beta01.cloud.kavia.ai:3001

Environment
- Provide an `.env` file at project root with:
  API_BASE_URL=https://<your-backend-host>:3001

If `.env` is absent, the app uses the fallback URL above.
