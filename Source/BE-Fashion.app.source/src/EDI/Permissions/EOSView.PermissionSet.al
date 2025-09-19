namespace BeTerna.Fashion.EDI;

permissionset 5079350 "EOS - View"
{
    Assignable = false;
    Access = Internal;
    Caption = 'BE-terna Fashion OUT SLSRPT, View';
    Permissions =
        tabledata "BET FN OUT SLSRPT Header" = R,
        tabledata "BET FN OUT SLSRPT Line" = R;
}