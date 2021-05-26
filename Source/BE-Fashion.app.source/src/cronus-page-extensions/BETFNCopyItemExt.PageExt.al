/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079252 "BET FN Copy Item Ext" extends "Copy Item"
{
    // [copy-item]

    layout
    {
        // hide cronus field and add own field with own caption and triggers
        modify(ItemVariants)
        {
            Caption = 'All Variants';

            trigger OnAfterValidate()
            begin
                if Rec."Item Variants" then begin
                    Rec."BET FN Copy Only Colours" := false;
                    Rec."BET FN Copy Selected Variants" := false;
                end;
            end;
        }

        addafter(ItemVariants)
        {
            field("BET FN Copy Selected Variants"; Rec."BET FN Copy Selected Variants")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if the selected variants will be copied.';

                trigger OnValidate()
                begin
                    if Rec."BET FN Copy Selected Variants" then begin
                        Rec."BET FN Copy Only Colours" := false;
                        Rec."Item Variants" := false;
                    end;
                end;
            }
            field("BET FN Copy Only Colours"; Rec."BET FN Copy Only Colours")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if only colours will be copied.';

                trigger OnValidate()
                begin
                    if Rec."BET FN Copy Only Colours" then begin
                        Rec."Item Variants" := false;
                        Rec."BET FN Copy Selected Variants" := false;
                    end;
                end;
            }
        }
        addlast(General)
        {
            field("BET FN Copy Fashion Documents"; Rec."BET FN Copy Fashion Documents")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if the fashion documents will be copied.';
            }
        }
        addafter(Extended)
        {
            part("BET FN CopyItemSubform"; "BET FN Copy Item Subpage Ext")
            {
                ApplicationArea = All;
                Editable = false;
                Enabled = true;
                SubPageLink = "Item No." = FIELD("Source Item No.");
                Caption = 'Item Variant Selection';
                ShowFilter = true;
            }
        }
    }

    trigger OnClosePage()
    begin
        Rec."BET FN Selected Variants Fltr" := CurrPage."BET FN CopyItemSubform".Page.GetSelectionFilter();
    end;
}
