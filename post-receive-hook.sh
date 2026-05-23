#!/bin/bash
# post-receive hook - se ejecuta automáticamente al hacer git push
# Copiar a: .git/hooks/post-receive en el servidor

BRANCH=$(git rev-parse --symbolic --abbrev-ref HEAD)
ENV="produccion"

if [ "$BRANCH" == "main" ]; then
    echo "🔄 Detectado push a $BRANCH — iniciando deploy..."
    /path/to/deploy.sh "$BRANCH" "$ENV"
elif [ "$BRANCH" == "develop" ]; then
    echo "🔄 Detectado push a $BRANCH — iniciando deploy en staging..."
    /path/to/deploy.sh "$BRANCH" "staging"
else
    echo "  ℹ️  Rama $BRANCH no configurada para auto-deploy"
fi
