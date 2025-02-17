/// <summary>
/// [cronus-page-extensions]
/// Modules: [item-desc-sync]
/// </summary>
pageextension 5079250 "BET FN Item Variants Ext" extends "Item Variants"
{
    layout
    {
        addafter(Code)
        {
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("BET FN Sequence"; Rec."BET FN Sequence")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("BET FN Sequence Size"; Rec."BET FN Sequence Size")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("BET FN Colour"; Rec."BET FN Colour")
            {
                ApplicationArea = All;
                Editable = false;
            }
            field("BET FN Statistic Colour Code"; Rec."BET FN Statistic Colour Code")
            {
                ApplicationArea = All;
            }
            field("BET FN Blocked For Purchase"; Rec."BET FN Blocked For Purchase")
            {
                ApplicationArea = All;
                ObsoleteState = Pending;
                ObsoleteReason = '#32748 - field will be removed. Use BC standard field "Purchasing Blocked" instead. Activate in FN Feature Management.';
                ObsoleteTag = '25.3';
                Visible = BETFNBlockedForPurchasingVisible;
            }
            field("BET FN Inventory"; Rec."BET FN Inventory")
            {
                ApplicationArea = All;
            }
            field("BET FN Net Weight"; Rec."BET FN Net Weight")
            {
                ApplicationArea = All;
            }
            field("BET FN Gross Weight"; Rec."BET FN Gross Weight")
            {
                ApplicationArea = All;
            }
        }
        addafter(Description)
        {
            field("BET FN Manual Description"; Rec."BET FN Manual Description")
            {
                ApplicationArea = All;
            }
        }
        addafter("Description 2")
        {
            field("BET FN Manual Description 2"; Rec."BET FN Manual Description 2")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }
    actions
    {
        addafter("V&ariant")
        {
            action("BET FN Additional Sequences")
            {
                ApplicationArea = All;
                Caption = 'Add sequences';
                ToolTip = 'This report updates the sequence field with the corresponding variant code.';
                Image = Add;
                RunObject = report "BET FN Add Seq To Item Vrnt";
            }
            action(BETFNDeleteUpdateSts)
            {
                ApplicationArea = All;
                Caption = 'Del Update Stst';
                ToolTip = '-';
                Image = Add;
                trigger OnAction()
                var
                    BETFNFeatureDataUpdateSts: Record "BET FN Feature Data Update Sts";
                    BTFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
                begin
                    BETFNFeatureDataUpdateSts.Reset();
                    BETFNFeatureDataUpdateSts.SetRange("Feature Key", BTFNFeatureKeyMgt.GetPurchasingBlockedFeatureKey());
                    BETFNFeatureDataUpdateSts.DeleteAll();
                    Message('Deleted');
                end;
            }

        }
        addlast(Processing)
        {
            #region [item-desc-sync]
            group("BET FN Description")
            {
                Caption = 'Description';
                action("BET FN CopyDesc1")
                {
                    ApplicationArea = All;
                    Caption = 'Update Description (Selection)';
                    ToolTip = 'Copy the item description to the item variant description for all marked records.';

                    trigger OnAction()
                    var
                        ItemVariant: Record "Item Variant";
                        BETFNItemDescSyncMgt: Codeunit "BET FN Item Desc Sync Mgt";
                    begin
                        CurrPage.SetSelectionFilter(ItemVariant);
                        BETFNItemDescSyncMgt.CopyItemDescriptionsToItemVariant(ItemVariant, Rec.FieldNo(Description));
                    end;
                }
                action("BET FN CopyDesc2")
                {
                    ApplicationArea = All;
                    Caption = 'Update Description 2 (Selection)';
                    ToolTip = 'Copy the item description to the item variant description for all marked records.';
                    Visible = false;

                    trigger OnAction()
                    var
                        ItemVariant: Record "Item Variant";
                        BETFNItemDescSyncMgt: Codeunit "BET FN Item Desc Sync Mgt";
                    begin
                        CurrPage.SetSelectionFilter(ItemVariant);
                        BETFNItemDescSyncMgt.CopyItemDescriptionsToItemVariant(ItemVariant, Rec.FieldNo("Description 2"));
                    end;
                }
                action("BET FN ResetDesc1")
                {
                    ApplicationArea = All;
                    Caption = 'Reset Man. Desc. (Selection)';
                    ToolTip = 'Reset the manual description flag for all marked records.';

                    trigger OnAction()
                    var
                        ItemVariant: Record "Item Variant";
                        BETFNItemDescSyncMgt: Codeunit "BET FN Item Desc Sync Mgt";
                    begin
                        CurrPage.SetSelectionFilter(ItemVariant);
                        BETFNItemDescSyncMgt.ResetManualDescription(ItemVariant);
                    end;
                }
                action("BET FN ResetDesc2")
                {
                    ApplicationArea = All;
                    Caption = 'Reset Man. Desc. 2 (Selection)';
                    ToolTip = 'Reset the manual description flag for all marked records.';
                    Visible = false;

                    trigger OnAction()
                    var
                        ItemVariant: Record "Item Variant";
                        BETFNItemDescSyncMgt: Codeunit "BET FN Item Desc Sync Mgt";
                    begin
                        CurrPage.SetSelectionFilter(ItemVariant);
                        BETFNItemDescSyncMgt.ResetManualDescription2(ItemVariant);
                    end;
                }
            }
            #endregion [item-desc-sync]
        }
        addfirst(Category_Process)
        {
            actionref("BET FN Additional Sequences_Promoted"; "BET FN Additional Sequences")
            {
            }
        }
    }
    views
    {
        addfirst
        {
            view("Item variants sequence")
            {
                Caption = 'Sort by sequence';
                OrderBy = ascending("BET FN Sequence");
            }
        }
    }
    var
        BETFNBlockedForPurchasingVisible: Boolean;

    trigger OnOpenPage()
    var
        BETFNFeatureKeyMgt: Codeunit "BET FN Feature Key Mgt";
    begin
        BETFNBlockedForPurchasingVisible := not BETFNFeatureKeyMgt.IsPurchasingBlockedEnabled();
    end;
}
