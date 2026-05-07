namespace BeTerna.Fashion.Retail;

permissionset 5079367 "NOS - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN NOS Replenishment, View', MaxLength = 30;
    Permissions =
        tabledata "BET FN Keep In Stock Qties" = R,
        tabledata "BET FN NOS Correction Factor" = R,
        tabledata "BET FN NOS Proposal Header" = R,
        tabledata "BET FN NOS Proposal Line" = R,
        tabledata "BET FN Replenishment Header" = R,
        tabledata "BET FN Replenishment Line" = R,
        tabledata "BET FN Replenishment Locations" = R;
}