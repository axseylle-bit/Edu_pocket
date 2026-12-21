#!/usr/bin/env bash
set -euo pipefail

CACHE_BASE="${XDG_CACHE_HOME:-/opt/render/project/.cache}"
mkdir -p "$CACHE_BASE"
FLUTTER_DIR="$CACHE_BASE/flutter"

if [ ! -x "$FLUTTER_DIR/bin/flutter" ]; then
  echo "Installation de Flutter (canal stable) dans $FLUTTER_DIR..."
  rm -rf "$FLUTTER_DIR"
  git clone --depth 1 --branch stable https://github.com/flutter/flutter.git "$FLUTTER_DIR"
else
  echo "Réutilisation du SDK Flutter en cache ($FLUTTER_DIR)..."
fi

export PATH="$FLUTTER_DIR/bin:$PATH"
flutter --version
flutter config --enable-web --no-analytics

cd philo_pocket
flutter pub get

DART_DEFINES=()
if [ -n "${SUPABASE_URL:-}" ]; then
  DART_DEFINES+=("--dart-define=SUPABASE_URL=${SUPABASE_URL}")
fi
if [ -n "${SUPABASE_ANON_KEY:-}" ]; then
  DART_DEFINES+=("--dart-define=SUPABASE_ANON_KEY=${SUPABASE_ANON_KEY}")
fi

BUILD_NUM="$(date -u +%Y%m%d%H%M%S)"
echo "Build Web EduPocket (build-number=${BUILD_NUM})..."

flutter build web --release --no-web-resources-cdn --pwa-strategy=none --build-number="${BUILD_NUM}" "${DART_DEFINES[@]}"
