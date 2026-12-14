@EndUserText.label: 'Company code'
@ObjectModel.query.implementedBy: 'ABAP:ZEVO_CL_COMPANY_QUERY'
define custom entity ZEVO_C_COMPANY
{
  key CompanyCode        : abap.char(4);
      CompanyName        : abap.char(25);
      Country            : abap.char(3);
      Currency           : abap.char(5);
      ChartOfAccounts    : abap.char(4);
      FiscalYearVariant  : abap.char(2);
      Productive         : abap.char(1);
      Language           : abap.char(1);
}
