Storybook for PayLink frontend

Quick start

1. Install dependencies in the `frontend` folder:

```bash
cd frontend
npm install
```

2. Run Storybook:

```bash
npm run storybook
```

Build storybook for production:

```bash
npm run build-storybook
```

Notes
- Storybook loads the project's Tailwind CSS from `src/index.css`.
- Stories added: `Button`, `InputBox`, `Heading`.
- If you use a different package manager (pnpm/yarn) adapt the commands accordingly.

Running with Docker

You can build and run both the backend (API) and the Storybook static site using Docker Compose from the repository root.

```bash
# build and start (backend on 3006, storybook on 6006)
docker-compose up --build
```

After that open:

http://localhost:6006  # Storybook (served by nginx)
http://localhost:3006  # Backend API

To stop and remove containers:

```bash
docker-compose down
```
