namespace BeTerna.Fashion.Sales;

permissionset 5079443 "Grat - Edit"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Gratification, Edit';
    IncludedPermissionSets = "Grat - View";
    Permissions =
        tabledata "BET FN Gratification" = RIMD,
        tabledata "BET FN Gratification Header" = RIMD,
        tabledata "BET FN Gratification Line" = RIMD,
        tabledata "BET FN Gratification Dtl Lns" = RIMD,
        tabledata "BET FN Gratification Entry" = Rimd,
        tabledata "BET FN Posted Grat Hdr" = Rimd,
        tabledata "BET FN Posted Gratification Ln" = Rimd;
}