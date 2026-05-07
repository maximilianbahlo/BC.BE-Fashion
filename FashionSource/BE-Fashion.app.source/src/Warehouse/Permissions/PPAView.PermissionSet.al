namespace BeTerna.Fashion.Warehouse;

permissionset 5079472 "PPA - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Package Preacqu., View', MaxLength = 30;
    Permissions =
        tabledata "BET FN Supplier Portal Cue" = R,
        tabledata "BET FN Package Pre. Setup" = R,
        tabledata "BET FN Package Preacqu. Header" = R,
        tabledata "BET FN Package Preacqu. Line" = R,
        tabledata "BET FN Package Preacqu. Lot" = R,
        tabledata "BET FN Package Preacqu. Unit" = R,
        tabledata "BET FN Package Pre. Int. P." = R,
        tabledata "BET FN Package Pre. Purch. O." = R,
        tabledata "BET FN Package Pre. S. B. Line" = R,
        tabledata "BET FN Package Pre. Variant" = R,
        tabledata "BET FN Whse. Rcpt. Freight H." = R,
        tabledata "BET FN Whse. Rcpt. Freight L." = R,
        tabledata "BET FN Whse. Receipt P. Header" = R,
        tabledata "BET FN Whse. Receipt P. Line" = R;
}