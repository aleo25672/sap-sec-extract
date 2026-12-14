@EndUserText.label: 'Role customizing'
@ObjectModel.query.implementedBy: 'ABAP:ZEVO_CL_PRGN_QUERY'
define custom entity ZEVO_C_PRGN
{
  key CustomizingId     : abap.char(20);
      CustomizingValue  : abap.char(10);
}
