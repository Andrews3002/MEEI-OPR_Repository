#!/usr/bin/env bash
set -euo pipefail

# Load .env variables into the current shell session
if [ -f .env ]; then
  set -a
  source .env
  set +a
fi

echo "1. Running pre-deployment template validation..."
az deployment group validate \
  --resource-group "$RESOURCE_GROUP" \
  --template-file "$TEMPLATE_FILE" \
  --parameters appName="$APP_NAME" dbAdminUser="$DB_ADMIN_USER" dbAdminPassword="$DB_ADMIN_PASSWORD" flaskSecretKey="$FLASK_SECRET_KEY" jwtSecretKey="$JWT_SECRET_KEY" myIpAddress="$MY_IP_ADDRESS" planName="${PLAN_NAME}" webAppName="${WEB_APP_NAME}" dbServerName="${DB_SERVER_NAME}" dbName="${DB_NAME}" \
  --output none

echo "2. Validation passed! Deploying resources..."
az deployment group create \
  --resource-group "$RESOURCE_GROUP" \
  --template-file "$TEMPLATE_FILE" \
  --parameters appName="$APP_NAME" dbAdminUser="$DB_ADMIN_USER" dbAdminPassword="$DB_ADMIN_PASSWORD" flaskSecretKey="$FLASK_SECRET_KEY" jwtSecretKey="$JWT_SECRET_KEY" myIpAddress="$MY_IP_ADDRESS" planName="${PLAN_NAME}" webAppName="${WEB_APP_NAME}" dbServerName="${DB_SERVER_NAME}" dbName="${DB_NAME}" \