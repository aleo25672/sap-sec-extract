@EndUserText.label: 'Table logging flag'
@ObjectModel.query.implementedBy: 'ABAP:ZCL_ZEVO_TABLOG_QUERY'
define custom entity ZC_ZEVO_TABLOG
{
  key TableName        : abap.char(30);
      LogDataChanges   : abap.char(1);
}
