namespace BeTerna.Fashion.EDI;

permissionset 5079350 "EOS - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN OUT SLSRPT, View', MaxLength = 30;
    Permissions =
        tabledata "BET FN OUT SLSRPT Header" = R,
        tabledata "BET FN OUT SLSRPT Line" = R;
}