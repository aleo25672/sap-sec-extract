@EndUserText.label: 'Security access role hierarchy'
@ObjectModel.query.implementedBy: 'ABAP:ZEVO_CL_ROLE_HIER_QUERY'
define custom entity ZEVO_C_ROLE_HIER
{
  key CompositeRole : abap.char(30);
  key SingleRole    : abap.char(30);
      Client        : abap.char(3);
}
