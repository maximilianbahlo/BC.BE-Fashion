namespace BeTerna.Fashion.EDI;

permissionset 5079319 "EMP - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'BE-terna Fashion EDI Import, View';
    Permissions =
        tabledata "BET FN EDI Setup" = R,
        tabledata "BET FN EDI File Browser" = R;
}