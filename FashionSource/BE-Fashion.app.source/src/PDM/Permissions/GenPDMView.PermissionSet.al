namespace BeTerna.Fashion.PDM;

using BeTerna.Fashion.Manufactoring.ProductPlanning;

permissionset 5079290 "Gen-PDM - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN General PDM, View', MaxLength = 30;
    Permissions =
        tabledata "BET FN PDM Cue" = R,
        tabledata "BET FN PDM Setup" = R,
#pragma warning disable AL0432
        tabledata "BET FN Product Planning" = R,
#pragma warning restore AL0432
        tabledata "Product Delivery Planning" = R;
}