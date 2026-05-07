namespace BeTerna.Fashion.Purchase;

permissionset 5079272 "FN Purchase - View"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN Purchase, View', MaxLength = 30;
    IncludedPermissionSets =
        "Gen-Purch - View",
        "MDA-Purch - View",
        "CurrPlan - View",
        "ORP - View",
        "POC - View",
        "POP - View",
        "POS - View";
}