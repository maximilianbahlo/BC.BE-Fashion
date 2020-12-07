/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
report 5079339 "BET FN Invt Adjmt Per Item"
{
    // beterna CLI 03.04.2019 #1296 Objekt angelegt

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Inventory Adjustment per Item';
    ProcessingOnly = true;

    dataset
    {
        dataitem(Item; Item)
        {
            RequestFilterFields = "No.", "Item Category Code";

            trigger OnAfterGetRecord()
            var
                AdjustCostItemEntries_LR: Report "Adjust Cost - Item Entries";
            begin
                DialogMgt_GC.UpdateDialog(10);

                Clear(AdjustCostItemEntries_LR);
                AdjustCostItemEntries_LR.InitializeRequest("No.", '');
                AdjustCostItemEntries_LR.UseRequestPage(false);
                AdjustCostItemEntries_LR.RunModal();
                Commit();
            end;

            trigger OnPostDataItem()
            begin
                DialogMgt_GC.CloseDialog();
            end;

            trigger OnPreDataItem()
            var
                AdjustPerItemLbl: Label 'Adjusting per Item';
            begin
                DialogMgt_GC.OpenDialog(Count(), AdjustPerItemLbl);
            end;
        }
    }

    var
        DialogMgt_GC: Codeunit "BET FN Dialog Mgt";
}

