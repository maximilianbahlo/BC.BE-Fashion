/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079252 "BET FN Copy Item Ext" extends "Copy Item"
{
    // [copy-item]

    layout
    {
        addafter(ItemVariants)
        {
            field("Copy selected variants"; Rec."BET FN Copy Selected Variants")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if the selected variants will be copied.';
            }
            field("Copy only colours"; Rec."BET FN Copy Only Colours")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if only colours will be copied.';
            }
        }
        addlast(General)
        {
            field("Copy fashion docs"; Rec."BET FN Copy Fashion Documents")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if the fashion documents will be copied.';
            }
        }
        addafter(Extended)
        {
            part(CopyItemSubform; "BET FN Copy Item Subpage Ext")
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
        Rec."BET FN Selected Variants Fltr" := CurrPage.CopyItemSubform.Page.GetSelectionFilter();
    end;
}
