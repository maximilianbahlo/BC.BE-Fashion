namespace BeTerna.Fashion.EDI;

permissionset 5079342 "EIP - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'BE-terna Fashion IN PRICAT, Edit';
    IncludedPermissionSets = "EIP - View";
    Permissions =
        tabledata "BET FN IN PRICAT Header" = Rimd,
        tabledata "BET FN IN PRICAT Line" = Rimd,
        tabledata "BET FN IN PRICAT Line Archive" = Rimd,
        tabledata "BET FN EDI Error Codes  Arch" = Rimd;
}