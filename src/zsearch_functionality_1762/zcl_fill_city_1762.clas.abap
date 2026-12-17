CLASS zcl_fill_city_1762 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.

ENDCLASS.


CLASS zcl_fill_city_1762 IMPLEMENTATION.

  METHOD if_oo_adt_classrun~main.

    DATA lt_cities TYPE STANDARD TABLE OF zcity_texts_1762
                   WITH EMPTY KEY.

    SELECT airport_id,
           city
      FROM /dmo/airport
      INTO TABLE @DATA(lt_airports).

    lt_cities = VALUE #(
      FOR ls_airport IN lt_airports
      (
        client     = sy-mandt
        airport_id = ls_airport-airport_id
        city       = ls_airport-city
      )
    ).

    MODIFY zcity_texts_1762 FROM TABLE @lt_cities.

    COMMIT WORK.

    SELECT COUNT( * )
      FROM zcity_texts_1762
      INTO @DATA(lv_total).

    out->write( 'Carga de ciudades - Delmi Cruz' ).
    out->write( |Mandante: { sy-mandt }| ).
    out->write( |Total registros en tabla: { lv_total }| ).
    out->write( lt_cities ).

  ENDMETHOD.

ENDCLASS.
