CLASS zcl_zevo_role_auth_query DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_rap_query_provider.

    TYPES:
      BEGIN OF ty_row,
        rolename             TYPE c LENGTH 30,
        counter              TYPE n LENGTH 6,
        client               TYPE c LENGTH 3,
        object               TYPE c LENGTH 10,
        authname        TYPE c LENGTH 12,
        variant              TYPE c LENGTH 4,
        field                TYPE c LENGTH 10,
        low                  TYPE c LENGTH 40,
        high                 TYPE c LENGTH 40,
        modified             TYPE c LENGTH 1,
        deleted              TYPE c LENGTH 1,
        copied               TYPE c LENGTH 1,
        newentry             TYPE c LENGTH 1,
      END OF ty_row,
      tt_row TYPE STANDARD TABLE OF ty_row WITH EMPTY KEY.

    METHODS constructor
      IMPORTING
        io_source TYPE REF TO zif_zevo_access_source OPTIONAL
        io_auth   TYPE REF TO zif_zevo_access_auth OPTIONAL.

    METHODS read_rows
      RETURNING
        VALUE(rt_rows) TYPE tt_row
      RAISING
        zcx_zevo_access.

  PRIVATE SECTION.
    DATA mo_source TYPE REF TO zif_zevo_access_source.
    DATA mo_auth TYPE REF TO zif_zevo_access_auth.
ENDCLASS.


CLASS zcl_zevo_role_auth_query IMPLEMENTATION.
  METHOD constructor.
    mo_source = io_source.
    mo_auth = io_auth.
    IF mo_source IS NOT BOUND.
      mo_source = NEW zcl_zevo_access_db( ).
    ENDIF.
    IF mo_auth IS NOT BOUND.
      mo_auth = NEW zcl_zevo_access_auth( ).
    ENDIF.
  ENDMETHOD.

  METHOD read_rows.
    mo_auth->check_role_display( ).
    DATA(lt_raw) = mo_source->read_role_authorizations( ).
    LOOP AT lt_raw INTO DATA(ls_raw).
      APPEND VALUE ty_row(
        rolename             = ls_raw-rolename
        counter              = ls_raw-counter
        client               = sy-mandt
        object               = ls_raw-object
        authname        = ls_raw-authname
        variant              = ls_raw-variant
        field                = ls_raw-field
        low                  = ls_raw-low
        high                 = ls_raw-high
        modified             = ls_raw-modified
        deleted              = ls_raw-deleted
        copied               = ls_raw-copied
        newentry             = ls_raw-newentry ) TO rt_rows.
    ENDLOOP.
  ENDMETHOD.

  METHOD if_rap_query_provider~select.
    DATA(lt_rows) = read_rows( ).

    TRY.
        zcl_zevo_query_util=>filter_rows( EXPORTING io_request = io_request CHANGING ct_rows = lt_rows ).
      CATCH zcx_zevo_settings INTO DATA(lx_settings).
        RAISE EXCEPTION TYPE zcx_zevo_access
          EXPORTING
            textid      = zcx_zevo_access=>filter_not_supported
            filter_name = lx_settings->filter_name.
    ENDTRY.

    DATA(lt_sort) = zcl_zevo_query_util=>sort_from_request( io_request ).
    zcl_zevo_query_util=>sort_by( EXPORTING it_sort = lt_sort CHANGING ct_data = lt_rows ).

    DATA lv_skip TYPE i.
    DATA lv_top TYPE i.
    DATA lv_from TYPE i.
    DATA lv_to TYPE i.
    zcl_zevo_query_util=>paging_from_request( EXPORTING io_request = io_request IMPORTING ev_skip = lv_skip ev_top = lv_top ).
    zcl_zevo_query_util=>page(
      EXPORTING iv_lines = lines( lt_rows ) iv_skip = lv_skip iv_top = lv_top
      IMPORTING ev_from = lv_from ev_to = lv_to ).

    DATA lt_page TYPE tt_row.
    IF lv_to >= lv_from.
      LOOP AT lt_rows INTO DATA(ls_page) FROM lv_from TO lv_to.
        APPEND ls_page TO lt_page.
      ENDLOOP.
    ENDIF.

    IF io_request->is_data_requested( ) = abap_true.
      io_response->set_data( lt_page ).
    ENDIF.
    IF io_request->is_total_numb_of_rec_requested( ) = abap_true.
      io_response->set_total_number_of_records( lines( lt_rows ) ).
    ENDIF.
  ENDMETHOD.
ENDCLASS.
