namespace BeTerna.Fashion.PDM;

using BeTerna.Fashion.Manufactoring.ProductPlanning;

permissionset 5079291 "Gen-PDM - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'FN General PDM, Edit', MaxLength = 30;
    IncludedPermissionSets = "Gen-PDM - View";
    Permissions =
        tabledata "BET FN PDM Cue" = RIMD,
#pragma warning disable AL0432
        tabledata "BET FN Product Planning" = RIMD,
#pragma warning restore AL0432
        tabledata "Product Delivery Planning" = RIMD;
}