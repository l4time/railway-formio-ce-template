#!/bin/sh
set -eu

PORT="${PORT:-8080}"
FORMIO_PROTOCOL="${FORMIO_PROTOCOL:-https}"

MONGO_CONNECTION="${FORMIO_MONGO_URL:-${MONGO_URL:-${DATABASE_URL:-}}}"
JWT_SECRET_VALUE="${JWT_SECRET:-${FORMIO_JWT_SECRET:-}}"
MONGO_SECRET_VALUE="${MONGO_SECRET:-${FORMIO_MONGO_SECRET:-}}"

if [ -z "$MONGO_CONNECTION" ]; then
  echo "Missing MongoDB connection. Set FORMIO_MONGO_URL, MONGO_URL, or DATABASE_URL." >&2
  exit 1
fi

if [ -z "${ROOT_EMAIL:-}" ]; then
  echo "Missing ROOT_EMAIL for the initial Form.io root account." >&2
  exit 1
fi

if [ -z "${ROOT_PASSWORD:-}" ]; then
  echo "Missing ROOT_PASSWORD for the initial Form.io root account." >&2
  exit 1
fi

if [ -z "$JWT_SECRET_VALUE" ]; then
  echo "Missing JWT_SECRET or FORMIO_JWT_SECRET." >&2
  exit 1
fi

if [ -z "$MONGO_SECRET_VALUE" ]; then
  echo "Missing MONGO_SECRET or FORMIO_MONGO_SECRET." >&2
  exit 1
fi

PUBLIC_URL="${FORMIO_PUBLIC_URL:-}"
PUBLIC_HOST="${FORMIO_PUBLIC_HOST:-}"

if [ -z "$PUBLIC_URL" ] && [ -n "${RAILWAY_PUBLIC_DOMAIN:-}" ]; then
  PUBLIC_URL="${FORMIO_PROTOCOL}://${RAILWAY_PUBLIC_DOMAIN}"
fi

if [ -z "$PUBLIC_HOST" ] && [ -n "${RAILWAY_PUBLIC_DOMAIN:-}" ]; then
  PUBLIC_HOST="$RAILWAY_PUBLIC_DOMAIN"
fi

if [ -z "$PUBLIC_URL" ]; then
  PUBLIC_URL="http://localhost:${PORT}"
fi

if [ -z "$PUBLIC_HOST" ]; then
  PUBLIC_HOST="$(printf '%s' "$PUBLIC_URL" | sed -E 's#^[a-zA-Z][a-zA-Z0-9+.-]*://##; s#/.*$##')"
fi

export PORT
export PUBLIC_HOST PUBLIC_URL MONGO_CONNECTION MONGO_SECRET_VALUE JWT_SECRET_VALUE NODE_CONFIG

NODE_CONFIG="$(node -e '
const env = process.env;
const config = {
  port: Number(env.PORT || 8080),
  host: env.PUBLIC_HOST,
  protocol: env.PUBLIC_URL.startsWith("https://") ? "https" : "http",
  domain: env.PUBLIC_URL,
  allowedOrigins: ["*"],
  mongo: env.MONGO_CONNECTION,
  mongoSecret: env.MONGO_SECRET_VALUE,
  jwt: {
    secret: env.JWT_SECRET_VALUE,
    expireTime: 240
  }
};
process.stdout.write(JSON.stringify(config));
')"

exec node --no-node-snapshot main
