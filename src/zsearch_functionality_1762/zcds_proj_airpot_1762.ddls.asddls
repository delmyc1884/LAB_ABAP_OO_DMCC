@EndUserText.label: 'Proyeccion de aeropuertos'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Search.searchable: true

define root view entity ZCDS_PROJ_AIRPOT_1762
  provider contract transactional_query
  as projection on ZCDS_ROOT_AIRPOT_1762
{
    @Search.defaultSearchElement: true
    key airport_id,

    @Search.defaultSearchElement: true
    name,

    @Consumption.valueHelpDefinition: [{
        entity: {
            name: 'ZCDS_CITY_VH_1762',
            element: 'city'
        }
    }]
    @Search.defaultSearchElement: true
    @Search.fuzzinessThreshold: 0.8
    city,

    country,

    _City
}
