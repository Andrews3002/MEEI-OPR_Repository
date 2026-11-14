#!/usr/bin/env bash
set -e

RESOURCE_GROUP="opr_rg"
TEMPLATE_FILE="infra/azdeploy.json"

if [ -z "$DB_ADMIN_PASSWORD" ]; then
  echo "Error: DB_ADMIN_PASSWORD is not set. Run: export DB_ADMIN_PASSWORD='Your Password'"
  exit 1
fi

if [ -z "$MY_IP_ADDRESS" ]; then
  echo "Error: MY_IP_ADDRESS is not set. Run: export MY_IP_ADDRESS='Your ip address'"
  exit 1
fi

if [ -z "$FLASK_SECRET_KEY" ] || [ -z "$JWT_SECRET_KEY" ]; then
  echo "Error: set FLASK_SECRET_KEY and JWT_SECRET_KEY first"
  exit 1
fi

echo "1. Running pre-deployment template validation..."
az deployment group validate \
  --resource-group "$RESOURCE_GROUP" \
  --template-file "$TEMPLATE_FILE" \
  --parameters dbAdminPassword="$DB_ADMIN_PASSWORD" flaskSecretKey="$FLASK_SECRET_KEY" jwtSecretKey="$JWT_SECRET_KEY" myIpAddress="$MY_IP_ADDRESS" \
  --output none

echo "2. Validation passed! Deploying resources..."
az deployment group create \
  --resource-group "$RESOURCE_GROUP" \
  --template-file "$TEMPLATE_FILE" \
  --parameters dbAdminPassword="$DB_ADMIN_PASSWORD" flaskSecretKey="$FLASK_SECRET_KEY" jwtSecretKey="$JWT_SECRET_KEY" myIpAddress="$MY_IP_ADDRESS"