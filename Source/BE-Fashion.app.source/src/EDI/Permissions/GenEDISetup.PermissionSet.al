namespace BeTerna.Fashion.EDI;

permissionset 5079286 "Gen-EDI - Setup"
{
    Assignable = false;
    Access = Internal;
    Caption = 'BE-terna Fashion EDI General, Setup';
    Permissions =
        tabledata "BET FN EDI Setup" = RIMD,
        tabledata "BET FN EDI Error Codes Setup" = RIMD,
        tabledata "BET FN EDI Error Codes" = RIMD,
        tabledata "BET FN IN EDI Message Setup" = R;
}