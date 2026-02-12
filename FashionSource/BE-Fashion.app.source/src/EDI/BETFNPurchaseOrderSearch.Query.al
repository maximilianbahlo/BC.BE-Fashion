/// <summary>
/// [edi]
/// Modules: 
/// </summary>
query 5407700 "BET FN Purchase Order Search"
{
    Caption = 'Purchase Order Search';
    Access = Public;
    Permissions = tabledata "Purchase Header" = r,
                  tabledata "Purchase Line" = r;

    elements
    {
        dataitem(Purchase_Header; "Purchase Header")
        {
            filter(DocumentType_Filter; "Document Type")
            {
            }
            filter(No_Filter; "No.")
            {
            }
            filter(VendorOrderNo_Filter; "Vendor Order No.")
            {
            }
            filter(BuyFromVendorNo_Filter; "Buy-from Vendor No.")
            {
            }
            filter(OrderDate_Filter; "Order Date")
            {
            }
            column(No; "No.")
            {
            }
            column(BuyFromVendorNo; "Buy-from Vendor No.")
            {
            }
            column(VendorOrderNo; "Vendor Order No.")
            {
            }
            dataitem(Purchase_Line; "Purchase Line")
            {
                DataItemLink = "Document Type" = Purchase_Header."Document Type", "Document No." = Purchase_Header."No.";
                filter(ItemNo_Filter; "No.")
                {
                }
                filter(VariantCode_Filter; "Variant Code")
                {
                }
                filter(LocationCode_Filter; "Location Code")
                {
                }
                filter(OutstandingQuantity_Filter; "Outstanding Quantity")
                {
                }
                column(LineNo; "Line No.")
                {
                }
                column(ItemNo; "No.")
                {
                }
                column(LocationCode; "Location Code")
                {
                }
                column(VariantCode; "Variant Code")
                {
                }
                column(Quantity; Quantity)
                {
                }
            }
        }
    }
}