/// <summary>
/// [edi]
/// Modules: 
/// </summary>
query 5407704 "BET FN Calculate SLSRPT Entrs"
{
    Access = Public;
    Permissions = tabledata "BET FN EDI Export Entry" = r;

    elements
    {
        dataitem(EDI_Export_Entry; "BET FN EDI Export Entry")
        {
            filter(EDIExportEntryType_Filter; "EDI Export Entry Type")
            {
            }
            filter(OUTINVRPTType_Filter; "OUT INVRPT Type")
            {
            }
            filter(PostingDate_Filter; "Posting Date")
            {
            }
            filter(LocationCode_Filter; "Location Code")
            {
            }
            filter(TransferfromCode_Filter; "Transfer-from Code")
            {
            }
            filter(TransfertoCode_Filter; "Transfer-to Code")
            {
            }
            filter(VendorNo_Filter; "Vendor No.")
            {
            }
            filter(EDIPartnerCode_Filter; "EDI Partner Code")
            {
            }
            filter(OUTDocumentCreated_Filter; "OUT Document Created")
            {
            }
            filter(ItemLedgerEntryType_Filter; "Item Ledger Entry Type")
            {
            }
            filter(DocumentNo_Filter; "Document No.")
            {
            }
            filter(EDIExportDocumentCrea_Filter; "EDI Export Document Created")
            {
            }
            filter(Brand_Filter; Brand)
            {
            }
            column(EntryNo; "Entry No.")
            {
            }
            column(PostingDate; "Posting Date")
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
            column(VendorNo; "Vendor No.")
            {
            }
            column(EDIPartnerCode; "EDI Partner Code")
            {
            }
            column(ItemNo; "Item No.")
            {
            }
            column(Brand; Brand)
            {
            }
        }
    }
}