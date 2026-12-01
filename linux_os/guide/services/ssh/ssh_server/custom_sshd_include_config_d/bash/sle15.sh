# platform = multi_platform_sle
# reboot = false
# strategy = configure
# complexity = low
# disruption = low

SSHD_CONFIG="/etc/ssh/sshd_config"
INCLUDE_LINE="Include /etc/ssh/sshd_config.d/*.conf"

if [ -f "$SSHD_CONFIG" ]; then
    if ! grep -qiE '^[[:space:]]*Include[[:space:]]+/etc/ssh/sshd_config\.d/\*\.conf([[:space:]]|$|#)' "$SSHD_CONFIG"; then
        tmpfile=$(mktemp)
        printf '%s\n' "$INCLUDE_LINE" > "$tmpfile"
        cat "$SSHD_CONFIG" >> "$tmpfile"
        cat "$tmpfile" > "$SSHD_CONFIG"
        rm -f "$tmpfile"
    fi
fi

exit 0
EOF
