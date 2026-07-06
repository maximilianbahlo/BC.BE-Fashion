namespace BeTerna.Fashion.Inventory.ItemCorrection;

using Microsoft.Inventory.Item;

pageextension 5594270 "ItemCorr Item Card Ext" extends "Item Card"
{
    actions
    {
        addlast(Functions)
        {
            action(BETFNStartItemCorrection)
            {
                ApplicationArea = All;
                Visible = ItemCorrectionVisible;
                Caption = 'Start Item Correction';
                ToolTip = 'Starts the item correction process for the selected item.';
                Image = Start;

                trigger OnAction()
                var
                    ItemCorrectionFacade: Codeunit "Item Correction Facade";
                begin
                    ItemCorrectionFacade.StartItemCorrection(Rec."No.", true);
                end;
            }
        }

        addlast(Entries)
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

