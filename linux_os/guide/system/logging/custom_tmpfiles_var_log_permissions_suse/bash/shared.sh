# platform = multi_platform_sle
# reboot = false
# strategy = configure
# complexity = low
# disruption = low

TMPFILES_CONF="/usr/lib/tmpfiles.d/systemd-suse.conf"

mkdir -p /usr/lib/tmpfiles.d
touch "$TMPFILES_CONF"

# 1. Descomentar y fijar permisos 0640 para wtmp, btmp y lastlog (o añadirlas si no existen)
for logfile in wtmp btmp lastlog; do
    if grep -qE "^[[:space:]]*#*[[:space:]]*f[[:space:]]+/var/log/${logfile}[[:space:]]+" "$TMPFILES_CONF"; then
        sed -i -E "s|^[[:space:]]*#*[[:space:]]*(f[[:space:]]+/var/log/${logfile}[[:space:]]+)[^[:space:]]+(.*)|\10640\2|" "$TMPFILES_CONF"
    else
        echo "f /var/log/${logfile} 0640 root utmp -" >> "$TMPFILES_CONF"
    fi
done

# 2. Asegurar boot.msg y boot.omsg activas con 0640 root root -
for bootlog in boot.msg boot.omsg; do
    bootlog_regex="${bootlog//./\\.}"
    if grep -qE "^[[:space:]]*#*[[:space:]]*f[[:space:]]+/var/log/${bootlog_regex}[[:space:]]+" "$TMPFILES_CONF"; then
        sed -i -E "s|^[[:space:]]*#*[[:space:]]*f[[:space:]]+/var/log/${bootlog_regex}[[:space:]]+.*|f /var/log/${bootlog} 0640 root root -|" "$TMPFILES_CONF"
    else
        echo "f /var/log/${bootlog} 0640 root root -" >> "$TMPFILES_CONF"
    fi
done

# 3. Asegurar f /var/log/* 0640 root root - activa al final
if grep -qE '^[[:space:]]*#*[[:space:]]*f[[:space:]]+/var/log/\*[[:space:]]+' "$TMPFILES_CONF"; then
    sed -i -E 's|^[[:space:]]*#*[[:space:]]*f[[:space:]]+/var/log/\*[[:space:]]+.*|f /var/log/* 0640 root root -|' "$TMPFILES_CONF"
else
    echo 'f /var/log/* 0640 root root -' >> "$TMPFILES_CONF"
fi

exit 0
