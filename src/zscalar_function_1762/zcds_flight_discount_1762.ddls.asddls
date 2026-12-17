@EndUserText.label: 'CDS descuento de vuelos'
@AccessControl.authorizationCheck: #NOT_REQUIRED

define view entity ZCDS_FLIGHT_DISCOUNT_1762

  as select from /dmo/flight as f

{
    key f.carrier_id,
    key f.connection_id,
    key f.flight_date,

    @Semantics.amount.currencyCode: 'currency_code'
    f.price,

    f.currency_code,

    @Semantics.amount.currencyCode: 'currency_code'
    ZSF_CALC_DISCOUNT_1762(
        pClientCucky => f.currency_code,
        pDiscount    => f.price
    ) as FlightDiscount
}
