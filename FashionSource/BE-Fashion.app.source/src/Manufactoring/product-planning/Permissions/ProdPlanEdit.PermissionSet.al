namespace BeTerna.Fashion.Manufactoring.ProductPlanning;

permissionset 5594153 "Prod. Plan - Edit"
{
    Assignable = false;
    Access = Public;
    Caption = 'Product Planning - Edit', MaxLength = 30;

    IncludedPermissionSets = "Prod. Plan - View";

    Permissions =
        tabledata "Product Delivery Planning" = RIMD;
}
