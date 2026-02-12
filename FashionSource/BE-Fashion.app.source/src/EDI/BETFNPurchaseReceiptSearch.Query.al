/// <summary>
/// [edi]
/// Modules: 
/// </summary>
query 5407701 "BET FN Purchase Receipt Search"
{
    Access = Public;
    Permissions = tabledata "Purch. Rcpt. Header" = r,
                  tabledata "Purch. Rcpt. Line" = r;

    elements
    {
        dataitem(Purch_Rcpt_Header; "Purch. Rcpt. Header")
        {
            filter(VendorShipmentNo_Filter; "Vendor Shipment No.")
            {
            }
            filter(BuyfromVendorNo_Filter; "Buy-from Vendor No.")
            {
            }
            filter(PaytoVendorNo_Filter; "Pay-to Vendor No.")
            {
            }
            filter(CurrencyCode_Filter; "Currency Code")
            {
            }
            column(No; "No.")
            {
            }
            column(VendorShipmentNo; "Vendor Shipment No.")
            {
            }
            column(BuyfromVendorNo; "Buy-from Vendor No.")
            {
            }
            column(PaytoVendorNo; "Pay-to Vendor No.")
            {
            }
            dataitem(Purch_Rcpt_Line; "Purch. Rcpt. Line")
            {
                DataItemLink = "Document No." = Purch_Rcpt_Header."No.";
                filter(ItemNo_Filter; "No.")
                {
                }
                filter(VariantCode_Filter; "Variant Code")
                {
                }
                filter(LocationCode_Filter; "Location Code")
                {
                }
                filter(Quantity_Filter; Quantity)
                {
                }
                filter(QtyRcdNotInvoiced_Filter; "Qty. Rcd. Not Invoiced")
                {
                }
                filter(Type_Filter; Type)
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
                column(QtyRcdNotInvoiced; "Qty. Rcd. Not Invoiced")
                {
                }
            }
        }
    }
}