@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Relacion de reservas y vuelos'
@Metadata.ignorePropagatedAnnotations: true

define view entity ZCDS_JOIN_1762
  as select from /dmo/booking as Booking

  inner join /dmo/flight as Flight
    on  Booking.carrier_id    = Flight.carrier_id
    and Booking.connection_id = Flight.connection_id
    and Booking.flight_date   = Flight.flight_date
{
  key Booking.booking_id  as Booking_ID,
      Flight.flight_date  as Flight_Date,

      @Semantics.amount.currencyCode: 'Currency_Code'
      Flight.price        as Price,

      Flight.currency_code as Currency_Code
}
