namespace BeTerna.Fashion.PDM;

permissionset 5079411 "MPD - Setup"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Admeasurement, Setup';
    Permissions =
        tabledata "BET FN PDM Setup" = Rimd,
        tabledata "BET FN Admeasurement Template" = Rimd,
        tabledata "BET FN Admeasurement Tmplt Ln" = Rimd,
        tabledata "BET FN Admeasurement Col Tmplt" = Rimd,
        tabledata "BET FN Admeas Col Tmplt Ln" = Rimd;
}