# AgroSentinel API documentation

Static Swagger UI site documenting every backend route of [AgroSentinel](https://github.com/naimulRakib/agro-sentinel-lite), the rice-leaf crop disease vs pollution damage app built by Team Green Hydra for Aethermind 2026.

- **[index.html](index.html):** Swagger UI over the spec. It runs offline, with no CDN.
- **[openapi.yaml](openapi.yaml) / [openapi.json](openapi.json):** the OpenAPI 3.1 spec, 31 paths and 35 operations. Import it into Postman, Insomnia or any Swagger tool.
- **[TESTING.md](TESTING.md):** how to check every call: the automatic `npm run api-check`, and a role-by-role manual checklist for Swagger UI and curl with the expected answers.
- **[API.md](API.md):** a readable reference for every call: auth, parameters, request fields and rules, examples, responses and error codes, plus curl examples.

## What the API covers

| Area | Calls |
|---|---|
| Auth | sign up, log in, log out (session cookie) |
| Plots | list, create, update and delete farms |
| Scans | upload a leaf photo, get the verdict, image, evidence report, outcome, officer verify |
| Farm records | surveys, sprays, water reports, lab results |
| Officers and field staff | field reports with photos |
| Partners | API keys, anonymised outbreak feed (JSON or CSV), MCP endpoint |
| Account | export my data, delete my account |
| Admin | list, create and switch off field and officer accounts |
| System | health check, the spec itself |

## Authentication

- **App users:** `POST /api/auth/login` sets an HttpOnly `as_session` cookie. There is no bearer token for app users.
- **Partners:** an `x-api-key` header, with a key created by a dealer or admin.
- **Errors:** always `{ "error": "<code>" }`, with codes 400, 401, 403, 404, 409, 413, 415 and 429.

## Try it live

**Live demo copy (Demo Day, 21 December 2026):** https://russia-inn-huntington-carolina.trycloudflare.com/api-docs

This is a temporary link to a demo copy of the app running on the team's laptop. It has its own demo data, and photo analysis falls back to the offline result. Sign in with `POST /api/auth/login` (for example `farmer1@gmail.com` / `12345678`); the browser keeps the cookie for the other calls. The link only works while that laptop is on, and it changes if the tunnel restarts. If it doesn't open, run the app yourself as shown below.

This site itself is read-only, so *Try it out* is switched off: there is no backend behind a static page. To call the APIs on your own machine, run the app and open its own Swagger page:

```bash
git clone https://github.com/naimulRakib/agro-sentinel-lite && cd agro-sentinel-lite
cp .env.example .env      # set AUTH_SECRET
npm install && npm run db:setup && npm run dev
# open http://localhost:3000/api-docs and run POST /api/auth/login (farmer1@gmail.com / 12345678)
```

## Deploy on Vercel

1. Import this repository in Vercel.
2. Framework preset: **Other**. Leave the build command and output directory empty.
3. Deploy. The site is plain static files; `vercel.json` only adds clean URLs and headers.

## Keeping it in sync

The spec is generated from the app's Zod schemas (`lib/openapi.ts`), and a test in the app fails if a route is not documented. After an API change:

```bash
./sync.sh ../agro-sentinel-lite   # runs `npm run openapi` there and copies the spec, API.md and TESTING.md here
git commit -am "docs: refresh API spec" && git push
```

## Licences

The docs content is MIT, like the app. Swagger UI 5.36.0 (`swagger-ui-dist`) is Apache-2.0; its licence and notice are in [swagger-ui/](swagger-ui/).
