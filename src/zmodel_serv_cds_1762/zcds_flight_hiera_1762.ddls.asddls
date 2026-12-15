@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Modelo jerarquico de viajes y agencias'
@Metadata.ignorePropagatedAnnotations: true

define view entity ZCDS_FLIGHT_HIERA_1762
  as select from /dmo/travel

  association [1..1] to ZCDS_FLIGHT_HIERA_1762 as _Agency
    on $projection.CustomerId = _Agency.AgencyId
{
  key agency_id   as AgencyId,
      customer_id as CustomerId,

      _Agency
}
