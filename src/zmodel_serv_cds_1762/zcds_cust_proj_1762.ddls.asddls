@EndUserText.label: 'Proyeccion transaccional de clientes'
@AccessControl.authorizationCheck: #NOT_REQUIRED

define root view entity ZCDS_CUST_PROJ_1762
  provider contract transactional_interface
  as projection on ZCDS_CUSTOMER_ROOT_1762
{
  key CustomerId,
      FirstName,
      LastName,
      City,

      _Booking : redirected to composition child
                 ZCDS_CHILD_PROJ_1762,

      _Airport
}
