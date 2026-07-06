namespace BeTerna.Fashion.Inventory.ItemCorrection;

pageextension 5594269 "ItemCorr Bundle List Ext" extends "BET FN Bundle List"
{
    actions
    {
        addafter("Sales Bonus Entries")
        {
            action(BETFNItemCorrectionEntries)
            {
                ApplicationArea = All;
                Visible = ItemCorrectionVisible;
                Caption = 'Correction Entries';
                ToolTip = 'Opens item correction entries for the selected item.';
                Image = EntriesList;
                RunObject = page "Item Correction Entry";
                RunPageLink = "Item No." = field("No.");
                RunPageView = sorting("Item No.", "Correction Done");
            }
        }
    }

    trigger OnOpenPage()
    var
        ItemCorrectionEventFuncs: Codeunit "Item Correction Event Funcs";
    begin
        ItemCorrectionVisible := ItemCorrectionEventFuncs.IsItemCorrectionFeatureEnabled();
    end;

    var
        ItemCorrectionVisible: Boolean;
}

