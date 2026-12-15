@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Relacion explicita de cl y res'
@Metadata.ignorePropagatedAnnotations: true

define view entity ZCDS_EXPLICIT_JOIN_1762
  as select from /dmo/customer as Customer

  association [0..*] to /dmo/booking as _Booking
    on Customer.customer_id = _Booking.customer_id
{
  key Customer.customer_id as Customer_ID,
      Customer.first_name  as First_Name,
      Customer.last_name   as Last_Name,

      _Booking[inner].booking_date as Booking_Date
}
