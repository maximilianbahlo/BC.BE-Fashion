namespace BeTerna.Fashion.OLAP;

permissionset 5138636 "OLAP - Setup"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN OLAP Tool, Setup', MaxLength = 30;
    ObsoleteState = Pending;
    ObsoleteReason = '#49972 Pending removal - Module not used anymore (will be removed in 30.4)';
    ObsoleteTag = '28.4';
    Permissions =
        tabledata "BET FN OLAP Setup" = RIMD;
}