@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Entidad hija de reservas de clientes'
@Metadata.ignorePropagatedAnnotations: true

define view entity ZCDS_CUST_BOOK_1762
  as select from /dmo/booking as Booking

  association to parent ZCDS_CUSTOMER_ROOT_1762
    as _Customer
    on $projection.CustomerId = _Customer.CustomerId
{
  key Booking.customer_id as CustomerId,
  key Booking.travel_id   as TravelId,
  key Booking.booking_id  as BookingId,

      _Customer
}
