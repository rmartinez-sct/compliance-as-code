# platform = multi_platform_sle
# reboot = false
# strategy = configure
# complexity = low
# disruption = low

NSCD_CONF="/etc/nscd.conf"

if [ -f "$NSCD_CONF" ]; then
    for cache_type in passwd group; do
        if grep -qE "^[[:space:]]*enable-cache[[:space:]]+${cache_type}[[:space:]]+" "$NSCD_CONF"; then
            sed -i -E "s|^([[:space:]]*enable-cache[[:space:]]+${cache_type}[[:space:]]+).*|\1no|" "$NSCD_CONF"
        else
            printf '\tenable-cache\t\t%s\t\tno\n' "$cache_type" >> "$NSCD_CONF"
        fi
    done

    if systemctl is-active --quiet nscd 2>/dev/null; then
        systemctl restart nscd
    fi
fi

exit 0
