namespace BeTerna.Fashion.EDI;

permissionset 5079309 "EIO - Edit"
{
    Assignable = false;
    Access = Internal;
    Caption = 'BE-terna Fashion IN ORDERS, Edit';
    IncludedPermissionSets = "EIO - View";
    Permissions =
        tabledata "BET FN EDI Partner IN Ord Typ" = RIMD,
        tabledata "BET FN IN ORDERS Header" = RIMD,
        tabledata "BET FN IN Orders Line" = RIMD,
        tabledata "BET FN IN ORDERS Header Arch" = Rimd,
        tabledata "BET FN IN ORDERS Line Archive2" = Rimd,
        tabledata "BET FN EDI Error Codes  Arch" = Rimd;
}