namespace BeTerna.Fashion.EDI;

permissionset 5079351 "EOS - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN OUT SLSRPT, Edit', MaxLength = 30;
    IncludedPermissionSets = "EOS - View";
    Permissions =
        tabledata "BET FN OUT SLSRPT Header" = Rimd,
        tabledata "BET FN OUT SLSRPT Line" = Rimd;
}