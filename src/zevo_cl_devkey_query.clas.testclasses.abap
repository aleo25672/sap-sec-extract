CLASS ltcl_deny_devkey DEFINITION FOR TESTING.
  PUBLIC SECTION.
    INTERFACES zevo_if_access_auth.
ENDCLASS.

CLASS ltcl_deny_devkey IMPLEMENTATION.
  METHOD zevo_if_access_auth~check_user_display.
    RAISE EXCEPTION TYPE zevo_cx_access
      EXPORTING
        textid = zevo_cx_access=>not_authorized.
  ENDMETHOD.
  METHOD zevo_if_access_auth~check_role_display.
  ENDMETHOD.
  METHOD zevo_if_access_auth~check_profile_display.
  ENDMETHOD.
  METHOD zevo_if_access_auth~check_audit_display.
  ENDMETHOD.
  METHOD zevo_if_access_auth~check_system_log_display.
  ENDMETHOD.
ENDCLASS.

CLASS ltcl_devkey_auth DEFINITION FINAL FOR TESTING
  DURATION SHORT
  RISK LEVEL HARMLESS.

  PRIVATE SECTION.
    METHODS denied_user_does_not_read FOR TESTING.
ENDCLASS.

CLASS ltcl_devkey_auth IMPLEMENTATION.
  METHOD denied_user_does_not_read.
    DATA lv_raised TYPE abap_bool.
    TRY.
        NEW zevo_cl_devkey_query( io_auth = NEW ltcl_deny_devkey( ) )->read_rows( ).
      CATCH zevo_cx_access.
        lv_raised = abap_true.
    ENDTRY.
    cl_abap_unit_assert=>assert_true( lv_raised ).
  ENDMETHOD.
ENDCLASS.
