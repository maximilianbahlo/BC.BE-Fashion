namespace BeTerna.Fashion.Warehouse;

permissionset 5079473 "PPA - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Package Preacqu., Edit';
    IncludedPermissionSets = "PPA - View";
    Permissions =
        tabledata "BET FN Supplier Portal Cue" = Rimd,
        tabledata "BET FN Package Preacqu. Header" = Rimd,
        tabledata "BET FN Package Preacqu. Line" = Rimd,
        tabledata "BET FN Package Preacqu. Lot" = Rimd,
        tabledata "BET FN Package Preacqu. Unit" = Rimd,
        tabledata "BET FN Package Pre. Int. P." = Rimd,
        tabledata "BET FN Package Pre. Purch. O." = Rimd,
        tabledata "BET FN Package Pre. S. B. Line" = Rimd,
        tabledata "BET FN Package Pre. Variant" = Rimd,
        tabledata "BET FN Whse. Rcpt. Freight H." = Rimd,
        tabledata "BET FN Whse. Rcpt. Freight L." = Rimd,
        tabledata "BET FN Whse. Receipt P. Header" = Rimd,
        tabledata "BET FN Whse. Receipt P. Line" = Rimd;
}