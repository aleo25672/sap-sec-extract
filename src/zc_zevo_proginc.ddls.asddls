@EndUserText.label: 'Program include'
@ObjectModel.query.implementedBy: 'ABAP:ZCL_ZEVO_PROGINC_QUERY'
define custom entity ZC_ZEVO_PROGINC
{
  key ProgramName   : abap.char(40);
  key IncludeName   : abap.char(40);
}
