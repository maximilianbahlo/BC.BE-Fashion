namespace BeTerna.Fashion.EDI;

permissionset 5079314 "EOD - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN OUT DESADV, View', MaxLength = 30;
    Permissions =
        tabledata "BET FN VERPAC Line" = R,
        tabledata "BET FN OUT DESADV Header" = R,
        tabledata "BET FN OUT DESADV Line" = R;
}