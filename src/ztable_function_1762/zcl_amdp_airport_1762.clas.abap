CLASS zcl_amdp_airport_1762 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.

    INTERFACES if_amdp_marker_hdb.
    INTERFACES if_oo_adt_classrun.

    TYPES:
      BEGIN OF ty_airport,
        airport_id    TYPE /dmo/airport_id,
        name          TYPE /dmo/airport_name,
        city          TYPE /dmo/city,
        country       TYPE land1,
        filtered_name TYPE /dmo/airport_name,
      END OF ty_airport,

      tt_airports TYPE STANDARD TABLE OF ty_airport
                  WITH EMPTY KEY.

    CLASS-METHODS get_airports
      FOR TABLE FUNCTION ztf_airports_1762.

    CLASS-METHODS get_airports_top10
      AMDP OPTIONS CDS SESSION CLIENT CURRENT
      IMPORTING
        VALUE(iv_client) TYPE mandt
        VALUE(iv_city)   TYPE /dmo/city
      EXPORTING
        VALUE(et_airports) TYPE tt_airports.

ENDCLASS.


CLASS zcl_amdp_airport_1762 IMPLEMENTATION.

  METHOD get_airports
    BY DATABASE FUNCTION
    FOR HDB
    LANGUAGE SQLSCRIPT
    OPTIONS READ-ONLY
    USING /dmo/airport.

    RETURN
      SELECT
        a.client,
        a.airport_id,
        a.name,
        a.city,
        a.country
      FROM "/DMO/AIRPORT" AS a
      WHERE a.client = :pClient
        AND a.city   = :pCity
      ORDER BY a.city DESC;

  ENDMETHOD.


  METHOD get_airports_top10
    BY DATABASE PROCEDURE
    FOR HDB
    LANGUAGE SQLSCRIPT
    OPTIONS READ-ONLY
    USING zcds_airport_amdp_1762.

    et_airports =
      SELECT
        airport_id,
        name,
        city,
        country,
        filtered_name
      FROM ZCDS_AIRPORT_AMDP_1762(
        PCLIENT => :iv_client,
        PCITY   => :iv_city
      )
      ORDER BY airport_id
      LIMIT 10;

  ENDMETHOD.


  METHOD if_oo_adt_classrun~main.

    DATA lt_airports TYPE tt_airports.

    get_airports_top10(
      EXPORTING
        iv_client   = sy-mandt
        iv_city     = 'Paris'
      IMPORTING
        et_airports = lt_airports
    ).

    out->write( 'Laboratorio Table Functions - Delmi Cruz' ).
    out->write( |Mandante: { sy-mandt }| ).
    out->write( |Total registros: { lines( lt_airports ) }| ).
    out->write( lt_airports ).

  ENDMETHOD.

ENDCLASS.
