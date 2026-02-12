namespace BeTerna.Fashion.PDM;

permissionset 5079413 "MPM - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Admeasurement Monitoring, Edit';
    IncludedPermissionSets = "MPM - View";
    Permissions =
        tabledata "BET FN PDM Cue" = Rimd,
        tabledata "BET FN Admeas Prod Dvlpmt" = Rimd,
        tabledata "BET FN Admeas Prod Dvlpmt Ln" = Rimd,
        tabledata "BET FN Admeas Prod Dvlpmt Txt" = Rimd,
        tabledata "BET FN Admeas Prod Rcdg Hdr" = Rimd,
        tabledata "BET FN Admeas Prod Rcdg Ln" = Rimd,
        tabledata "BET FN Admeas Prod Rec Txt" = Rimd;
}