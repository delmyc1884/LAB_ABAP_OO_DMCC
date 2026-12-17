
@EndUserText.label: 'CDS facturas con aspecto de usuario'
@AccessControl.authorizationCheck: #CHECK

define view entity ZCDS_COM_INV_2_1762
  as select from zdt_com_inv_1762
{
  key invoice_id    as InvoiceId,

      customer_name as CustomerName,

      @Semantics.amount.currencyCode: 'Currency'
      inv_amount    as InvAmount,

      currency      as Currency,
      department    as Department,
      created_by    as CreatedBy,
      create_date   as CreateDate
}
