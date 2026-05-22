namespace BeTerna.Fashion.Warehouse;

permissionset 5079473 "PPA - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Package Preacqu., Edit', MaxLength = 30;
    IncludedPermissionSets = "PPA - View";
    Permissions =
        tabledata "BET FN Package Pre. Int. P." = RIMD,
        tabledata "BET FN Package Pre. Purch. O." = RIMD,
        tabledata "BET FN Package Pre. S. B. Line" = RIMD,
        tabledata "BET FN Package Pre. Variant" = RIMD,
        tabledata "BET FN Package Preacqu. Header" = RIMD,
        tabledata "BET FN Package Preacqu. Line" = RIMD,
        tabledata "BET FN Package Preacqu. Lot" = RIMD,
        tabledata "BET FN Package Preacqu. Unit" = RIMD,
        tabledata "BET FN Supplier Portal Cue" = RIMD,
        tabledata "BET FN Whse. Rcpt. Freight H." = RIMD,
        tabledata "BET FN Whse. Rcpt. Freight L." = RIMD,
        tabledata "BET FN Whse. Receipt P. Header" = RIMD,
        tabledata "BET FN Whse. Receipt P. Line" = RIMD;
}