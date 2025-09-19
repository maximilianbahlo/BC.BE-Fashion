namespace BeTerna.Fashion.EDI;

permissionset 5079326 "EOB - Edit"
{
    Assignable = false;
    Access = Internal;
    Caption = 'BE-terna Fashion OUT INVOIC, Edit';
    IncludedPermissionSets = "EOB - View";
    Permissions =
        tabledata "BET FN OUT INVOIC Header" = Rimd,
        tabledata "BET FN OUT INVOIC Hdr Ext" = Rimd,
        tabledata "BET FN OUT INVOIC Line" = Rimd;
}