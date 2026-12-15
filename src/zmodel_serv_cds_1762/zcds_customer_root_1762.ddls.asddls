@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Entidad raiz de clientes'
@Metadata.ignorePropagatedAnnotations: true

define root view entity ZCDS_CUSTOMER_ROOT_1762
  as select from /dmo/customer as Customer

  composition [1..1] of ZCDS_CUST_BOOK_1762
    as _Booking

  association [1..*] to /dmo/airport as _Airport
    on $projection.City = _Airport.city
{
  key Customer.customer_id as CustomerId,
      Customer.first_name  as FirstName,
      Customer.last_name   as LastName,
      Customer.city        as City,

      _Booking,
      _Airport
}
