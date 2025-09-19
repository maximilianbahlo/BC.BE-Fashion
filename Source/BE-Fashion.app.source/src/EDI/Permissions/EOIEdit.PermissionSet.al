namespace BeTerna.Fashion.EDI;

permissionset 5079329 "EOI - Edit"
{
    Assignable = false;
    Access = Internal;
    Caption = 'BE-terna Fashion OUT INVRPT, Edit';
    IncludedPermissionSets = "EOI - View";
    Permissions =
        tabledata "BET FN OUT INVRPT Header" = Rimd,
        tabledata "BET FN OUT INVRPT Line" = Rimd;
}