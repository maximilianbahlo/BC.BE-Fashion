namespace BeTerna.Fashion.Manufactoring;

permissionset 5079263 "FN Manufact - View"
{
    Assignable = true;
    Access = Public;
    Caption = 'FN Manufacturing, View', MaxLength = 30;
    Permissions =
        tabledata "BET FN Prod BOM Colour Mtx" = R,
        tabledata "BET FN Prod BOM Consump" = R,
        tabledata "BET FN Prod BOM Size Mtx" = R;
}