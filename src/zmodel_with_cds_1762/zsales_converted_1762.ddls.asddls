@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Conversion de precios de vuelos a USD'
@Metadata.ignorePropagatedAnnotations: true

define view entity ZSALES_CONVERTED_1762
  as select from /dmo/booking
{
  key travel_id     as Travel_ID,
  key booking_id    as Booking_ID,
      currency_code as Currency_Code,

      @Semantics.amount.currencyCode: 'Currency_Code'
      flight_price  as Flight_Price,

      cast( 'USD' as abap.cuky( 5 ) ) as Currency_USD,

      @Semantics.amount.currencyCode: 'Currency_USD'
      currency_conversion(
        amount             => flight_price,
        source_currency    => currency_code,
        target_currency    => cast( 'USD' as abap.cuky( 5 ) ),
        exchange_rate_date => cast( $session.system_date as abap.dats ),
        exchange_rate_type => 'M',
        round              => 'X',
        error_handling     => 'SET_TO_NULL'
      ) as Flight_Price_USD
}
