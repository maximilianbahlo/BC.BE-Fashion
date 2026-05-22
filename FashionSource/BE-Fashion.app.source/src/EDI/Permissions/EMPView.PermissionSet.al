namespace BeTerna.Fashion.EDI;

permissionset 5079319 "EMP - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN EDI Import, View', MaxLength = 30;
    Permissions =
        tabledata "BET FN EDI File Browser" = R,
        tabledata "BET FN EDI Setup" = R;
}