@EndUserText.label: 'Forbidden password'
@ObjectModel.query.implementedBy: 'ABAP:ZEVO_CL_USR40_QUERY'
define custom entity ZEVO_C_USR40
{
  key PasswordPattern  : abap.char(40);
      CaseSensitive    : abap.char(1);
}
