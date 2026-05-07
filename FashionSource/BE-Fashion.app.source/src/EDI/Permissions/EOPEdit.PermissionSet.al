namespace BeTerna.Fashion.EDI;

permissionset 5079345 "EOP - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN OUT PRICAT, Edit', MaxLength = 30;
    IncludedPermissionSets = "EOP - View";
    Permissions =
        tabledata "BET FN OUT PRICAT Header" = Rimd,
        tabledata "BET FN OUT PRICAT Line" = Rimd;
}