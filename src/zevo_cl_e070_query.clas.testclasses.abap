CLASS ltcl_deny_request DEFINITION FOR TESTING.
  PUBLIC SECTION.
    INTERFACES zevo_if_auth.
ENDCLASS.

CLASS ltcl_deny_request IMPLEMENTATION.
  METHOD zevo_if_auth~check_profile_display.
  ENDMETHOD.
  METHOD zevo_if_auth~check_policy_display.
  ENDMETHOD.
  METHOD zevo_if_auth~check_client_display.
  ENDMETHOD.
  METHOD zevo_if_auth~check_system_change_display.
  ENDMETHOD.
  METHOD zevo_if_auth~check_system_display.
  ENDMETHOD.
  METHOD zevo_if_auth~check_named_table.
  ENDMETHOD.
  METHOD zevo_if_auth~check_batch_input_display.
  ENDMETHOD.
  METHOD zevo_if_auth~check_transport_admin.
  ENDMETHOD.
  METHOD zevo_if_auth~check_transport_display.
    RAISE EXCEPTION TYPE zevo_cx_settings
      EXPORTING
        textid = zevo_cx_settings=>not_authorized.
  ENDMETHOD.
  METHOD zevo_if_auth~can_count_users.
    rv_yes = abap_false.
  ENDMETHOD.
ENDCLASS.

CLASS ltcl_e070_auth DEFINITION FINAL FOR TESTING
  DURATION SHORT
  RISK LEVEL HARMLESS.

  PRIVATE SECTION.
    METHODS denied_display_does_not_read FOR TESTING.
ENDCLASS.

CLASS ltcl_e070_auth IMPLEMENTATION.
  METHOD denied_display_does_not_read.
    DATA lv_raised TYPE abap_bool.
    TRY.
        NEW zevo_cl_e070_query( io_auth = NEW ltcl_deny_request( ) )->read_rows( ).
      CATCH zevo_cx_settings.
        lv_raised = abap_true.
    ENDTRY.
    cl_abap_unit_assert=>assert_true( lv_raised ).
  ENDMETHOD.
ENDCLASS.
