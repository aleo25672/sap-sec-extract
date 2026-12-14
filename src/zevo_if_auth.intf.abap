INTERFACE zevo_if_auth
  PUBLIC.

  METHODS check_profile_display
    RAISING zevo_cx_settings.

  METHODS check_policy_display
    RAISING zevo_cx_settings.

  METHODS check_client_display
    RAISING zevo_cx_settings.

  METHODS check_system_change_display
    RAISING zevo_cx_settings.

  METHODS check_system_display
    RAISING zevo_cx_settings.

  METHODS check_named_table
    IMPORTING
      iv_table TYPE csequence
    RAISING
      zevo_cx_settings.

  METHODS check_batch_input_display
    RAISING zevo_cx_settings.

  METHODS check_transport_admin
    RAISING zevo_cx_settings.

  METHODS check_transport_display
    RAISING zevo_cx_settings.

  METHODS can_count_users
    RETURNING VALUE(rv_yes) TYPE abap_bool.
ENDINTERFACE.
