@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Modelado de datos de clientes'
@Metadata.ignorePropagatedAnnotations: true

define view entity ZDATA_MODELING_1762
  as select from /dmo/customer
{
  key customer_id          as Customer_ID,
      first_name           as First_Name,
      last_name            as Last_Name,
      $session.system_date as System_Date,
      $session.client      as Session_Client,
      cast( customer_id as abap.int8 ) 
                           as Customer_ID_1762,

      case country_code
        when 'US' then 'United States'
        when 'DE' then 'Germany'
        else 'Other Country'
      end                  as Country
}
