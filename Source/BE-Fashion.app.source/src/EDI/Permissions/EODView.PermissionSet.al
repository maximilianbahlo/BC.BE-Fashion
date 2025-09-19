namespace BeTerna.Fashion.EDI;

permissionset 5079314 "EOD - View"
{
    Assignable = false;
    Access = Internal;
    Caption = 'BE-terna Fashion OUT DESADV, View';
    Permissions =
        tabledata "BET FN VERPAC Line" = R,
        tabledata "BET FN OUT DESADV Header" = R,
        tabledata "BET FN OUT DESADV Line" = R;
}