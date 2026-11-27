namespace BeTerna.Fashion.Sales;

permissionset 5079457 "ACC - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Agent Commission, View', MaxLength = 30;
    Permissions =
#pragma warning disable AL0432
        tabledata "BET FN Commission" = R,
        tabledata "BET FN Commission Calcu Hdr" = R,
        tabledata "BET FN Commission Calcu Ln" = R,
        tabledata "BET FN Commission Entry" = R,
        tabledata "BET FN Commission Line 2" = R,
        tabledata "BET FN Commission Setup" = R,
        tabledata "BET FN Document Comm Ln Arch" = R,
        tabledata "BET FN Document Commission Ln" = R,
        tabledata "BET FN Posted Document Comm Ln" = R;
#pragma warning restore AL0432
}