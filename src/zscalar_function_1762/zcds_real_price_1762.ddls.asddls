@EndUserText.label: 'CDS precio real de vuelos'
@AccessControl.authorizationCheck: #NOT_REQUIRED

define view entity ZCDS_REAL_PRICE_1762

  as select from ZCDS_FLIGHT_DISCOUNT_1762 as f

{
    key f.carrier_id,
    key f.connection_id,
    key f.flight_date,

    @Semantics.amount.currencyCode: 'currency_code'
    f.price,

    f.currency_code,

    @Semantics.amount.currencyCode: 'currency_code'
    f.FlightDiscount,

    ZSF_DIN_CALC_DISCOUNT_1762(
        p1 => cast( f.price as abap.dec(16,2) ),
        p2 => cast( f.FlightDiscount as abap.dec(16,2) )
    ) as RealPrice
}
