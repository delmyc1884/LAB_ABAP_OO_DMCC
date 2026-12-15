CLASS zcl_patch_express_1762 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.

  PROTECTED SECTION.
  PRIVATE SECTION.

ENDCLASS.


CLASS zcl_patch_express_1762 IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.

    SELECT FROM ZCDS_PUBLIC_ASSOC_1762
      FIELDS Agency_ID AS AgencyId,
             Travel_ID AS TravelId,
             \_Agency-Name AS Name
      WHERE Agency_ID = '070032'
      ORDER BY Travel_ID
      INTO TABLE @DATA(lt_result)
      UP TO 10 ROWS.

    out->write( 'Laboratorio 06 - Query con Path Expression' ).
    out->write( 'Agencia consultada: 070032' ).
    out->write( |Registros recuperados: { lines( lt_result ) }| ).
    out->write( lt_result ).

  ENDMETHOD.

ENDCLASS.
