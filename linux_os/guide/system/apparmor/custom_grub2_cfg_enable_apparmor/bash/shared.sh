# platform = multi_platform_sle
# reboot = true
# strategy = configure
# complexity = low
# disruption = low

DEFAULT_GRUB="/etc/default/grub"
GRUB_CFG="/boot/grub2/grub.cfg"

if [ -f "$DEFAULT_GRUB" ]; then
    if grep -qE '^[[:space:]]*GRUB_CMDLINE_LINUX=' "$DEFAULT_GRUB"; then
        tmpfile=$(mktemp)
        awk '
            /^[[:space:]]*GRUB_CMDLINE_LINUX=/ {
                sub(/^[[:space:]]*GRUB_CMDLINE_LINUX=/, "")
                sub(/[[:space:]]*#.*$/, "")
                sub(/[[:space:]]+$/, "")
                if ((substr($0, 1, 1) == "\"" && substr($0, length($0), 1) == "\"") ||
                    (substr($0, 1, 1) == "\x27" && substr($0, length($0), 1) == "\x27")) {
                    $0 = substr($0, 2, length($0) - 2)
                }
                if ($0 !~ /(^|[[:space:]])apparmor=1([[:space:]]|$)/) {
                    $0 = ($0 == "" ? "apparmor=1" : $0 " apparmor=1")
                }
                if ($0 !~ /(^|[[:space:]])security=apparmor([[:space:]]|$)/) {
                    $0 = ($0 == "" ? "security=apparmor" : $0 " security=apparmor")
                }
                print "GRUB_CMDLINE_LINUX=\"" $0 "\""
                next
            }
            { print }
        ' "$DEFAULT_GRUB" > "$tmpfile" && cat "$tmpfile" > "$DEFAULT_GRUB"
        rm -f "$tmpfile"
    else
        echo 'GRUB_CMDLINE_LINUX="apparmor=1 security=apparmor"' >> "$DEFAULT_GRUB"
    fi
fi

if [ -x /usr/sbin/grub2-mkconfig ] && [ -f "$GRUB_CFG" ]; then
    /usr/sbin/grub2-mkconfig -o "$GRUB_CFG"
elif command -v grub2-mkconfig >/dev/null 2>&1 && [ -f "$GRUB_CFG" ]; then
    grub2-mkconfig -o "$GRUB_CFG"
fi
