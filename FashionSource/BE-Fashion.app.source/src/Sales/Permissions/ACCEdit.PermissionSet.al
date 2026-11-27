namespace BeTerna.Fashion.Sales;

permissionset 5079458 "ACC - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Agent Commission, Edit', MaxLength = 30;
    IncludedPermissionSets = "ACC - View";
    Permissions =
#pragma warning disable AL0432
tabledata "BET FN Commission Calcu Hdr" = IMD,
        tabledata "BET FN Commission Calcu Ln" = IMD,
        tabledata "BET FN Commission Entry" = imd,
        tabledata "BET FN Commission Line 2" = IMD,
        tabledata "BET FN Document Comm Ln Arch" = im,
        tabledata "BET FN Document Commission Ln" = IM,
        tabledata "BET FN Posted Document Comm Ln" = imd;
#pragma warning restore AL0432
}