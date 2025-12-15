namespace BeTerna.Fashion.EDI;

permissionset 5079312 "EII - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'BE-terna Fashion IN INVRPT, Edit';
    IncludedPermissionSets = "EII - View";
    Permissions =
        tabledata "BET FN EDI Partner IN Ord Typ" = Rimd,
        tabledata "BET FN IN INVRPT Header" = Rimd,
        tabledata "BET FN IN INVRPT Line" = Rimd,
        tabledata "BET FN IN INVRPT Header Arch" = Rimd,
        tabledata "BET FN IN INVRPT Line Archive" = Rimd,
        tabledata "BET FN EDI Error Codes  Arch" = Rimd;
}