#if ONPREM
/// <summary>
/// [edi]
/// Modules: 
/// </summary>
report 5079440 "BET FN Init OUT SLSRPT Entrs"
{
    // Initialisiert nachträglich OUT SLSRPT Posten für einen Lieferanten

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Intialize OUT SLSRPT Entries';
    ProcessingOnly = true;
    UseRequestPage = false;

    dataset
    {
        dataitem(Vendor; Vendor)
        {

            trigger OnAfterGetRecord()
            var
                ValueEntry_LT: Record "Value Entry";
                OUTSLSRPTMgt_LC: Codeunit "BET FN OUT SLSRPT Mgt";
                DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
            begin
                ValueEntry_LT.Reset();
                ValueEntry_LT.SetRange("Item Ledger Entry Type", ValueEntry_LT."Item Ledger Entry Type"::Sale);
                ValueEntry_LT.SetRange("Posting Date", 0D, WorkDate());
                ValueEntry_LT.SetRange("BET FN Vendor No", "No.");
                Clear(DialogMgt_LC);
                DialogMgt_LC.OpenDialog(ValueEntry_LT.Count(), 'Initialisiere: ');
                if ValueEntry_LT.FindSet() then begin
                    repeat
                        Clear(OUTSLSRPTMgt_LC);
                        OUTSLSRPTMgt_LC.CreateOutSlsrptEntryFromValueEntry(ValueEntry_LT);
                        DialogMgt_LC.UpdateDialog(50);
                    until ValueEntry_LT.Next() = 0;
                    DialogMgt_LC.CloseDialog();
                end;
            end;
        }
    }
}
#endif