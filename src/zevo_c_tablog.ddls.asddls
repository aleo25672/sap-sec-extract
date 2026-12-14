@EndUserText.label: 'Table logging flag'
@ObjectModel.query.implementedBy: 'ABAP:ZEVO_CL_TABLOG_QUERY'
define custom entity ZEVO_C_TABLOG
{
  key TableName        : abap.char(30);
      LogDataChanges   : abap.char(1);
}
