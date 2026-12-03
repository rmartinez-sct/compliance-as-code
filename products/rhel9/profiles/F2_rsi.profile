documentation_complete: true

title: 'Perfil CIS RSI Personalizado para RHEL 9'

description: |-
    Perfil de bastionado para RHEL 9 ordenado por controles CIS, con
    remediaciones personalizadas para evitar el uso de authselect en archivos
    PAM modificados manualmente.

selections:
    # Instalaciones obligatorias 
    - aa_custom_package_openscap_engine_sce_installed

    # 1.1.2.1.2 [Fase2] Ensure nodev option set on /tmp partition
    - mount_option_tmp_nodev

    # 1.1.2.1.3 [Fase2] Ensure nosuid option set on /tmp partition
    - mount_option_tmp_nosuid

    # 1.1.2.1.4 [Fase2] Ensure noexec option set on /tmp partition
    - mount_option_tmp_noexec

    # 1.5.1 [Fase2] Ensure address space layout randomization is enabled
    - sysctl_kernel_randomize_va_space

    # 1.6.6 [Fase2] Ensure system wide crypto policy disables chacha20-poly1305 for ssh
    - custom_crypto_policy_no_chacha

    # 1.7.3 [Fase2] Ensure remote login warning banner is configured properly
    - custom_banner_etc_issue_net

    # 2.4.1.2 [Fase2] Ensure permissions on /etc/crontab are configured
    - file_permissions_crontab
    - file_groupowner_crontab
    - file_owner_crontab

    # 2.4.1.3 [Fase2] Ensure permissions on /etc/cron.hourly are configured
    - file_groupowner_cron_hourly
    - file_owner_cron_hourly
    - file_permissions_cron_hourly

    # 2.4.1.5 [Fase2] Ensure permissions on /etc/cron.weekly are configured
    - file_permissions_cron_weekly
    - file_groupowner_cron_weekly
    - file_owner_cron_weekly

    # 2.4.1.6 [Fase2] Ensure permissions on /etc/cron.monthly are configured
    - file_permissions_cron_monthly
    - file_groupowner_cron_monthly
    - file_owner_cron_monthly

    # 3.3.3 [Fase2] Ensure bogus icmp responses are ignored
    - sysctl_net_ipv4_tcp_syncookies
    - sysctl_net_ipv4_icmp_ignore_bogus_error_responses

    # 3.3.6 [Fase2] Ensure secure icmp redirects are not accepted
    - sysctl_net_ipv4_conf_default_secure_redirects
    - sysctl_net_ipv4_conf_all_secure_redirects

    # 3.3.9 [Fase2] Ensure suspicious packets are logged
    - sysctl_net_ipv4_conf_default_log_martians
    - sysctl_net_ipv4_conf_all_log_martians

    # 5.1.2 [Fase2] Ensure permissions on SSH private host key files are configured
    - file_ownership_sshd_private_key
    - custom_file_groupowner_sshd_private_key
    - custom_file_permissions_sshd_private_key

    # 5.1.4 [Fase2] Ensure sshd Ciphers are configured
    - custom_sshd_ciphers

    # 5.3.3.1.1 [SF][P1] Ensure password failed attempts lockout is configured
    - custom_accounts_passwords_pam_faillock_deny
    - var_accounts_passwords_pam_faillock_deny=5

    # 5.3.3.1.2 [SF][P1] Ensure password unlock time is configured
    - custom_accounts_passwords_pam_faillock_unlock_time
    - var_accounts_passwords_pam_faillock_unlock_time=900

    # 5.3.3.2.2 [SF][P1] Ensure password length is configured
    - custom_accounts_password_pam_minlen
    - var_password_pam_minlen=14

    # 5.3.3.2.3 [SF][P1] Ensure password complexity is configured
    - accounts_password_pam_minclass
    - var_password_pam_minclass=4
    - accounts_password_pam_dcredit
    - var_password_pam_dcredit=1
    - accounts_password_pam_lcredit
    - var_password_pam_lcredit=1
    - accounts_password_pam_ocredit
    - var_password_pam_ocredit=1
    - accounts_password_pam_ucredit
    - var_password_pam_ucredit=1
    - custom_accounts_password_pam_clean_pwquality_args

    # 5.3.3.2.7 [F1][P1] Ensure password quality is enforced for the root user
    - accounts_password_pam_enforce_root

    # 5.4.1.1 [Fase2] Ensure password expiration is configured
    - accounts_password_set_max_life_existing
    - accounts_maximum_age_login_defs
    - var_accounts_maximum_age_login_defs=90

    # 5.4.2.7 [Fase2] Ensure system accounts do not have a valid login shell
    - no_shelllogin_for_systemaccounts

    # 5.4.3.2 [Fase2] Ensure default user shell timeout is configured
    - custom_accounts_tmout
    - var_accounts_tmout=15_min

    # 6.2.3.5 [Fase2] Ensure rsyslog logging is configured
    - custom_rsyslog_logging_configured

    # 6.2.4.1 [Fase2] Ensure access to all logfiles has been configured
    - custom_perms_var_log_login
    - custom_perms_var_log_apps
    - custom_perms_var_log_general
    - custom_var_log_security_non_recursive
    - custom_tmpfiles_var_log_permissions

    # 7.1.12 [Fase2] Ensure no files or directories without an owner and a group exist
    - custom_no_files_or_dirs_ungroupowned
    - custom_no_files_or_dirs_unowned

    # 7.2.1 Ensure accounts in /etc/passwd use shadowed passwords (RHEL9)
    - accounts_password_all_shadowed

    # 7.2.8 [Fase2] Ensure local interactive user home directories are configured
    # (no_shelllogin_for_systemaccounts ya está incluida en 5.4.2.7)
    - custom_file_ownership_home_directories
    - custom_file_groupownership_home_directories
    - custom_file_permissions_root_home
    - file_permissions_home_directories
    - accounts_user_interactive_home_directory_exists
