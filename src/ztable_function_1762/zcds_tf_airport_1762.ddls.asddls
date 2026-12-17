@EndUserText.label: 'Consumo Table Function Aeropuertos'
@AccessControl.authorizationCheck: #NOT_REQUIRED

define view entity ZCDS_TF_AIRPORT_1762
  with parameters
    pClient : abap.clnt,
    pCity   : /dmo/city

  as select from /dmo/customer as c

    inner join ZTF_AIRPORTS_1762(
      pClient: $parameters.pClient,
      pCity:   $parameters.pCity
    ) as a
      on c.city = a.city
{
    a.airport_id,
    a.name,
    a.city,
    c.first_name,
    a.country
}
