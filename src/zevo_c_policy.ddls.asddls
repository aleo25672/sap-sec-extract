@EndUserText.label: 'Security policy'
@ObjectModel.query.implementedBy: 'ABAP:ZEVO_CL_POLICY_QUERY'
define custom entity ZEVO_C_POLICY
{
  key PolicyName        : abap.char(40);
      Client            : abap.char(3);
      Description       : abap.char(60);
      CreatedBy         : abap.char(12);
      CreatedOn         : abap.dec(15,0);
      ChangedBy         : abap.char(12);
      ChangedOn         : abap.dec(15,0);
      AssignedUserCount : abap.int4;
      UsersCounted      : abap.char(1);
}
