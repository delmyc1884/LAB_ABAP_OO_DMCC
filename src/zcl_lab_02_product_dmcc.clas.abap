CLASS zcl_lab_02_product_dmcc DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    METHODS set_product
      IMPORTING iv_product TYPE matnr.

    METHODS set_creationdate
      IMPORTING iv_creation_date TYPE d.

  PROTECTED SECTION.

  PRIVATE SECTION.
    DATA product TYPE matnr.
    DATA creation_date TYPE d.

ENDCLASS.

CLASS zcl_lab_02_product_dmcc IMPLEMENTATION.

  METHOD set_product.
    product = iv_product.
  ENDMETHOD.

  METHOD set_creationdate.
    creation_date = iv_creation_date.
  ENDMETHOD.

ENDCLASS.
