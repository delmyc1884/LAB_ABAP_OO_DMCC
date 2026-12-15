CLASS zcl_fsa_data_1762 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.

  PROTECTED SECTION.
  PRIVATE SECTION.

ENDCLASS.


CLASS zcl_fsa_data_1762 IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.

    DATA lt_data TYPE TABLE OF zfsa_root_a_1762.

    lt_data = VALUE #(
      ( client = sy-mandt
        id = 1
        string_property = 'Corriente electrica'
        uom = 'A'
        field_with_quantity = '10.000' )

      ( client = sy-mandt
        id = 2
        string_property = 'Potencia electrica'
        uom = 'W'
        field_with_quantity = '100.000' )

      ( client = sy-mandt
        id = 3
        string_property = 'Potencia en kilovatios'
        uom = 'KW'
        field_with_quantity = '2.000' )

      ( client = sy-mandt
        id = 4
        string_property = 'Corriente electrica'
        uom = 'A'
        field_with_quantity = '25.000' )

      ( client = sy-mandt
        id = 5
        string_property = 'Potencia electrica'
        uom = 'W'
        field_with_quantity = '250.000' )
    ).

    MODIFY zfsa_root_a_1762 FROM TABLE @lt_data.

    DATA(lv_records) = sy-dbcnt.

    COMMIT WORK.

    out->write( 'Carga de datos finalizada.' ).
    out->write( |Registros procesados: { lv_records }| ).
    out->write( lt_data ).

  ENDMETHOD.

ENDCLASS.
