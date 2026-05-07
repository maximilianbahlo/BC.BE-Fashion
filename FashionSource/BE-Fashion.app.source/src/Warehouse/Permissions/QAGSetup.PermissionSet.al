namespace BeTerna.Fashion.Warehouse;

permissionset 5079492 "QAG - Setup"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Quality Check, Setup', MaxLength = 30;
    Permissions =
        tabledata "BET FN Quality Check Setup" = RIMD,
        tabledata "BET FN Quality Check Criteria" = RIMD,
        tabledata "BET FN Quality Check Rating" = RIMD,
        tabledata "BET FN Quality Check Type" = RIMD,
        tabledata "BET FN Quality Check Type Crit" = RIMD;
}