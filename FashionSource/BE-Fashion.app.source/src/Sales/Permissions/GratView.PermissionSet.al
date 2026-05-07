namespace BeTerna.Fashion.Sales;

permissionset 5079442 "Grat - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Gratification, View', MaxLength = 30;
    Permissions =
        tabledata "BET FN Fashion Setup" = R,
        tabledata "BET FN Gratification" = R,
        tabledata "BET FN Gratification Header" = R,
        tabledata "BET FN Gratification Line" = R,
        tabledata "BET FN Gratification Dtl Lns" = R,
        tabledata "BET FN Gratification Entry" = R,
        tabledata "BET FN Posted Grat Hdr" = R,
        tabledata "BET FN Posted Gratification Ln" = R;
}