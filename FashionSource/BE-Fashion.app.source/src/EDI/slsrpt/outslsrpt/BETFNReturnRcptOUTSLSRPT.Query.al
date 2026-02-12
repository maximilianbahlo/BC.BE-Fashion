/// <summary>
/// [edi]
/// Modules: 
/// </summary>
query 5407710 "BET FN Return Rcpt OUT SLSRPT"
{
    Access = Public;
    Permissions = tabledata "BET FN EDI Export Entry" = r,
                  tabledata "Return Shipment Line" = r,
                  tabledata "Purchase Line" = r;

    elements
    {
        dataitem(EDI_Export_Entry; "BET FN EDI Export Entry")
        {
            filter(OUTSLSRPTNo_Filter; "OUT Document No.")
            {
            }
            filter(ItemNo_Filter; "Item No.")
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
            filter(PostingDate_Filter; "Posting Date")
            {
            }
            filter(OUTSLSRPTExported_Filter; "OUT Document Exported")
            {
            }
            filter(OUTSLSRPTCreated_Filter; "OUT Document Created")
            {
            }
            column(ItemNo; "Item No.")
            {
            }
            column(VariantCode; "Variant Code")
            {
            }
            column(LocationCode; "Location Code")
            {
            }
            column(SuggestedDirectUnitCost; "Exp. Direct Unit Cost")
            {
            }
            column(OUTSLSRPTNo; "OUT Document No.")
            {
            }
            column(SumQuantity; Quantity)
            {
            }
            dataitem(Return_Shipment_Line; "Return Shipment Line")
            {
                DataItemLink = "No." = EDI_Export_Entry."Item No.", "Variant Code" = EDI_Export_Entry."Variant Code";
                filter(Type_Filter; Type)
                {
                }
                filter(DocumentNo_Filter; "Document No.")
                {
                }
                filter(LineNo_Filter; "Line No.")
                {
                }
                filter(CurrencyCode_Filter; "BET FN Currency Code Normal")  // "Currency Code" is a FlowField
                {
                }
                filter(CompleteinCrMemo_Filter; "BET FN Complete In Cr Memo")
                {
                }
                column(CompleteinCrMemo; "BET FN Complete In Cr Memo")
                {
                }
                column(DocumentNo; "Document No.")
                {
                }
                column(LineNo; "Line No.")
                {
                }
                dataitem(Purchase_Line; "Purchase Line")
                {
                    DataItemLink = "Return Shipment No." = Return_Shipment_Line."Document No.", "Return Shipment Line No." = Return_Shipment_Line."Line No.";
                    filter(DocumentType_Filter; "Document Type")
                    {
                    }
                    column(SumInvoiceQuantity; Quantity)
                    {
                        Method = Sum;
                    }
                }
            }
        }
    }
}