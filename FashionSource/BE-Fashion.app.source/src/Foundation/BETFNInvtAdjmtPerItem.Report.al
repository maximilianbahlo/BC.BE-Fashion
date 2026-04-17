/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
report 5079339 "BET FN Invt Adjmt Per Item"
{

    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Inventory Adjustment per Item';
    ProcessingOnly = true;
    Extensible = true;
    Permissions = tabledata Item = r;
    ObsoleteState = Pending;
    ObsoleteReason = '#40040 Pending removal - use R795 with option "Item-by-Item Adjustment" (Also in Inventory setup with Cost Adjustment Logging <> deactivated (will be removed on version 30.0)';
    ObsoleteTag = '27.1';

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
                Commit(); // persist the item cost adjustment before processing the next item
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

