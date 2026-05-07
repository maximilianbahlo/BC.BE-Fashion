namespace BeTerna.Fashion.EDI;

permissionset 5079344 "EOP - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN OUT PRICAT, View', MaxLength = 30;
    Permissions =
        tabledata "BET FN OUT PRICAT Header" = R,
        tabledata "BET FN OUT PRICAT Line" = R;
}