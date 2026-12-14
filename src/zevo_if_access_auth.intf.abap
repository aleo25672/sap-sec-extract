INTERFACE zevo_if_access_auth
  PUBLIC.

  METHODS check_user_display
    RAISING zevo_cx_access.

  METHODS check_role_display
    RAISING zevo_cx_access.

  METHODS check_profile_display
    RAISING zevo_cx_access.

  METHODS check_audit_display
    RAISING zevo_cx_access.

  METHODS check_system_log_display
    RAISING zevo_cx_access.
ENDINTERFACE.
