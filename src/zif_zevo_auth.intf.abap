INTERFACE zif_zevo_auth
  PUBLIC.

  METHODS check_profile_display
    RAISING zcx_zevo_settings.

  METHODS check_policy_display
    RAISING zcx_zevo_settings.

  METHODS check_client_display
    RAISING zcx_zevo_settings.

  METHODS check_system_change_display
    RAISING zcx_zevo_settings.

  METHODS check_system_display
    RAISING zcx_zevo_settings.

  METHODS check_named_table
    IMPORTING
      iv_table TYPE csequence
    RAISING
      zcx_zevo_settings.

  METHODS check_batch_input_display
    RAISING zcx_zevo_settings.

  METHODS check_transport_admin
    RAISING zcx_zevo_settings.

  METHODS check_transport_display
    RAISING zcx_zevo_settings.

  METHODS can_count_users
    RETURNING VALUE(rv_yes) TYPE abap_bool.
ENDINTERFACE.
