@EndUserText.label: 'Transport domain'
@ObjectModel.query.implementedBy: 'ABAP:ZEVO_CL_TMSDOM_QUERY'
define custom entity ZEVO_C_TMSDOM
{
  key DomainName       : abap.char(10);
      ControllerSystem : abap.char(10);
      Description      : abap.char(120);
}
