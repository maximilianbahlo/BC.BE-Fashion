/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079252 "Copy Item Ext" extends "Copy Item"
{
    // [copy-item]

    layout
    {
        addafter(ItemVariants)
        {
            field("Copy selected variants"; "Copy selected variants")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if the selected variants will be copied.';
            }
            field("Copy only colours"; "Copy only colours")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if only colours will be copied.';
            }
        }
        addlast(General)
        {
            field("Copy fashion docs"; "Copy fashion docs")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies if the fashion documents will be copied.';
            }
        }
        addafter(Extended)
        {
            part(CopyItemSubform; "Copy Item Subform Ext")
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
        Rec."Selected variants filter" := CurrPage.CopyItemSubform.Page.GetSelectionFilter();
    end;
}
