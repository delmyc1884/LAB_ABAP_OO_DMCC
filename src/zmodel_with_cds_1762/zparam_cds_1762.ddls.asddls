@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consulta de reservas por fecha de vuelo'
@Metadata.ignorePropagatedAnnotations: true

define view entity ZPARAM_CDS_1762
  with parameters
    p_flight_date : abap.dats

  as select from /dmo/booking
{
  key travel_id   as Travel_ID,
  key booking_id  as Booking_ID,
      customer_id as Customer_ID,
      flight_date as Flight_Date
}
where flight_date = $parameters.p_flight_date
