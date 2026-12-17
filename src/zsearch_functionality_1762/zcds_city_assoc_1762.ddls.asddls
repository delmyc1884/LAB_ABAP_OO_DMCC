@EndUserText.label: 'CDS Asociacion de ciudades'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Search.searchable: true
@ObjectModel.representativeKey: 'city'

define view entity ZCDS_CITY_ASSOC_1762
  as select from /dmo/customer as c

    inner join ZCDS_CITY_TEXT_1762 as t
      on c.city = t.city

    association [1..1] to ZCDS_CITY_TEXT_1762
      as _CityText
      on c.city = _CityText.city
{
    @Search.defaultSearchElement: true
    @Search.fuzzinessThreshold: 0.8
    @Search.ranking: #HIGH
    @ObjectModel.text.association: '_CityText'

    key c.city,

    _CityText
}
group by c.city
