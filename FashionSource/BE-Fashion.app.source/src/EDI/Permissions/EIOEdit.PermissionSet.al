namespace BeTerna.Fashion.EDI;

permissionset 5079309 "EIO - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN IN ORDERS, Edit', MaxLength = 30;
    IncludedPermissionSets = "EIO - View";
    Permissions =
        tabledata "BET FN EDI Partner IN Ord Typ" = RIMD,
        tabledata "BET FN IN ORDERS Header" = Rimd,
        tabledata "BET FN IN Orders Line" = Rimd,
        tabledata "BET FN IN ORDERS Header Arch" = Rimd,
        tabledata "BET FN IN ORDERS Line Archive2" = Rimd,
        tabledata "BET FN EDI Error Codes  Arch" = Rimd;
}