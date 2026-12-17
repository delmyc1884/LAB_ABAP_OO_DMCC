CLASS zaccess_control_1762 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
ENDCLASS.


CLASS zaccess_control_1762 IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.

    SELECT COUNT( * )
      FROM zcds_airport_1_1762
      INTO @DATA(lv_count1).

    SELECT COUNT( * )
      FROM zcds_airport_2_1762
      INTO @DATA(lv_count2).

    SELECT COUNT( * )
      FROM zcds_airport_3_1762
      INTO @DATA(lv_count3).

    SELECT COUNT( * )
      FROM zcds_airport_4_1762
      INTO @DATA(lv_count4).

    out->write( 'LAB 09 - CDS Access Control' ).

    out->write(
      |Vista 1 - Literal y multiple: { lv_count1 }| ).

    out->write(
      |Vista 2 - Otorgamiento multiple: { lv_count2 }| ).

    out->write(
      |Vista 3 - Herencia: { lv_count3 }| ).

    out->write(
      |Vista 4 - Aspecto PFCG: { lv_count4 }| ).

  ENDMETHOD.

ENDCLASS.
