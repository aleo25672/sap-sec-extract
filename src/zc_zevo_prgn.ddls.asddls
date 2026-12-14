@EndUserText.label: 'Role customizing'
@ObjectModel.query.implementedBy: 'ABAP:ZCL_ZEVO_PRGN_QUERY'
define custom entity ZC_ZEVO_PRGN
{
  key CustomizingId     : abap.char(20);
      CustomizingValue  : abap.char(10);
}
