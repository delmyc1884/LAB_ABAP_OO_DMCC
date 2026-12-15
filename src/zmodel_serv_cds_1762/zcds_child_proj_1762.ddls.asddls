@EndUserText.label: 'Proyeccion de reservas de clientes'
@AccessControl.authorizationCheck: #NOT_REQUIRED

define view entity ZCDS_CHILD_PROJ_1762
  as projection on ZCDS_CUST_BOOK_1762
{
  key CustomerId,
  key TravelId,
  key BookingId,

      _Customer : redirected to parent
                  ZCDS_CUST_PROJ_1762
}
