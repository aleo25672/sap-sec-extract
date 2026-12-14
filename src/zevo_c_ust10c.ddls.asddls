@EndUserText.label: 'Composite profile'
@ObjectModel.query.implementedBy: 'ABAP:ZEVO_CL_UST10C_QUERY'
define custom entity ZEVO_C_UST10C
{
  key ProfileName : abap.char(12);
  key Version     : abap.char(1);
  key SubProfile  : abap.char(12);
      Client      : abap.char(3);
}
