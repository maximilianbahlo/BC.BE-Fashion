/// <summary>
/// [edi]
/// Modules: 
/// </summary>
query 5407705 "BET FN Calc INVRPT Expt Ent Lt"
{
    Access = Public;
    Permissions = tabledata "BET FN Export Schedule" = r,
                  tabledata "BET FN EDI Partner" = r,
                  tabledata "BET FN EDI Export Entry" = r;

    elements
    {
        dataitem(Export_Schedule; "BET FN Export Schedule")
        {
            filter(ExportScheduleCode_Filter; "Code")
            {
            }
            column(ExportScheduleCode; "Code")
            {
            }
            dataitem(EDI_Partner; "BET FN EDI Partner")
            {
                DataItemLink = "OUT INVRPT Export Schedule" = Export_Schedule.Code;
                SqlJoinType = InnerJoin;
                filter(CreateOUTINVRPTTransfer_Filter; "Create OUT INVRPT Transfer")
                {
                }
                filter(CreateOUTINVRPTInventory_Filte; "Create OUT INVRPT Inventory")
                {
                }
                filter(CreateOUTINVRPTAdjustment_Filt; "Create OUT INVRPT Adjustment")
                {
                }
                column(CreateOUTINVRPTTransfer; "Create OUT INVRPT Transfer")
                {
                }
                column(CreateOUTINVRPTInventory; "Create OUT INVRPT Inventory")
                {
                }
                column(CreateOUTINVRPTAdjustment; "Create OUT INVRPT Adjustment")
                {
                }
                filter(OUT_INVRPT_Full_Export; "OUT INVRPT Full Export")
                {
                }
                filter(EDIPartnerCode_Filter; "Code")
                {
                }
                column(EdiPartnerCode; "Code")
                {
                }
                dataitem(EDI_Export_Entry; "BET FN EDI Export Entry")
                {
                    DataItemLink = "EDI Partner Code" = EDI_Partner.Code;
                    filter(EDIExportEntryType_Filter; "EDI Export Entry Type")
                    {
                    }
                    filter(OUTINVRPTType_Filter; "OUT INVRPT Type")
                    {
                    }
                    filter(ItemLedgerEntryType_Filter; "Item Ledger Entry Type")
                    {
                    }
                    filter(LocationCode_Filter; "Location Code")
                    {
                    }
                    filter(VendorNo_Filter; "Vendor No.")
                    {
                    }
                    filter(DocumentNo_Filter; "Document No.")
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
                    filter(EDIExportDocumentCrea_Filter; "EDI Export Document Created")
                    {
                    }
                    column(EDIExportEntryType; "EDI Export Entry Type")
                    {
                    }
                    column(DocumentNo; "Document No.")
                    {
                    }
                    column(PostingDate; "Posting Date")
                    {
                    }
                    column(VendorNo; "Vendor No.")
                    {
                    }
                    column(OUTINVRPTDocumentType; "OUT INVRPT Document Type")
                    {
                    }
                    column(OUTINVRPTType; "OUT INVRPT Type")
                    {
                    }
                    column(LocationCode; "Location Code")
                    {
                    }
                    column(TransferfromCode; "Transfer-from Code")
                    {
                    }
                    column(TransfertoCode; "Transfer-to Code")
                    {
                    }
                    column(Counter_L)
                    {
                        Method = Count;
                    }
                }
            }
        }
    }
}