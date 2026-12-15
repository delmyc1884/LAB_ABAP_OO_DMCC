@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Publicacion de asociacion de agencias'
@Metadata.ignorePropagatedAnnotations: true

define view entity ZCDS_PUBLIC_ASSOC_1762
  as select from /dmo/travel as Travel

  association [1..1] to ZCDS_AGENCY_1762 as _Agency
    on $projection.Agency_ID = _Agency.Agency_ID
{
  key Travel.travel_id as Travel_ID,
      Travel.agency_id as Agency_ID,

      // Asociacion publicada
      _Agency
}
