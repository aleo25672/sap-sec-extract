@EndUserText.label: 'Transport domain'
@ObjectModel.query.implementedBy: 'ABAP:ZCL_ZEVO_TMSDOM_QUERY'
define custom entity ZC_ZEVO_TMSDOM
{
  key DomainName       : abap.char(10);
      ControllerSystem : abap.char(10);
      Description      : abap.char(120);
}
