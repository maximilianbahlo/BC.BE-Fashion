namespace BeTerna.Fashion.Warehouse;

permissionset 5079288 "Gen-Whse - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Gen. Warehouse, Edit', MaxLength = 30;
    IncludedPermissionSets = "Gen-Whse - View";
    Permissions =
        tabledata "BET FN Logistician Cue" = RIMD,
        tabledata "BET FN Warehouse Rcpt Ln Mtx" = Rimd,
        tabledata "BET FN Whse. Rcpt. OCR Buffer" = Rimd;
}