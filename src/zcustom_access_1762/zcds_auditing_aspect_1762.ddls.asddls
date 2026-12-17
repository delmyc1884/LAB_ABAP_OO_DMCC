
@EndUserText.label: 'CDS de facturas para auditoria'
@AccessControl.authorizationCheck: #CHECK

@AccessControl.auditing.type: #CUSTOM
@AccessControl.auditing.specification: 'Ejercicio de auditoria personalizada'

define view entity ZCDS_AUDITING_ASPECT_1762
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
