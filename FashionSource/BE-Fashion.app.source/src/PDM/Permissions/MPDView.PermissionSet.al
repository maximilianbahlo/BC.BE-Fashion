namespace BeTerna.Fashion.PDM;

permissionset 5079409 "MPD - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Admeasurement, View', MaxLength = 30;
    Permissions =
        tabledata "BET FN Admeas Col Tmplt Ln" = R,
        tabledata "BET FN Admeasurement Col Tmplt" = R,
        tabledata "BET FN Admeasurement Scale" = R,
        tabledata "BET FN Admeasurement Scale Ln" = R,
        tabledata "BET FN Admeasurement Scale Txt" = R,
        tabledata "BET FN Admeasurement Template" = R,
        tabledata "BET FN Admeasurement Tmplt Ln" = R,
        tabledata "BET FN PDM Setup" = R;
}