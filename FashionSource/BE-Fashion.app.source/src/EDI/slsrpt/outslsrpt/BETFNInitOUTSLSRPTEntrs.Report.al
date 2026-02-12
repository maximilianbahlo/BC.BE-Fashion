/// <summary>
/// [edi]
/// Modules: 
/// </summary>
report 5079440 "BET FN Init OUT SLSRPT Entrs"
{
    // Initialisiert nachträglich OUT SLSRPT Posten für einen Lieferanten

    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Intialize OUT SLSRPT Entries';
    ProcessingOnly = true;
    UseRequestPage = false;
    Extensible = true;
    Permissions = tabledata "Value Entry" = r,
                tabledata Vendor = r;

    dataset
    {
        dataitem(Vendor; Vendor)
        {

            trigger OnAfterGetRecord()
            var
                ValueEntry_LT: Record "Value Entry";
                OUTSLSRPTMgt_LC: Codeunit "BET FN OUT SLSRPT Mgt";
                ValueEntryPerVend_LQ: Query "BET FN ValueEntryPerVend";
            begin
                ValueEntryPerVend_LQ.SetRange(ItemLedgerEntryType, ValueEntry_LT."Item Ledger Entry Type"::Sale);
                ValueEntryPerVend_LQ.SetRange(PostingDate, 0D, WorkDate());
                ValueEntryPerVend_LQ.SetRange(Vendor_No_, "No.");
                ValueEntryPerVend_LQ.Open();
                while ValueEntryPerVend_LQ.Read() do begin
                    Clear(OUTSLSRPTMgt_LC);
                    ValueEntry_LT.Get(ValueEntryPerVend_LQ.EntryNo);
                    OUTSLSRPTMgt_LC.CreateOutSlsrptEntryFromValueEntry(ValueEntry_LT);
                end;
            end;
        }
    }
}