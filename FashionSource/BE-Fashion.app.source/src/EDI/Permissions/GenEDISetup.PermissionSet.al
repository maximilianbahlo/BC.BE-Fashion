namespace BeTerna.Fashion.EDI;

permissionset 5079286 "Gen-EDI - Setup"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN EDI General, Setup', MaxLength = 30;
    Permissions =
        tabledata "BET FN EDI Error Codes" = RIMD,
        tabledata "BET FN EDI Error Codes Setup" = RIMD,
        tabledata "BET FN EDI Setup" = RIMd,
        tabledata "BET FN IN EDI Message Setup" = RIMD;
}