#!/bin/bash
# =============================================================
# deployer.sh - Deploy automático desde Git
# =============================================================
# Uso: ./deploy.sh <branch> [entorno]
# Ejemplo: ./deploy.sh main produccion
# =============================================================

set -e

BRANCH="${1:-main}"
ENV="${2:-produccion}"
DATE=$(date "+%Y%m%d_%H%M%S")
DEPLOY_DIR="/appdata/deploy/$ENV"
RELEASE_DIR="$DEPLOY_DIR/releases/$DATE"
CURRENT_LINK="$DEPLOY_DIR/current"
KEEP_RELEASES=5

echo "🚀 DeployerPHP - Desplegando $BRANCH en $ENV"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

# 1. Clonar release
echo "📦 Clonando release..."
mkdir -p "$DEPLOY_DIR/releases"
git clone --branch "$BRANCH" --depth 1 . "$RELEASE_DIR"

# 2. Instalar dependencias
echo "📥 Instalando dependencias..."
cd "$RELEASE_DIR"
[ -f composer.json ] && composer install --no-dev --optimize-autoloader
[ -f package.json ] && npm ci --production

# 3. Tests
echo "🧪 Ejecutando tests..."
[ -f vendor/bin/phpunit ] && php vendor/bin/phpunit || echo "  ⚠️  No tests configured"

# 4. Activar release
echo "🔗 Activando release..."
ln -sfn "$RELEASE_DIR" "$CURRENT_LINK"

# 5. Limpiar releases viejos
echo "🧹 Limpiando releases antiguos..."
cd "$DEPLOY_DIR/releases"
ls -t | tail -n +$((KEEP_RELEASES+1)) | xargs -r rm -rf

echo ""
echo "✅ Deploy completado: $BRANCH → $ENV"
echo "   Release: $RELEASE_DIR"
echo "   Fecha: $DATE"
