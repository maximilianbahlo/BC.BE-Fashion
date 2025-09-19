namespace BeTerna.Fashion.EDI;

permissionset 5079325 "EOB - View"
{
    Assignable = false;
    Access = Internal;
    Caption = 'BE-terna Fashion OUT INVOIC, View';
    Permissions =
        tabledata "BET FN OUT INVOIC Header" = R,
        tabledata "BET FN OUT INVOIC Hdr Ext" = R,
        tabledata "BET FN OUT INVOIC Line" = R;
}