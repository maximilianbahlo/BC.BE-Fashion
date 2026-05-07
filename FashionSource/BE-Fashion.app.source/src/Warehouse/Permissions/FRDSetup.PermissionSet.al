namespace BeTerna.Fashion.Warehouse;

permissionset 5079483 "FRD - Setup"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN Freight Document, Setup', MaxLength = 30;
    Permissions =
        tabledata "BET FN Fashion Setup" = RIMd;
}