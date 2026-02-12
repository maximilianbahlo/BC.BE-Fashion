/// <summary>
/// [edi]
/// Modules: 
/// </summary>
query 5407708 "BET FN IN INVOIC Ct Ret Shpt"
{
    Access = Public;
    Permissions = tabledata "BET FN IN INVOIC Header" = r,
                  tabledata "BET FN IN INVOIC Line" = r,
                  tabledata "Return Shipment Header" = r;

    elements
    {
        dataitem(IN_INVOIC_Header; "BET FN IN INVOIC Header")
        {
            filter(DocumentNo_Filter; "No.")
            {
            }
            column(DocumentNo; "No.")
            {
            }
            dataitem(IN_INVOIC_Line; "BET FN IN INVOIC Line")
            {
                DataItemLink = "Document No." = IN_INVOIC_Header."No.";
                filter(DeliveryReceiptNo_Filter; "Delivery Receipt No.")
                {
                }
                column(DeliveryReceiptNo; "Delivery Receipt No.")
                {
                }
                dataitem(Return_Shipment_Header; "Return Shipment Header")
                {
                    DataItemLink = "Buy-from Vendor No." = IN_INVOIC_Header."Buy-from Vendor No. (int.)", "BET FN Vendor Shipment No" = IN_INVOIC_Line."Delivery Receipt No. (int.)", "Currency Code" = IN_INVOIC_Header."Currency Code (internal)";
                    column(RcptNo; "No.")
                    {
                    }
                    column(LocationCode; "Location Code")
                    {
                    }
                    column(Quantity_Total)
                    {
                        Method = Count;
                    }
                }
            }
        }
    }
}