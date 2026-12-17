@EndUserText.label: 'CDS de clientes con Entity Buffer'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@AbapCatalog.entityBuffer.definitionAllowed: true

define view entity ZCDS_CUSTOMER_BUFFER_1762
  as select from /dmo/customer
{
  key customer_id   as CustomerID,
      first_name    as FirstName,
      last_name     as LastName,
      city          as City,
      country_code  as CountryCode,
      street        as Street,
      postal_code   as PostalCode,
      phone_number  as PhoneNumber,
      email_address as EmailAddress
}
