/// <summary>
/// [product-planning]
/// Status enum for Product Delivery Planning
/// </summary>
namespace BeTerna.Fashion.Manufactoring.ProductPlanning;

enum 5079307 "Prod Deliv Planning Status"
{
    Caption = 'Product Delivery Planning Status';
    Extensible = true;
    Access = Public;

    value(0; Active)
    {
        Caption = 'Active';
    }
    value(1; Inactive)
    {
        Caption = 'Inactive';
    }
}
