namespace BeTerna.Fashion.PDM;

permissionset 5079410 "MPD - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Admeasurement, Edit';
    IncludedPermissionSets = "MPD - View";
    Permissions =
        tabledata "BET FN PDM Cue" = Rimd,
        tabledata "BET FN Admeasurement Scale" = Rimd,
        tabledata "BET FN Admeasurement Scale Ln" = Rimd,
        tabledata "BET FN Admeasurement Scale Txt" = Rimd;
}