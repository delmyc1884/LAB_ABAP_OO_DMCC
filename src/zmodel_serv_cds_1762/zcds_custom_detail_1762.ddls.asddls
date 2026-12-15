@EndUserText.label: 'Entidad personalizada de clientes'
@ObjectModel.query.implementedBy: 'ABAP:ZCL_CUSTOM_DETAIL_1762'

define custom entity ZCDS_CUSTOM_DETAIL_1762
{
  key customer_id   : /dmo/customer_id;
      phone_number  : /dmo/phone_number;
      email_address : /dmo/email_address;
}
