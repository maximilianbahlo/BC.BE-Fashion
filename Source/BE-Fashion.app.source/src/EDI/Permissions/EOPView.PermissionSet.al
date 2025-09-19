namespace BeTerna.Fashion.EDI;

permissionset 5079344 "EOP - View"
{
    Assignable = false;
    Access = Internal;
    Caption = 'BE-terna Fashion OUT PRICAT, View';
    Permissions =
        tabledata "BET FN OUT PRICAT Header" = R,
        tabledata "BET FN OUT PRICAT Line" = R;
}