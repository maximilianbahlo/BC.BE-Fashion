namespace BeTerna.Fashion.Purchase;

permissionset 5079272 "FN Purchase - View"
{
    Assignable = true;
    Access = Public;
    Caption = 'BE-terna Fashion Purchase, View';
    IncludedPermissionSets =
        "Gen-Purch - View",
        "MDA-Purch - View",
        "CurrPlan - View",
        "ORP - View",
        "POC - View",
        "POP - View",
        "POS - View";
}