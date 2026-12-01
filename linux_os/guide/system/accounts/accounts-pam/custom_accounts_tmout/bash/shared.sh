# platform = multi_platform_all

{{{ bash_instantiate_variables("var_accounts_tmout") }}}

# Eliminar cualquier configuración activa de TMOUT en otros archivos
for f in /etc/profile /etc/bashrc /etc/bash.bashrc /etc/profile.d/*.sh; do
    if [ -f "$f" ] && [ "$f" != "/etc/profile.d/timeout.sh" ]; then
        if grep -qE '^[^#]*\bTMOUT\b' "$f"; then
            sed -i '/^[^#]*\bTMOUT\b/d' "$f"
        fi
    fi
done

# Crear/sobrescribir el archivo maestro con el formato exacto
cat << EOF > /etc/profile.d/timeout.sh
TMOUT=$var_accounts_tmout
readonly TMOUT
export TMOUT
EOF

chmod 0644 /etc/profile.d/timeout.sh
