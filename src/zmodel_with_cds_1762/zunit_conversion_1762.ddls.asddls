@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Conversion de unidades de medida'
@Metadata.ignorePropagatedAnnotations: true

define view entity ZUNIT_CONVERSION_1762
  as select from zfsa_root_a_1762
{
  key id              as ID,
      string_property as String_Property,
      uom             as UOM,

      @Semantics.quantity.unitOfMeasure: 'UOM'
      field_with_quantity as Field_With_Quantity,

      cast( 'W' as abap.unit(3) ) as Target_UOM,

      @Semantics.quantity.unitOfMeasure: 'Target_UOM'
      unit_conversion(
        quantity       => field_with_quantity,
        source_unit    => uom,
        target_unit    => cast( 'W' as abap.unit(3) ),
        error_handling => 'SET_TO_NULL'
      ) as Quantity_Converted
}
