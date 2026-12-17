@EndUserText.label: 'VDM Basic Flight Dimension'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Analytics.dataCategory: #DIMENSION
@VDM.viewType: #BASIC
@ObjectModel.representativeKey: 'FlightDate'
@Search.searchable: true

define view entity ZCDS_VDM_FLIGHT_1762
  as select from /dmo/flight

  association [0..*] to /dmo/carrier as _Carrier
    on $projection.CarrierId = _Carrier.carrier_id

{
      @Search.defaultSearchElement: true
      @Search.ranking: #MEDIUM
      @Search.fuzzinessThreshold: 0.9
  key carrier_id     as CarrierId,

  key connection_id  as ConnectionId,
  key flight_date    as FlightDate,

      @Semantics.amount.currencyCode: 'CurrencyCode'
      price          as Price,

      currency_code  as CurrencyCode,
      plane_type_id  as PlaneTypeId,
      seats_max      as SeatsMax,
      seats_occupied as SeatsOccupied,

      _Carrier
}
