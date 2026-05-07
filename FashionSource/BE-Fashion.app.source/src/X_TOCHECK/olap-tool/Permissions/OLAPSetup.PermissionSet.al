namespace BeTerna.Fashion.OLAP;

permissionset 5138636 "OLAP - Setup"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN OLAP Tool, Setup', MaxLength = 30;
    Permissions =
        tabledata "BET FN OLAP Setup" = RIMD;
}