namespace BeTerna.Fashion.Warehouse;

permissionset 5079287 "Gen-Whse - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Gen. Warehouse, View', MaxLength = 30;
    Permissions =
        tabledata "BET FN BE Warehouse Setup" = R,
        tabledata "BET FN Logistician Cue" = R,
        tabledata "BET FN Whse. Rcpt. OCR Setup" = R;
}