namespace BeTerna.Fashion.Purchase;

permissionset 5079426 "ORP - View"
{
    Assignable = false;
    Access = Internal;
    Caption = 'FN Order Proposal, View';
    Permissions =
        tabledata "BET FN Fashion Setup" = R,
        tabledata "BET FN Order Proposal Header" = R,
        tabledata "BET FN Order Proposal Line" = R;
}