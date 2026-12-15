@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Asociacion de vuelos y transportistas'
@Metadata.ignorePropagatedAnnotations: true

define view entity ZCDS_PARAM_ASSOC_1762
  with parameters
    p_carrier_id : /dmo/carrier_id

  as select from /dmo/flight as Flight

  association [0..1] to /dmo/carrier as _Carrier
    on Flight.carrier_id = _Carrier.carrier_id
{
  key Flight.carrier_id    as Carrier_ID,
  key Flight.connection_id as Connection_ID,
  key Flight.flight_date   as Flight_Date,
      _Carrier.name        as Name
}
where Flight.carrier_id = $parameters.p_carrier_id
