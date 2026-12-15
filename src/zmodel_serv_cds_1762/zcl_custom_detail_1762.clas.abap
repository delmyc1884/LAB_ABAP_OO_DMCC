CLASS zcl_custom_detail_1762 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_rap_query_provider.

  PROTECTED SECTION.
  PRIVATE SECTION.

ENDCLASS.


CLASS zcl_custom_detail_1762 IMPLEMENTATION.

  METHOD if_rap_query_provider~select.

    TYPES: BEGIN OF ty_customer,
             customer_id   TYPE /dmo/customer_id,
             phone_number  TYPE /dmo/phone_number,
             email_address TYPE /dmo/email_address,
           END OF ty_customer.

    DATA lt_customers TYPE STANDARD TABLE OF ty_customer
                      WITH EMPTY KEY.

    DATA(lv_offset) =
      io_request->get_paging( )->get_offset( ).

    DATA(lv_page_size) =
      io_request->get_paging( )->get_page_size( ).

    DATA(lv_max_rows) = COND int8(
      WHEN lv_page_size =
        if_rap_query_paging=>page_size_unlimited
      THEN 0
      ELSE lv_page_size
    ).

    IF io_request->is_total_numb_of_rec_requested( ).

      SELECT COUNT( * )
        FROM /dmo/customer
        INTO @DATA(lv_total).

      io_response->set_total_number_of_records(
        lv_total ).

    ENDIF.

    IF io_request->is_data_requested( ).

      IF lv_page_size <> 0.

        SELECT customer_id,
               phone_number,
               email_address
          FROM /dmo/customer
          ORDER BY customer_id
          INTO TABLE @lt_customers
          OFFSET @lv_offset
          UP TO @lv_max_rows ROWS.

      ENDIF.

      io_response->set_data( lt_customers ).

    ENDIF.

  ENDMETHOD.

ENDCLASS.
