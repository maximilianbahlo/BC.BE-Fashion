namespace BeTerna.Fashion.EDI;

permissionset 5079326 "EOB - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN OUT INVOIC, Edit', MaxLength = 30;
    IncludedPermissionSets = "EOB - View";
    Permissions =
        tabledata "BET FN OUT INVOIC Header" = Rimd,
        tabledata "BET FN OUT INVOIC Hdr Ext" = Rimd,
        tabledata "BET FN OUT INVOIC Line" = Rimd;
}