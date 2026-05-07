namespace BeTerna.Fashion.Retail;

permissionset 5079368 "NOS - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN NOS Replenishment, Edit', MaxLength = 30;
    IncludedPermissionSets = "NOS - View";
    Permissions =
        tabledata "BET FN Keep In Stock Qties" = RIMD,
        tabledata "BET FN NOS Correction Factor" = RIMD,
        tabledata "BET FN NOS Proposal Header" = RIMD,
        tabledata "BET FN NOS Proposal Line" = RIMD,
        tabledata "BET FN Replenishment Header" = RIMD,
        tabledata "BET FN Replenishment Line" = RIMD,
        tabledata "BET FN Replenishment Locations" = RIMD;
}