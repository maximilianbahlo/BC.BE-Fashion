namespace BeTerna.Fashion.Warehouse;

permissionset 5079492 "QAG - Setup"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Quality Check, Setup';
    Permissions =
        tabledata "BET FN Quality Check Setup" = RIMD,
        tabledata "BET FN Quality Check Criteria" = RIMD,
        tabledata "BET FN Quality Check Rating" = RIMD,
        tabledata "BET FN Quality Check Type" = RIMD,
        tabledata "BET FN Quality Check Type Crit" = RIMD;
}