/// <summary>
/// [product-planning]
/// Delivery Type enum for Product Delivery Planning
/// </summary>
namespace BeTerna.Fashion.Manufactoring.ProductPlanning;

enum 5079308 "Delivery Type"
{
    Caption = 'Product Delivery Planning Delivery Type';
    Extensible = true;
    Access = Public;

    value(0; Date)
    {
        Caption = 'Date';
    }
    value(1; Periodically)
    {
        Caption = 'Periodically';
    }
}
