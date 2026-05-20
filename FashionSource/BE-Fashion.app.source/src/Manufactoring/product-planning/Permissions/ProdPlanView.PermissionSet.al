namespace BeTerna.Fashion.Manufactoring.ProductPlanning;

permissionset 5594152 "Prod. Plan - View"
{
    Assignable = false;
    Access = Public;
    Caption = 'Product Planning - View', MaxLength = 30;

    Permissions =
        tabledata "Product Delivery Planning" = R;
}
