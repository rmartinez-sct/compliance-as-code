documentation_complete: true

title: 'Perfil F2_rsi'

description: |-
    Perfil de bastionado F2_rsi ordenado por controles CIS.

selections:
    # Instalaciones necesarias
    - aa_custom_package_openscap_engine_sce_installed

    # 1.1.2.1.2 [P1] [Fase2] Ensure nodev option set on /tmp partition
    - mount_option_tmp_nodev

    # 1.1.2.1.3 [P1] Ensure nosuid option set on /tmp partition
    - mount_option_tmp_nosuid

    # 1.1.2.1.4 [P1] Ensure noexec option set on /tmp partition
    - mount_option_tmp_noexec

    # 1.3.2 [P1] [Fase2] Ensure permissions on bootloader config are configured
    - file_groupowner_grub2_cfg
    - file_groupowner_user_cfg
    - file_groupowner_user_cfg_grubenv
    - file_owner_grub2_cfg
    - file_owner_user_cfg
    - file_owner_user_cfg_grubenv
    - file_permissions_grub2_cfg
    - file_permissions_user_cfg
    - file_permissions_user_cfg_grubenv
    - file_permissions_efi_grub2_cfg_rsi
    - file_groupowner_efi_grub2_cfg
    - file_owner_efi_grub2_cfg

    # 1.4.1 [P1] [Fase2] Ensure address space layout randomization (ASLR) is enabled
    - sysctl_kernel_randomize_va_space

    # 1.5.1.6 [P1] [Fase2] Ensure no unconfined services exist (marcada en amarillo en Excel)
    #- selinux_confinement_of_daemons

    # 1.7.4 [P1] Ensure access to /etc/motd is configured
    - file_permissions_etc_motd
    - file_groupowner_etc_motd
    - file_owner_etc_motd

    # 3.3.3 [P1] [Fase2] Ensure bogus icmp responses are ignored
    - sysctl_net_ipv4_icmp_ignore_bogus_error_responses

    # 3.3.6 [P1] [Fase2] Ensure secure icmp redirects are not accepted
    - sysctl_net_ipv4_conf_default_secure_redirects
    - sysctl_net_ipv4_conf_all_secure_redirects

    # 3.3.9 [SF][P1] Ensure suspicious packets are logged
    - sysctl_net_ipv4_conf_all_log_martians
    - sysctl_net_ipv4_conf_default_log_martians

    # 3.3.10 [P1] Ensure tcp syn cookies is enabled
    - sysctl_net_ipv4_tcp_syncookies

    # 4.1.1.2 [P1] [Fase2] Ensure permissions on /etc/crontab are configured
    - file_permissions_crontab
    - file_groupowner_crontab
    - file_owner_crontab

    # 4.1.1.3 [P1] [Fase2] Ensure permissions on /etc/cron.hourly are configured
    - file_groupowner_cron_hourly
    - file_owner_cron_hourly
    - file_permissions_cron_hourly

    # 4.1.1.5 [P1] [Fase2] Ensure permissions on /etc/cron.weekly are configured
    - file_permissions_cron_weekly
    - file_groupowner_cron_weekly
    - file_owner_cron_weekly

    # 4.1.1.6 [P1] [Fase2] Ensure permissions on /etc/cron.monthly are configured
    - file_permissions_cron_monthly
    - file_groupowner_cron_monthly
    - file_owner_cron_monthly

    # 4.2.2 [F3][P1][NC] Ensure permissions on SSH private host key files are configured
    - file_ownership_sshd_private_key
    - file_groupownership_sshd_private_key
    - file_permissions_sshd_private_key

    # 4.4.3.1.1 [F1][P1][NA] Ensure password failed attempts lockout is configured
    - custom_accounts_passwords_pam_faillock_deny
    - var_accounts_passwords_pam_faillock_deny=5

    # 4.4.3.1.2 [F1][P1][NA] Ensure password unlock time is configured
    - custom_accounts_passwords_pam_faillock_unlock_time
    - var_accounts_passwords_pam_faillock_unlock_time=900

    # 4.4.3.2.2 [SF][P1] Ensure password length is configured
    - custom_accounts_password_pam_minlen
    - var_password_pam_minlen=14

    # 4.4.3.2.3 [F3][P1][NC] Ensure password complexity is configured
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

    # 4.4.3.2.7 [F1][P1] Ensure password quality is enforced for the root user
    - accounts_password_pam_enforce_root

    # 4.5.1.2 [RSI] [Fase2] Ensure password expiration is 365 days or less
    - accounts_password_set_max_life_existing
    - accounts_maximum_age_login_defs
    - var_accounts_maximum_age_login_defs=90

    # 4.5.2.3 [Fase2] Ensure system accounts are secured
    # (accounts_password_all_shadowed ya está incluida en 6.2.1)
    - no_shelllogin_for_systemaccounts
    - no_password_auth_for_systemaccounts

    # 4.5.3.2 [P1][NC] Ensure default user shell timeout is configured
    - custom_accounts_tmout
    - var_accounts_tmout=15_min

    # 6.2.1 [P1] Ensure accounts in /etc/passwd use shadowed passwords
    - accounts_password_all_shadowed

    # 6.2.10 [P1] Ensure local interactive user home directories are configured
    # (no_shelllogin_for_systemaccounts ya está incluida en 4.5.2.3)
    - custom_file_ownership_home_directories
    - custom_file_groupownership_home_directories
    - custom_file_permissions_root_home
    - file_permissions_home_directories
    - accounts_user_interactive_home_directory_exists

    # 6.2.11 [P1] [Fase2] Ensure local interactive user dot files access is configured
    - accounts_user_dot_group_ownership
    - accounts_user_dot_no_world_writable_programs
    - accounts_user_dot_user_ownership
    - no_rhost_files
    - no_forward_files
    - accounts_users_netrc_file_permissions
    - file_permission_all_dot
    - file_permission_user_bash_history
