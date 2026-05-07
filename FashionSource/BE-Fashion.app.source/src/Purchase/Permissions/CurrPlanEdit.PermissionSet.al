namespace BeTerna.Fashion.Purchase;

permissionset 5079424 "CurrPlan - Edit"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Currency Plan, Edit', MaxLength = 30;
    IncludedPermissionSets = "CurrPlan - View";
    Permissions =
        tabledata "BET FN Currency Plan Header" = IMD,
        tabledata "BET FN Currency Plan Line" = IMD,
        tabledata "BET FN Currency Plan Purchase" = IMD,
        tabledata "BET FN Curr Plan Purch Withdr" = imd,
        tabledata "BET FN CurrPlanPurchWithdr Ent" = imd;
}