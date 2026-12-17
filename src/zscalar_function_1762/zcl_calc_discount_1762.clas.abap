CLASS zcl_calc_discount_1762 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.

    INTERFACES if_amdp_marker_hdb.

    CLASS-METHODS get_discount
      FOR SCALAR FUNCTION zsf_calc_discount_1762.

    CLASS-METHODS get_real_price
      FOR SCALAR FUNCTION zsf_diN_calc_discount_1762.

ENDCLASS.


CLASS zcl_calc_discount_1762 IMPLEMENTATION.

  METHOD get_discount
    BY DATABASE FUNCTION
    FOR HDB
    LANGUAGE SQLSCRIPT
    OPTIONS READ-ONLY.

    IF :pClientCucky = 'EUR' THEN
      result = :pDiscount * 0.10;
    ELSE
      result = :pDiscount * 0.05;
    END IF;

  ENDMETHOD.


  METHOD get_real_price
    BY DATABASE FUNCTION
    FOR HDB
    LANGUAGE SQLSCRIPT
    OPTIONS READ-ONLY.

    result = :p1 - :p2;

  ENDMETHOD.

ENDCLASS.
