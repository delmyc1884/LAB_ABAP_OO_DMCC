@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Vista de datos maestros de agencias'
@Metadata.ignorePropagatedAnnotations: true

define view entity ZCDS_AGENCY_1762
  as select from /dmo/agency
{
  key agency_id as Agency_ID,
      name      as Name
}
