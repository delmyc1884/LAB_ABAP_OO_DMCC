@EndUserText.label: 'Analytical Booking Query'
@AccessControl.authorizationCheck: #NOT_ALLOWED

define transient view entity ZCDS_TRA_VIEW_ENT_BOOK_1762
  provider contract analytical_query
  as projection on ZCDS_AN_DATA_FLIGHT_1762

{
      @AnalyticsDetails.query.axis: #FREE
      TravelId,

      @AnalyticsDetails.query.axis: #ROWS
      BookingId,

      BookingDate,

      @AnalyticsDetails.query.axis: #COLUMNS
      CustomerId,

      CarrierId,
      ConnectionId,
      FlightDate,

      @ObjectModel.text.element: [ 'currcode' ]
      FlightPrice,

      CurrencyCode,

      virtual currcode : abap.cuky
}
