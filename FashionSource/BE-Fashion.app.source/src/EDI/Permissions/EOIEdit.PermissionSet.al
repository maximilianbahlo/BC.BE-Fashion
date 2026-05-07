namespace BeTerna.Fashion.EDI;

permissionset 5079329 "EOI - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN OUT INVRPT, Edit', MaxLength = 30;
    IncludedPermissionSets = "EOI - View";
    Permissions =
        tabledata "BET FN OUT INVRPT Header" = Rimd,
        tabledata "BET FN OUT INVRPT Line" = Rimd;
}