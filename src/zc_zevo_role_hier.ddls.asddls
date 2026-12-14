@EndUserText.label: 'Security access role hierarchy'
@ObjectModel.query.implementedBy: 'ABAP:ZCL_ZEVO_ROLE_HIER_QUERY'
define custom entity ZC_ZEVO_ROLE_HIER
{
  key CompositeRole : abap.char(30);
  key SingleRole    : abap.char(30);
      Client        : abap.char(3);
}
