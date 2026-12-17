@EndUserText.label: 'CDS Textos de ciudades'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Search.searchable: true
@ObjectModel.dataCategory: #TEXT

define view entity ZCDS_CITY_TEXT_1762
  as select from zcity_texts_1762 as t

    association [0..1] to ZCDS_CITY_ASSOC_1762
      as _CityAssoc
      on t.city = _CityAssoc.city
{
    key t.city,

    @Semantics.text: true
    @Search.defaultSearchElement: true
    t.city as CityText,

    _CityAssoc
}
group by t.city
