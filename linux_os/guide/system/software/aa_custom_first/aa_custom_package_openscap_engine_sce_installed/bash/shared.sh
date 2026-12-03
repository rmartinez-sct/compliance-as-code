# platform = multi_platform_rhel
# reboot = false
# strategy = enable
# complexity = low
# disruption = low

if ! rpm -q --quiet openscap-engine-sce; then
    dnf install -y openscap-engine-sce
fi
