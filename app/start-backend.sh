#!/bin/bash

export FLASK_APP="${FLASK_APP:-run.py}"
export FLASK_DB_TYPE="${FLASK_DB_TYPE:-postgres}"
export FLASK_DB_USER="${FLASK_DB_USER:-postgres}"
export FLASK_DB_NAME="${FLASK_DB_NAME:-postgres}"
export FLASK_DB_PASSWORD="${FLASK_DB_PASSWORD:-secretpass}"
export FLASK_DB_HOST="${FLASK_DB_HOST:-localhost}"
export FLASK_DB_PORT="${FLASK_DB_PORT:-5432}"

exec flask run --host=0.0.0.0 --port=5000