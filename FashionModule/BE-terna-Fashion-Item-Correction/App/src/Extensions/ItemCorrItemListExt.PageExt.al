namespace BeTerna.Fashion.Inventory.ItemCorrection;

using Microsoft.Inventory.Item;

pageextension 5594271 "ItemCorr Item List Ext" extends "Item List"
{
    actions
    {
        addafter("&Phys. Inventory Ledger Entries")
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

