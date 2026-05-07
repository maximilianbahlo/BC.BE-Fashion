namespace BeTerna.Fashion.PDM;

permissionset 5079410 "MPD - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Admeasurement, Edit', MaxLength = 30;
    IncludedPermissionSets = "MPD - View";
    Permissions =
        tabledata "BET FN PDM Cue" = RIMD,
        tabledata "BET FN Admeasurement Scale" = RIMD,
        tabledata "BET FN Admeasurement Scale Ln" = RIMD,
        tabledata "BET FN Admeasurement Scale Txt" = RIMD;
}