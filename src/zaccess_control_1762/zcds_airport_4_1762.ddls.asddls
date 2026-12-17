@EndUserText.label: 'Airport PFCG Authorization'
@AccessControl.authorizationCheck: #CHECK

define view entity ZCDS_AIRPORT_4_1762
  as select from /dmo/airport
{
  key airport_id as AirportId,
      name       as Name,
      city       as City,
      country    as Country,

      cast( '01' as zde_flight_type_1762 )
                 as FlightType
}
