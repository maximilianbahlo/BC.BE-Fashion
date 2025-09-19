namespace BeTerna.Fashion.Sales;

permissionset 5079228 "Gen-Sales - Edit"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN General Sales, Edit';
    IncludedPermissionSets = "Gen-Sales - View";
    Permissions =
        tabledata "BET FN Shipment Date" = RIMD,
        tabledata "BET FN Sales Cancel Entry" = RIMD,
        tabledata "BET FN Sales Canc. Entry Ar." = RIMD,
        tabledata "BET FN Customer Blk Chglog Ent" = RIMD;
}