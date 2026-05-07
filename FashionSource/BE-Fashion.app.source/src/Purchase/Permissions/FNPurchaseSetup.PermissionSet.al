namespace BeTerna.Fashion.Purchase;

permissionset 5079274 "FN Purchase - Setup"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN Purchase, Setup', MaxLength = 30;
    IncludedPermissionSets =
        "Gen-Purch - Setup",
        "MDA-Purch - Setup",
        "CurrPlan - Setup",
        "ORP - Setup",
        "POC - Setup",
        "POP - Setup",
        "POS - Setup";
}