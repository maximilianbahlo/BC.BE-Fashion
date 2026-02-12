namespace BeTerna.Fashion.EDI;

permissionset 5079351 "EOS - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'BE-terna Fashion OUT SLSRPT, Edit';
    IncludedPermissionSets = "EOS - View";
    Permissions =
        tabledata "BET FN OUT SLSRPT Header" = Rimd,
        tabledata "BET FN OUT SLSRPT Line" = Rimd;
}