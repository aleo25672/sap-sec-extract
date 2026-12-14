@EndUserText.label: 'Object access registration'
@ObjectModel.query.implementedBy: 'ABAP:ZEVO_CL_OBJKEY_QUERY'
define custom entity ZEVO_C_OBJKEY
{
  key ProgramId  : abap.char(4);
  key ObjectType : abap.char(4);
  key ObjectName : abap.char(120);
}
