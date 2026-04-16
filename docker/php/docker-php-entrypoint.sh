#!/usr/bin/env sh
set -e

# -------------------------------
# Определяем host для Xdebug (Mac / Linux)
# -------------------------------
XDEBUG_CLIENT_HOST="host.docker.internal"
if ! ping -c1 -W1 "$XDEBUG_CLIENT_HOST" >/dev/null 2>&1; then
  if command -v ip >/dev/null 2>&1; then
    XDEBUG_CLIENT_HOST="$(/sbin/ip route | awk '/default/ { print $3 }')"
  elif command -v route >/dev/null 2>&1; then
    XDEBUG_CLIENT_HOST="$(route -n | awk '/UG[ \t]/{print $2}')"
  fi
fi

XDEBUG_FILE="/etc/php/8.3/mods-available/xdebug.ini"

cat > "$XDEBUG_FILE" <<EOF
zend_extension=/usr/lib/php/20230831/xdebug.so
xdebug.mode=debug
xdebug.start_with_request=yes
xdebug.client_host=host.docker.internal
xdebug.client_port=9003
xdebug.idekey=PHPSTORM
xdebug.discover_client_host=0
xdebug.log_level=10
xdebug.log=/tmp/xdebug.log
EOF

ln -sf "$XDEBUG_FILE" /etc/php/8.3/fpm/conf.d/20-xdebug.ini

touch /tmp/xdebug.log
chmod 777 /tmp/xdebug.log

echo "Xdebug configured for host: ${XDEBUG_CLIENT_HOST}"
echo "Xdebug log file: /tmp/xdebug.log"

# -------------------------------
# Запуск FPM (или любой CMD)
# -------------------------------
exec "$@"
