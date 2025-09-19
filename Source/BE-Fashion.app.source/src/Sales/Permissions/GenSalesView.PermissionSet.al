namespace BeTerna.Fashion.Sales;

permissionset 5079227 "Gen-Sales - View"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN General Sales, View';
    Permissions =
        tabledata "BET FN Shipment Date" = R,
        tabledata "BET FN Sales Cancel Entry" = R,
        tabledata "BET FN Sales Canc. Entry Ar." = R,
        tabledata "BET FN Customer Blk Chglog Ent" = R;
}