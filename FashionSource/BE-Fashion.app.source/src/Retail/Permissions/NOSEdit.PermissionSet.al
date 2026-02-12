namespace BeTerna.Fashion.Retail;

permissionset 5079368 "NOS - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN NOS Replenishment, Edit';
    IncludedPermissionSets = "NOS - View";
    Permissions =
        tabledata "BET FN Keep In Stock Qties" = Rimd,
        tabledata "BET FN NOS Correction Factor" = Rimd,
        tabledata "BET FN NOS Proposal Header" = Rimd,
        tabledata "BET FN NOS Proposal Line" = Rimd,
        tabledata "BET FN Replenishment Header" = Rimd,
        tabledata "BET FN Replenishment Line" = Rimd,
        tabledata "BET FN Replenishment Locations" = Rimd;
}