namespace BeTerna.Fashion.Inventory.ItemCorrection;

pageextension 5594262 "ItemCorr Fashion Setup" extends "BET FN Fashion Setup"
{
    layout
    {
        addafter("Use Item No. 2 in Reports")
        {
            field("Use Item Correction"; Rec."Use Item Correction")
            {
                ApplicationArea = All;
                Visible = ItemCorrectionVisible;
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