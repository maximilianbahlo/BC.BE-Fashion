namespace BeTerna.Fashion.EDI;

permissionset 5079341 "EIP - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN IN PRICAT, View', MaxLength = 30;
    Permissions =
        tabledata "BET FN IN PRICAT Header" = R,
        tabledata "BET FN IN PRICAT Line" = R,
        tabledata "BET FN IN PRICAT Line Archive" = R;
}