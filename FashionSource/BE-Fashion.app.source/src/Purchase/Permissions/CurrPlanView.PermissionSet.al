namespace BeTerna.Fashion.Purchase;

permissionset 5079423 "CurrPlan - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Currency Plan, View', MaxLength = 30;
    Permissions =
        tabledata "BET FN Curr Plan Purch Withdr" = R,
        tabledata "BET FN Currency Plan Header" = R,
        tabledata "BET FN Currency Plan Line" = R,
        tabledata "BET FN Currency Plan Purchase" = R,
        tabledata "BET FN CurrPlanPurchWithdr Ent" = R,
        tabledata "BET FN Fashion Setup" = R;
}