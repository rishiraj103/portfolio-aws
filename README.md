# Portfolio

A Next.js homepage backed by Django REST Framework and Django admin. The public homepage reads profile and project content from the API on each request; if the API is unavailable or has not been seeded, it displays bundled starter content instead.

## Run locally

Requirements: Node.js 20.9+ and Python 3.10+.

### Backend

```sh
cd backend
python -m venv .venv
# Windows: .venv\Scripts\activate; macOS/Linux: source .venv/bin/activate
pip install -r requirements.txt
python manage.py migrate
python manage.py loaddata initial_content
python manage.py createsuperuser
python manage.py runserver
```

Visit http://127.0.0.1:8000/admin/ to edit the profile and projects. The read-only endpoint is http://127.0.0.1:8000/api/home/. Load the fixture once on a fresh database; reloading it overwrites its original records.

### Frontend

```sh
cd frontend
npm install
npm run dev
```

Visit http://localhost:3000. Set `API_URL` in `frontend/.env.local` to the backend origin if it differs from `http://127.0.0.1:8000`. This URL is used server-side by Next.js.

## Deployment

Run Django behind a production WSGI server with persistent storage and HTTPS. Set a strong `DJANGO_SECRET_KEY`, `DJANGO_DEBUG=False`, `DJANGO_ALLOWED_HOSTS`, and `CSRF_TRUSTED_ORIGINS` (comma-separated origins). Configure `CORS_ALLOWED_ORIGINS` if browser clients need API access. Run migrations and `collectstatic`, and serve static files with your web server. SQLite is convenient locally; use a production database and backups for durable hosted content. Set the Next.js `API_URL` to the reachable backend origin, then run `npm run build` and `npm start`. The development secret and default debug mode must not be used in production.
