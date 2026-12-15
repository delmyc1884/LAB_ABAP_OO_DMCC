@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Precios de vuelos por cliente'
@Metadata.ignorePropagatedAnnotations: true

define view entity ZDATA_AGGREGATION_1762
  as select from /dmo/booking
{
  key customer_id   as Customer_ID,
  key currency_code as Currency_Code,

      @Semantics.amount.currencyCode: 'Currency_Code'
      sum( flight_price ) as Flight_Price
}
group by
  customer_id,
  currency_code
