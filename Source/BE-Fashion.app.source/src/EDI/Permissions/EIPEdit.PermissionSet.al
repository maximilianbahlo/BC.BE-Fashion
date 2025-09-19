namespace BeTerna.Fashion.EDI;

permissionset 5079342 "EIP - Edit"
{
    Assignable = false;
    Access = Internal;
    Caption = 'BE-terna Fashion IN PRICAT, Edit';
    IncludedPermissionSets = "EIP - View";
    Permissions =
        tabledata "BET FN IN PRICAT Header" = RIMD,
        tabledata "BET FN IN PRICAT Line" = RIMD,
        tabledata "BET FN IN PRICAT Line Archive" = Rimd,
        tabledata "BET FN EDI Error Codes  Arch" = Rimd;
}