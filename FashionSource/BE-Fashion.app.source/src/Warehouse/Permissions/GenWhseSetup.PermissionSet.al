namespace BeTerna.Fashion.Warehouse;

permissionset 5079289 "Gen-Whse - Setup"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Gen. Warehouse, Setup', MaxLength = 30;
    Permissions =
        tabledata "BET FN BE Warehouse Setup" = RIMD,
#pragma warning disable AL0432
        tabledata "BET FN Whse. Rcpt. OCR Setup" = RIMD;
#pragma warning restore AL0432
}