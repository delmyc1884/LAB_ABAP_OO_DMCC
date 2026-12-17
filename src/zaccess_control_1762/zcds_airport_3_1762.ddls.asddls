@EndUserText.label: 'Airport Inherited Access'
@AccessControl.authorizationCheck: #CHECK

define view entity ZCDS_AIRPORT_3_1762
  as select from /dmo/airport
{
  key airport_id as AirportId,
      name       as Name,
      city       as City,
      country    as Country
}
