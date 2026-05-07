namespace BeTerna.Fashion.Purchase;

permissionset 5079273 "FN Purchase - Edit"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN Purchase, Edit', MaxLength = 30;
    IncludedPermissionSets =
        "FN Purchase - View",
        "Gen-Purch - Edit",
        "MDA-Purch - Edit",
        "CurrPlan - Edit",
        "ORP - Edit",
        "POC - Edit",
        "POP - Edit",
        "POS - Edit";
}