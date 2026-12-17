@EndUserText.label: 'Consumo mediante Asociacion'
@AccessControl.authorizationCheck: #NOT_REQUIRED

define view entity ZCDS_AIRPORT_AMDP_1762
  with parameters
    pClient : abap.clnt,
    pCity   : /dmo/city

  as select from /dmo/airport as a

  association [0..1] to ZTF_AIRPORTS_1762 as _Airport
    on a.airport_id = _Airport.airport_id

{
    key a.airport_id,
        a.name,
        a.city,
        a.country,

        _Airport(
          pClient: $parameters.pClient,
          pCity:   $parameters.pCity
        ).name as filtered_name
}
