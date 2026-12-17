@EndUserText.label: 'Ayuda de busqueda de ciudades'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Metadata.ignorePropagatedAnnotations: true
@Search.searchable: true
@ObjectModel.dataCategory: #VALUE_HELP

define view entity ZCDS_CITY_VH_1762
  as select from ZCDS_CITY_ASSOC_1762 as c
{
    @Search.defaultSearchElement: true
    @Search.fuzzinessThreshold: 0.8
    @Search.ranking: #HIGH
    @ObjectModel.text.element: ['CityText']
    key c.city,

    @Search.defaultSearchElement: true
    @Search.fuzzinessThreshold: 0.8
    @Search.ranking: #LOW
    c._CityText.CityText as CityText
}
