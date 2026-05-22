namespace BeTerna.Fashion.EDI;

permissionset 5079322 "EIB - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN IN INVOIC, View', MaxLength = 30;
    Permissions =
        tabledata "BET FN IN INVOIC Hdr Ext Arch" = R,
        tabledata "BET FN IN INVOIC Header" = R,
        tabledata "BET FN IN INVOIC Header Arch" = R,
        tabledata "BET FN IN INVOIC Header Ext" = R,
        tabledata "BET FN IN INVOIC Line" = R,
        tabledata "BET FN IN INVOIC Line Archive" = R;
}