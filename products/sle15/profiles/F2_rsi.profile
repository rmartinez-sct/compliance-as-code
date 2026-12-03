documentation_complete: true

title: 'Perfil CIS / RSI Personalizado (SUSE 15)'

description: |-
    Perfil a medida para SUSE Linux Enterprise 15 ordenado por controles CIS,
    con reglas de bastionado nativas y personalizadas (Custom SCE/Bash).

selections:
    # 1.1.2.1.2 [Fase2] Ensure nodev option set on /tmp partition (SUSE15)
    - mount_option_tmp_nodev

    # 1.1.3 [P1] [Fase2] Ensure noexec option set on /tmp partition (SUSE15)
    - mount_option_tmp_noexec

    # 1.1.5 [P1] [Fase2] Ensure nosuid option set on /tmp partition (SUSE15)
    - mount_option_tmp_nosuid

    # 1.2.3 [P1] [Fase2] Ensure gpgcheck is globally activated
    - custom_ensure_gpgcheck_zypper
    - ensure_gpgcheck_globally_activated

    # 1.6.1 [P2] [Fase2] Ensure core dumps are restricted
    - sysctl_fs_suid_dumpable
    - disable_users_coredumps
    - coredump_disable_storage
    - coredump_disable_backtraces

    # 1.6.2 [P1] [Fase2] Ensure XD/NX support is enabled
    - bios_enable_execution_restrictions

    # 1.7.1.2 [P1] [Fase2] Ensure AppArmor is enabled in the bootloader configuration
    - custom_grub2_enable_apparmor

    # 1.8.1.2 [RSI][P2] [Fase2] Ensure local login warning banner is configured properly
    - custom_banner_etc_issue_rsi

    # 1.8.1.3 [RSI][P2] [Fase2] Ensure remote login warning banner is configured properly (SUSE15)
    - custom_banner_etc_issue_net

    # 1.8.1.6 [P2] [Fase2] Ensure permissions on /etc/issue.net are configured
    - file_owner_etc_issue_net
    - file_groupowner_etc_issue_net
    - file_permissions_etc_issue_net

    # 2.2.5 [P1] Ensure DHCP Server is not installed (y Xorg)
    - custom_xorg_x11_server_removed
    - package_dhcp_removed

    # 2.2.10 [P1] [Fase2] Ensure FTP Server is not installed
    - package_vsftpd_removed

    # 2.2.11 [P3] Ensure HTTP server is not installed
    - package_httpd_removed

    # 2.2.13 [P1] [Fase2] Ensure Samba is not installed
    - package_samba_removed

    # 2.2.15 [P1] [Fase2] Ensure net-snmp is not installed
    - package_net-snmp_removed

    # 2.3.1 [P1] [Fase2] Ensure NIS Client is not installed
    - package_ypbind_removed

    # 3.2.2 [P1] Ensure packet redirect sending is disabled
    - sysctl_net_ipv4_conf_default_send_redirects
    - sysctl_net_ipv4_conf_all_send_redirects

    # 3.3.3 [P1] [Fase2] Ensure secure ICMP redirects are not accepted
    - sysctl_net_ipv4_conf_default_secure_redirects
    - sysctl_net_ipv4_conf_all_secure_redirects

    # 3.3.4 [P1] [Fase2] Ensure suspicious packets are logged
    - sysctl_net_ipv4_conf_all_log_martians
    - sysctl_net_ipv4_conf_default_log_martians

    # 3.3.7 [P1] [Fase2] Ensure Reverse Path Filtering is enabled
    - sysctl_net_ipv4_conf_all_rp_filter
    - sysctl_net_ipv4_conf_default_rp_filter

    # 4.2.3 [P3] [Fase2] Ensure permissions on all logfiles are configured
    - custom_var_log_security_recursive_suse
    - custom_tmpfiles_var_log_permissions_suse

    # 5.1.3 [P2] [Fase2] Ensure permissions on /etc/cron.hourly are configured (SUSE15)
    - file_groupowner_cron_hourly
    - file_owner_cron_hourly
    - file_permissions_cron_hourly

    # 5.1.5 [P2] [Fase2] Ensure permissions on /etc/cron.weekly are configured (SUSE15)
    - file_permissions_cron_weekly
    - file_groupowner_cron_weekly
    - file_owner_cron_weekly

    # 5.1.6 [P2] [Fase2] Ensure permissions on /etc/cron.monthly are configured (SUSE15)
    - file_permissions_cron_monthly
    - file_groupowner_cron_monthly
    - file_owner_cron_monthly

    # 5.1.8 [P2] [Fase2] Ensure cron is restricted to authorized users
    - custom_cron_allow_strict_suse
    - file_cron_deny_not_exist

    # 5.2.1 [P1] [Fase2] Ensure permissions on /etc/ssh/sshd_config are configured
    - file_permissions_sshd_config
    - file_groupowner_sshd_config
    - file_owner_sshd_config

    # 5.2.13 [P1] [Fase2] Ensure only strong Ciphers are used (y RSA/Rhosts)
    - custom_sshd_disable_rsa_authentication
    - sshd_disable_rhosts_rsa
    - sshd_use_strong_ciphers

    # 5.2.15 [P1] [Fase2] Ensure only strong Key Exchange algorithms are used
    - custom_sshd_use_strong_kex
    - custom_sshd_include_config_d

    # 5.2.16 [P1] [Fase2] Ensure SSH Idle Timeout Interval is configured
    - custom_sshd_set_keepalive_max
    - var_sshd_set_keepalive=3
    - custom_sshd_set_idle_timeout
    - sshd_idle_timeout_value=5_minutes

    # 5.2.17 [P1] [Fase2] Ensure SSH LoginGraceTime is set to one minute or less
    - sshd_set_login_grace_time
    - var_sshd_set_login_grace_time=60

    # 5.3.1 [F2][P1][NC] Ensure password creation requirements are configured
    - cracklib_accounts_password_pam_dcredit
    - var_password_pam_dcredit=1
    - cracklib_accounts_password_pam_lcredit
    - var_password_pam_lcredit=1
    - cracklib_accounts_password_pam_minlen
    - var_password_pam_minlen=14
    - cracklib_accounts_password_pam_ocredit
    - var_password_pam_ocredit=1
    - cracklib_accounts_password_pam_retry
    - var_password_pam_retry=3
    - cracklib_accounts_password_pam_ucredit
    - var_password_pam_ucredit=1

    # 5.3.2 [F2][P1][NC] Ensure lockout for failed password attempts is configured
    - custom_accounts_passwords_pam_tally2_deny_users
    - custom_accounts_passwords_pam_tally2_suse
    - var_password_pam_tally2=5
    - custom_pam_tally2_unlock_time_suse
    - var_accounts_passwords_pam_tally2_unlock_time=900
    - custom_pam_login_tally2
    - custom_pam_common_account_tally2
    - custom_pam_login_try_first_pass_suse
    - zz_custom_pam_enforce_order

    # 5.3.3 [F3][P1][NC] Ensure password reuse is limited
    - accounts_password_pam_pwhistory_enabled
    - accounts_password_pam_pwhistory_remember
    - var_password_pam_remember=5

    # 5.4.1.2 [F2][RSI][NC] Ensure password expiration is 365 days or less
    - accounts_password_set_max_life_existing
    - accounts_maximum_age_login_defs
    - var_accounts_maximum_age_login_defs=90

    # 5.4.1.3 [P1] [Fase2] Ensure minimum days between password changes is configured
    - accounts_password_set_min_life_existing
    - accounts_minimum_age_login_defs
    - var_accounts_minimum_age_login_defs=1

    # 5.4.2 [P2] [Fase2] Ensure system accounts are secured
    # (accounts_password_all_shadowed ya está incluida en 6.2.1)
    - no_password_auth_for_systemaccounts
    - custom_system_accounts_nologin_suse

    # 5.4.4 [P1] [Fase2] Ensure default user shell timeout is configured
    - custom_accounts_tmout
    - var_accounts_tmout=15_min

    # 6.1.9 / 6.1.10 [P3] [Fase2] Ensure no unowned or ungrouped files or directories exist
    - custom_no_files_or_dirs_ungroupowned_unowned_suse

    # 6.2.1 Ensure accounts in /etc/passwd use shadowed passwords
    - accounts_password_all_shadowed

    # 6.2.3 [P1] Ensure root is the only UID 0 account
    - accounts_no_uid_except_zero

    # 6.2.5 [P1] [Fase2] Ensure all users' home directories exist
    - custom_home_directory_exists_suse

    # 6.2.6 [P1] [Fase2] Ensure users' home directories permissions are 750 or more restrictive
    - aa_custom_nscd_disable_passwd_group_cache
    - custom_file_permissions_home_directories_750_suse

    # 6.2.7 [P1] [Fase2] Ensure users own their home directories
    - custom_file_ownership_home_directories_suse

    # 6.2.8 [P3] [Fase2] Ensure users' dot files are not group or world writable
    - custom_user_dot_files_no_group_other_write

    # 6.2.14 [P1] Ensure no duplicate UIDs exist
    - custom_no_duplicate_uids_suse

    # 6.2.18 [P3] [Fase2] Ensure shadow group is empty
    - ensure_shadow_group_empty
