#!/usr/bin/env bash
set -euo pipefail

DEPLOY_SHA="${1:?Expected a commit SHA}"
PROJECT_DIR="/home/ubuntu/portfolio-aws"

cd "$PROJECT_DIR"

# Refuse to overwrite tracked local changes on the server.
git diff --quiet
git diff --cached --quiet

git fetch origin main

# If a newer commit has reached main, let its workflow deploy it instead.
LATEST_SHA="$(git rev-parse origin/main)"
if [ "$DEPLOY_SHA" != "$LATEST_SHA" ]; then
    echo "A newer commit is on main; skipping this older deployment."
    exit 0
fi

git checkout main
git merge --ff-only "$DEPLOY_SHA"

echo "Deploying commit: $(git rev-parse --short HEAD)"

# Update and migrate Django.
cd "$PROJECT_DIR/backend"
.venv/bin/pip install -r requirements.txt gunicorn

set -a
source /etc/portfolio/backend.env
set +a

.venv/bin/python manage.py check
.venv/bin/python manage.py migrate --noinput
.venv/bin/python manage.py collectstatic --noinput

sudo mkdir -p /var/www/portfolio-static
sudo cp -a staticfiles/. /var/www/portfolio-static/

# Rebuild Next.js.
cd "$PROJECT_DIR/frontend"
npm ci
npm run build

# Restart the existing services.
sudo systemctl restart portfolio-backend
sudo systemctl restart portfolio-frontend

# Check that both services and their local endpoints respond.
sudo systemctl is-active --quiet portfolio-backend
sudo systemctl is-active --quiet portfolio-frontend

curl --fail --silent --show-error \
  --retry 15 --retry-connrefused --retry-delay 2 --max-time 3 \
  -H 'Host: localhost' \
  http://127.0.0.1:8000/api/home/ > /dev/null

curl --fail --silent --show-error \
  --retry 15 --retry-connrefused --retry-delay 2 --max-time 3 \
  http://127.0.0.1:3000/ > /dev/null

echo "Deployment completed successfully."