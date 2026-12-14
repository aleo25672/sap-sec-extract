@EndUserText.label: 'Program include'
@ObjectModel.query.implementedBy: 'ABAP:ZEVO_CL_PROGINC_QUERY'
define custom entity ZEVO_C_PROGINC
{
  key ProgramName   : abap.char(40);
  key IncludeName   : abap.char(40);
}
