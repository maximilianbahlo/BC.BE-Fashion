namespace BeTerna.Fashion.Purchase;

permissionset 5079428 "ORP - Setup"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Order Proposal, Setup', MaxLength = 30;
    Permissions =
        tabledata "BET FN Fashion Setup" = RIMd;
}