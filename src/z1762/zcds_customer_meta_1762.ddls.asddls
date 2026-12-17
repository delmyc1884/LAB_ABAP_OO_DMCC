@EndUserText.label: 'CDS de clientes con Metadata Extensions'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Metadata.allowExtensions: true

define view entity ZCDS_CUSTOMER_META_1762
  with parameters
    pCity : /dmo/city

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
where city = $parameters.pCity
