namespace BeTerna.Fashion.EDI;

permissionset 5079325 "EOB - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN OUT INVOIC, View', MaxLength = 30;
    Permissions =
        tabledata "BET FN OUT INVOIC Header" = R,
        tabledata "BET FN OUT INVOIC Hdr Ext" = R,
        tabledata "BET FN OUT INVOIC Line" = R;
}