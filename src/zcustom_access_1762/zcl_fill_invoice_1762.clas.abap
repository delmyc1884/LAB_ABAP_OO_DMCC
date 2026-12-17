
CLASS zcl_fill_invoice_1762 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.

ENDCLASS.


CLASS zcl_fill_invoice_1762 IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.

    DATA lt_invoices TYPE TABLE OF zdt_com_inv_1762.

    DATA(lv_user) =
      cl_abap_context_info=>get_user_technical_name( ).

    DATA(lv_date) =
      cl_abap_context_info=>get_system_date( ).

    lt_invoices = VALUE #(

      " Facturas del usuario actual

      ( invoice_id    = '0000000001'
        customer_name = 'Cliente Honduras'
        inv_amount    = '50.00'
        currency      = 'USD'
        department    = '01'
        created_by    = lv_user
        create_date   = lv_date )

      ( invoice_id    = '0000000002'
        customer_name = 'Cliente Guatemala'
        inv_amount    = '150.00'
        currency      = 'USD'
        department    = '01'
        created_by    = lv_user
        create_date   = lv_date )

      ( invoice_id    = '0000000003'
        customer_name = 'Cliente El Salvador'
        inv_amount    = '250.00'
        currency      = 'USD'
        department    = '02'
        created_by    = lv_user
        create_date   = lv_date )

      ( invoice_id    = '0000000004'
        customer_name = 'Cliente Costa Rica'
        inv_amount    = '500.00'
        currency      = 'USD'
        department    = '02'
        created_by    = lv_user
        create_date   = lv_date )

      ( invoice_id    = '0000000005'
        customer_name = 'Cliente Panama'
        inv_amount    = '100.00'
        currency      = 'USD'
        department    = '03'
        created_by    = lv_user
        create_date   = lv_date )

      " Facturas de otro usuario

      ( invoice_id    = '0000000006'
        customer_name = 'Cliente Mexico'
        inv_amount    = '75.00'
        currency      = 'USD'
        department    = '01'
        created_by    = 'USER_TEST'
        create_date   = lv_date )

      ( invoice_id    = '0000000007'
        customer_name = 'Cliente Colombia'
        inv_amount    = '180.00'
        currency      = 'USD'
        department    = '01'
        created_by    = 'USER_TEST'
        create_date   = lv_date )

      ( invoice_id    = '0000000008'
        customer_name = 'Cliente Peru'
        inv_amount    = '320.00'
        currency      = 'USD'
        department    = '02'
        created_by    = 'USER_TEST'
        create_date   = lv_date )

      ( invoice_id    = '0000000009'
        customer_name = 'Cliente Chile'
        inv_amount    = '90.00'
        currency      = 'USD'
        department    = '02'
        created_by    = 'USER_TEST'
        create_date   = lv_date )

      ( invoice_id    = '0000000010'
        customer_name = 'Cliente Argentina'
        inv_amount    = '600.00'
        currency      = 'USD'
        department    = '03'
        created_by    = 'USER_TEST'
        create_date   = lv_date )

    ).

    MODIFY zdt_com_inv_1762 FROM TABLE @lt_invoices.

    DATA(lv_rows) = sy-dbcnt.

    COMMIT WORK.

    out->write( |Usuario actual: { lv_user }| ).
    out->write( |Fecha: { lv_date }| ).
    out->write( |Registros procesados: { lv_rows }| ).
    out->write( lt_invoices ).

  ENDMETHOD.

ENDCLASS.

