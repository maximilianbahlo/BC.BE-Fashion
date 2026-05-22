namespace BeTerna.Fashion.PDM;

permissionset 5079413 "MPM - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Admeasurement Mon., Edit', MaxLength = 30;
    IncludedPermissionSets = "MPM - View";
    Permissions =
        tabledata "BET FN Admeas Prod Dvlpmt" = RIMD,
        tabledata "BET FN Admeas Prod Dvlpmt Ln" = RIMD,
        tabledata "BET FN Admeas Prod Dvlpmt Txt" = RIMD,
        tabledata "BET FN Admeas Prod Rcdg Hdr" = RIMD,
        tabledata "BET FN Admeas Prod Rcdg Ln" = RIMD,
        tabledata "BET FN Admeas Prod Rec Txt" = RIMD,
        tabledata "BET FN PDM Cue" = RIMD;
}