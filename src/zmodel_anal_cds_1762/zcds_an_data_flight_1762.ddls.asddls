@EndUserText.label: 'Analytical Flight Booking Cube'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Analytics.dataCategory: #CUBE

define view entity ZCDS_AN_DATA_FLIGHT_1762
  as select from /dmo/booking

  association [0..*] to ZCDS_VDM_FLIGHT_1762 as _Flight
    on  $projection.CarrierId    = _Flight.CarrierId
    and $projection.ConnectionId = _Flight.ConnectionId
    and $projection.FlightDate   = _Flight.FlightDate

{
  key travel_id     as TravelId,
  key booking_id    as BookingId,

      booking_date  as BookingDate,
      customer_id   as CustomerId,
      carrier_id    as CarrierId,
      connection_id as ConnectionId,
      flight_date   as FlightDate,

      @Semantics.amount.currencyCode: 'CurrencyCode'
      @Aggregation.default: #SUM
      flight_price  as FlightPrice,

      currency_code as CurrencyCode,

      _Flight
}
