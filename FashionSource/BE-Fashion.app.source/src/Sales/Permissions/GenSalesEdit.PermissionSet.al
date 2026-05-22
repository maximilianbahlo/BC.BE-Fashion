namespace BeTerna.Fashion.Sales;

permissionset 5079228 "Gen-Sales - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN General Sales, Edit', MaxLength = 30;
    IncludedPermissionSets = "Gen-Sales - View";
    Permissions =
        tabledata "BET FN Customer Blk Chglog Ent" = Rimd,
        tabledata "BET FN Sales Canc. Entry Ar." = Rimd,
        tabledata "BET FN Sales Cancel Entry" = Rimd,
        tabledata "BET FN Shipment Date" = RIMD,
        tabledata "BET FN Value Added Serv. Ass." = Rimd;
}