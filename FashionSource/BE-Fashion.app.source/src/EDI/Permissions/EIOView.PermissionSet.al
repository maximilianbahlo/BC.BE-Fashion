namespace BeTerna.Fashion.EDI;

permissionset 5079308 "EIO - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN IN ORDERS, View', MaxLength = 30;
    Permissions =
        tabledata "BET FN EDI Partner IN Ord Typ" = R,
        tabledata "BET FN IN ORDERS Header" = R,
        tabledata "BET FN IN Orders Line" = R,
        tabledata "BET FN IN ORDERS Header Arch" = R,
        tabledata "BET FN IN ORDERS Line Archive2" = R;
}