/// <summary>
/// [edi]
/// Modules: 
/// </summary>
query 5407709 "BET FN Purch Rcpt OUT SLSRPT"
{
    Access = Public;
    Permissions = tabledata "BET FN EDI Export Entry" = r,
                  tabledata "Purch. Rcpt. Line" = r,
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
            dataitem(Purch_Rcpt_Line; "Purch. Rcpt. Line")
            {
                DataItemLink = "No." = EDI_Export_Entry."Item No.", "Variant Code" = EDI_Export_Entry."Variant Code";
                filter(Type_Filter; Type)
                {
                }
                filter(QtyRcdNotInvoiced_Filter; "Qty. Rcd. Not Invoiced")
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
                filter(CompleteinInvoice_Filter; "BET FN Complete In Invoice")
                {
                }
                column(DocumentNo; "Document No.")
                {
                }
                column(LineNo; "Line No.")
                {
                }
                column(QtyRcdNotInvoiced; "Qty. Rcd. Not Invoiced")
                {
                }
                dataitem(Purchase_Line; "Purchase Line")
                {
                    DataItemLink = "Receipt No." = Purch_Rcpt_Line."Document No.", "Receipt Line No." = Purch_Rcpt_Line."Line No.";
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