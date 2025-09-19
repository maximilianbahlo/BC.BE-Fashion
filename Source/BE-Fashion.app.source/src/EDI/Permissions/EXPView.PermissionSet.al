namespace BeTerna.Fashion.EDI;

permissionset 5079305 "EXP - View"
{
    Assignable = false;
    Access = Internal;
    Caption = 'BE-terna Fashion EDI Export, View';
    Permissions =
        tabledata "BET FN EDI Export Entry" = R,
        tabledata "BET FN EDI Export Handler" = R,
        tabledata "BET FN EDI Export Header" = R,
        tabledata "BET FN EDI Export Line" = R,
        tabledata "BET FN Export Schedule" = R;
}