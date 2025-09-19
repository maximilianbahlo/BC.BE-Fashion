namespace BeTerna.Fashion.Purchase;

permissionset 5079424 "CurrPlan - Edit"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Currency Plan, Edit';
    IncludedPermissionSets = "CurrPlan - View";
    Permissions =
        tabledata "BET FN Currency Plan Header" = RIMD,
        tabledata "BET FN Currency Plan Line" = RIMD,
        tabledata "BET FN Currency Plan Purchase" = RIMD,
        tabledata "BET FN Curr Plan Purch Withdr" = RIMD,
        tabledata "BET FN CurrPlanPurchWithdr Ent" = Rimd;
}