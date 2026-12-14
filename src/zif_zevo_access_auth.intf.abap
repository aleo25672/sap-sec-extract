INTERFACE zif_zevo_access_auth
  PUBLIC.

  METHODS check_user_display
    RAISING zcx_zevo_access.

  METHODS check_role_display
    RAISING zcx_zevo_access.

  METHODS check_profile_display
    RAISING zcx_zevo_access.

  METHODS check_audit_display
    RAISING zcx_zevo_access.

  METHODS check_system_log_display
    RAISING zcx_zevo_access.
ENDINTERFACE.
