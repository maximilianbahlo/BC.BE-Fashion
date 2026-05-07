namespace BeTerna.Fashion.EDI;

permissionset 5079328 "EOI - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN OUT INVRPT, View', MaxLength = 30;
    Permissions =
        tabledata "BET FN OUT INVRPT Header" = R,
        tabledata "BET FN OUT INVRPT Line" = R;
}