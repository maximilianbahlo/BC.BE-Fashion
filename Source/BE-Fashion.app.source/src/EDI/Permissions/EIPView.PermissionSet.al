namespace BeTerna.Fashion.EDI;

permissionset 5079341 "EIP - View"
{
    Assignable = false;
    Access = Internal;
    Caption = 'BE-terna Fashion IN PRICAT, View';
    Permissions =
        tabledata "BET FN IN PRICAT Header" = R,
        tabledata "BET FN IN PRICAT Line" = R,
        tabledata "BET FN IN PRICAT Line Archive" = R;
}