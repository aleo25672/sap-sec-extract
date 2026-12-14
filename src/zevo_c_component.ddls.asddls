@EndUserText.label: 'Software component'
@ObjectModel.query.implementedBy: 'ABAP:ZEVO_CL_COMPONENT_QUERY'
define custom entity ZEVO_C_COMPONENT
{
  key Component            : abap.char(30);
      ComponentRelease     : abap.char(10);
      SupportPackageLevel  : abap.char(10);
      ComponentType        : abap.char(1);
      ComponentTypeText    : abap.char(60);
}
