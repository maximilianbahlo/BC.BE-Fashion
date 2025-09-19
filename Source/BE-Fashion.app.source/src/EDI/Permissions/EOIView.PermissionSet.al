namespace BeTerna.Fashion.EDI;

permissionset 5079328 "EOI - View"
{
    Assignable = false;
    Access = Internal;
    Caption = 'BE-terna Fashion OUT INVRPT, View';
    Permissions =
        tabledata "BET FN OUT INVRPT Header" = R,
        tabledata "BET FN OUT INVRPT Line" = R;
}