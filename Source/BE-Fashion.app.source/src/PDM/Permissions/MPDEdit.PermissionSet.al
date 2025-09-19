namespace BeTerna.Fashion.PDM;

permissionset 5079410 "MPD - Edit"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Admeasurement, Edit';
    IncludedPermissionSets = "MPD - View";
    Permissions =
        tabledata "BET FN PDM Cue" = RIMD,
        tabledata "BET FN Admeasurement Scale" = RIMD,
        tabledata "BET FN Admeasurement Scale Ln" = RIMD,
        tabledata "BET FN Admeasurement Scale Txt" = RIMD,
        tabledata "BET FN Admeasurement Template" = RIMD,
        tabledata "BET FN Admeasurement Tmplt Ln" = RIMD,
        tabledata "BET FN Admeasurement Col Tmplt" = RIMD,
        tabledata "BET FN Admeas Col Tmplt Ln" = RIMD;
}