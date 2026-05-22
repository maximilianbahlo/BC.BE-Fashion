namespace BeTerna.Fashion.EDI;

permissionset 5079323 "EIB - Edit"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN IN INVOIC, Edit', MaxLength = 30;
    IncludedPermissionSets = "EIB - View";
    Permissions =
        tabledata "BET FN EDI Error Codes  Arch" = Rimd,
        tabledata "BET FN IN INVOIC Hdr Ext Arch" = Rimd,
        tabledata "BET FN IN INVOIC Header" = Rimd,
        tabledata "BET FN IN INVOIC Header Arch" = Rimd,
        tabledata "BET FN IN INVOIC Header Ext" = Rimd,
        tabledata "BET FN IN INVOIC Line" = Rimd,
        tabledata "BET FN IN INVOIC Line Archive" = Rimd;
}