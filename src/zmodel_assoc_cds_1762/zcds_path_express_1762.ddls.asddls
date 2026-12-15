@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Asoc filtradas de reservas y vuelos'
@Metadata.ignorePropagatedAnnotations: true

define view entity ZCDS_PATH_EXPRESS_1762
  as select from /dmo/booking as Booking

  association [0..*] to /dmo/flight as _Flight
    on  Booking.carrier_id  = _Flight.carrier_id
    and Booking.flight_date = _Flight.flight_date
{
  key Booking.booking_id as Booking_ID,
  key Booking.travel_id  as Travel_ID,

      _Flight[1: connection_id = '0001'].seats_occupied
                         as Seats_Occupied
}
