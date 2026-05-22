namespace BeTerna.Fashion.EDI;

permissionset 5079342 "EIP - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN IN PRICAT, Edit', MaxLength = 30;
    IncludedPermissionSets = "EIP - View";
    Permissions =
        tabledata "BET FN EDI Error Codes  Arch" = Rimd,
        tabledata "BET FN IN PRICAT Header" = RiMd,
        tabledata "BET FN IN PRICAT Line" = RiMd,
        tabledata "BET FN IN PRICAT Line Archive" = Rimd;
}