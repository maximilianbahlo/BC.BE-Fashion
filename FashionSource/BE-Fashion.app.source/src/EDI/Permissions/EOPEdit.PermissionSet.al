namespace BeTerna.Fashion.EDI;

permissionset 5079345 "EOP - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'BE-terna Fashion OUT PRICAT, Edit';
    IncludedPermissionSets = "EOP - View";
    Permissions =
        tabledata "BET FN OUT PRICAT Header" = Rimd,
        tabledata "BET FN OUT PRICAT Line" = Rimd;
}