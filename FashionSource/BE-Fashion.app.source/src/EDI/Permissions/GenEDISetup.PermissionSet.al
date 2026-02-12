namespace BeTerna.Fashion.EDI;

permissionset 5079286 "Gen-EDI - Setup"
{
    Assignable = false;
    Access = Public;
    Caption = 'BE-terna Fashion EDI General, Setup';
    Permissions =
        tabledata "BET FN EDI Setup" = Rimd,
        tabledata "BET FN EDI Error Codes Setup" = Rimd,
        tabledata "BET FN EDI Error Codes" = Rimd,
        tabledata "BET FN IN EDI Message Setup" = Rimd;
}