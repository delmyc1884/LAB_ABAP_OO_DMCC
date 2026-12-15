CLASS zcl_dmcc_primera_clase DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.

  PROTECTED SECTION.
  PRIVATE SECTION.

ENDCLASS.

CLASS zcl_dmcc_primera_clase IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.

    out->write( 'Hola mundo desde SAP S/4HANA 2025' ).
    out->write( 'Delmi y Julia estamos de regreso!' ).
    out->write( 'Nuestro nuevo laboratorio ABAP funciona.' ).

  ENDMETHOD.

ENDCLASS.
