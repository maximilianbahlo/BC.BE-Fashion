namespace BeTerna.Fashion.Sales;

permissionset 5079458 "ACC - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Agent Commission, Edit';
    IncludedPermissionSets = "ACC - View";
    Permissions =
        tabledata "BET FN Commission Calcu Hdr" = imd,
        tabledata "BET FN Commission Calcu Ln" = imd,
        tabledata "BET FN Commission Entry" = imd,
        tabledata "BET FN Commission Line 2" = imd,
        tabledata "BET FN Document Commission Ln" = im,
        tabledata "BET FN Document Comm Ln Arch" = im,
        tabledata "BET FN Posted Document Comm Ln" = imd;
}