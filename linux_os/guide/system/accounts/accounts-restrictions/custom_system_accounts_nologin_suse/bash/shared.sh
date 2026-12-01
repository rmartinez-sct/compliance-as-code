# platform = multi_platform_sle
# reboot = false
# strategy = restrict
# complexity = low
# disruption = low

uid_min="$(awk '/^\s*UID_MIN/{print $2; exit}' /etc/login.defs)"
uid_min="${uid_min:-1000}"

if [ -x /usr/sbin/nologin ]; then
    nologin_shell="/usr/sbin/nologin"
else
    nologin_shell="/sbin/nologin"
fi

while IFS=: read -r user pass uid gid info home shell; do
    # Ignorar cuentas excluidas y entradas NIS (+)
    case "$user" in
        root|sync|shutdown|halt|+*) continue ;;
    esac

    # Validar que el UID es numérico y menor que UID_MIN
    case "$uid" in
        ''|*[!0-9]*) continue ;;
    esac
    [ "$uid" -ge "$uid_min" ] && continue

    # Ignorar si ya tiene una shell no interactiva
    case "$shell" in
        /usr/sbin/nologin|/sbin/nologin|/bin/false|/usr/bin/false) continue ;;
    esac

    usermod -s "$nologin_shell" "$user"
done < /etc/passwd

exit 0
