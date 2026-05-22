namespace BeTerna.Fashion.Warehouse;

permissionset 5079490 "QAG - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Quality Check, View', MaxLength = 30;
    Permissions =
        tabledata "BET FN Quality Check Cmt Ln" = R,
        tabledata "BET FN Quality Check Criteria" = R,
        tabledata "BET FN Quality Check Header" = R,
        tabledata "BET FN Quality Check Line" = R,
        tabledata "BET FN Quality Check Line Crit" = R,
        tabledata "BET FN Quality Check Rating" = R,
        tabledata "BET FN Quality Check Setup" = R,
        tabledata "BET FN Quality Check Type" = R,
        tabledata "BET FN Quality Check Type Crit" = R;
}