# platform = multi_platform_sle
# reboot = false
# strategy = configure
# complexity = low
# disruption = low

PAM_FILE="/etc/pam.d/login"

if [ -f "$PAM_FILE" ]; then
    sed -i -E '/^[[:space:]]*auth[[:space:]]+required[[:space:]]+pam_unix\.so([[:space:]]|$)/{
        /\btry_first_pass\b/! s/[[:space:]]*$/ try_first_pass/
    }' "$PAM_FILE"
fi

exit 0
