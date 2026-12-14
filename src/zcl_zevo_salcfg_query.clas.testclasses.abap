CLASS ltcl_deny_salcfg DEFINITION FOR TESTING.
  PUBLIC SECTION.
    INTERFACES zif_zevo_access_auth.
ENDCLASS.

CLASS ltcl_deny_salcfg IMPLEMENTATION.
  METHOD zif_zevo_access_auth~check_user_display.
  ENDMETHOD.
  METHOD zif_zevo_access_auth~check_role_display.
  ENDMETHOD.
  METHOD zif_zevo_access_auth~check_profile_display.
  ENDMETHOD.
  METHOD zif_zevo_access_auth~check_audit_display.
    RAISE EXCEPTION TYPE zcx_zevo_access
      EXPORTING
        textid = zcx_zevo_access=>not_authorized.
  ENDMETHOD.
  METHOD zif_zevo_access_auth~check_system_log_display.
  ENDMETHOD.
ENDCLASS.

CLASS ltcl_salcfg_auth DEFINITION FINAL FOR TESTING
  DURATION SHORT
  RISK LEVEL HARMLESS.

  PRIVATE SECTION.
    METHODS denied_audit_does_not_read FOR TESTING.
ENDCLASS.

CLASS ltcl_salcfg_auth IMPLEMENTATION.
  METHOD denied_audit_does_not_read.
    DATA lv_raised TYPE abap_bool.
    TRY.
        NEW zcl_zevo_salcfg_query( io_auth = NEW ltcl_deny_salcfg( ) )->read_rows( ).
      CATCH zcx_zevo_access.
        lv_raised = abap_true.
    ENDTRY.
    cl_abap_unit_assert=>assert_true( lv_raised ).
  ENDMETHOD.
ENDCLASS.
