@EndUserText.label: 'Vista raiz de aeropuertos'
@AccessControl.authorizationCheck: #NOT_REQUIRED

define root view entity ZCDS_ROOT_AIRPOT_1762
  as select from /dmo/airport as a

    association [0..1] to ZCDS_CITY_ASSOC_1762
      as _City
      on a.city = _City.city
{
    key a.airport_id,
        a.name,

        @ObjectModel.foreignKey.association: '_City'
        a.city,

        a.country,

        _City
}
