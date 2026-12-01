# platform = multi_platform_all
# reboot = false
# strategy = configure
# complexity = low
# disruption = low

TMPFILES_CONF="/usr/lib/tmpfiles.d/var.conf"

mkdir -p /usr/lib/tmpfiles.d
touch "$TMPFILES_CONF"

# 1. Asegurar f /var/log/* 0640 root root - activa
if grep -qE '^[[:space:]]*#*[[:space:]]*f[[:space:]]+/var/log/\*[[:space:]]+' "$TMPFILES_CONF"; then
    sed -i -E 's|^[[:space:]]*#*[[:space:]]*f[[:space:]]+/var/log/\*[[:space:]]+.*|f /var/log/* 0640 root root -|' "$TMPFILES_CONF"
else
    echo 'f /var/log/* 0640 root root -' >> "$TMPFILES_CONF"
fi

# 2. Descomentar y fijar permisos 0640 para wtmp, btmp y lastlog (o añadirlas si no existen)
for logfile in wtmp btmp lastlog; do
    if grep -qE "^[[:space:]]*#*[[:space:]]*f[[:space:]]+/var/log/${logfile}[[:space:]]+" "$TMPFILES_CONF"; then
        sed -i -E "s|^[[:space:]]*#*[[:space:]]*(f[[:space:]]+/var/log/${logfile}[[:space:]]+)[^[:space:]]+(.*)|\10640\2|" "$TMPFILES_CONF"
    else
        echo "f /var/log/${logfile} 0640 root utmp -" >> "$TMPFILES_CONF"
    fi
done

exit 0
