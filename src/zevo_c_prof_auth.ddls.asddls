@EndUserText.label: 'Security access profile authorization'
@ObjectModel.query.implementedBy: 'ABAP:ZEVO_CL_PROF_AUTH_QUERY'
define custom entity ZEVO_C_PROF_AUTH
{
  key ProfileName   : abap.char(12);
  key Version       : abap.char(1);
  key Object        : abap.char(10);
  key AuthName      : abap.char(12);
      Client        : abap.char(3);
}
