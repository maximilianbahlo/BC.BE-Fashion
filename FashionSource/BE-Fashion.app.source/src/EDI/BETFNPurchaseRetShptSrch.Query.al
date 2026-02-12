/// <summary>
/// [edi]
/// Modules: 
/// </summary>
query 5407702 "BET FN Purchase Ret Shpt Srch"
{
    Access = Public;
    Permissions = tabledata "Return Shipment Header" = r,
                  tabledata "Return Shipment Line" = r;

    elements
    {
        dataitem(Return_Shipment_Header; "Return Shipment Header")
        {
            filter(VendorShipmentNo_Filter; "BET FN Vendor Shipment No")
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
            column(VendorShipmentNo; "BET FN Vendor Shipment No")
            {
            }
            column(BuyfromVendorNo; "Buy-from Vendor No.")
            {
            }
            column(PaytoVendorNo; "Pay-to Vendor No.")
            {
            }
            dataitem(Return_Shipment_Line; "Return Shipment Line")
            {
                DataItemLink = "Document No." = Return_Shipment_Header."No.";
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
                filter(Type_Filter; Type)
                {
                }
                filter(CompleteinCrMemo_Filter; "BET FN Complete In Cr Memo")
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
                column(CompleteinCrMemo; "BET FN Complete In Cr Memo")
                {
                }
            }
        }
    }
}