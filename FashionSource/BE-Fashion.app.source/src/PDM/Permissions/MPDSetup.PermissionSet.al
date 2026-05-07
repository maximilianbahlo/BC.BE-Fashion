namespace BeTerna.Fashion.PDM;

permissionset 5079411 "MPD - Setup"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Admeasurement, Setup', MaxLength = 30;
    Permissions =
        tabledata "BET FN PDM Setup" = RIMd,
        tabledata "BET FN Admeasurement Template" = RIMD,
        tabledata "BET FN Admeasurement Tmplt Ln" = RIMD,
        tabledata "BET FN Admeasurement Col Tmplt" = RIMD,
        tabledata "BET FN Admeas Col Tmplt Ln" = RIMD;
}