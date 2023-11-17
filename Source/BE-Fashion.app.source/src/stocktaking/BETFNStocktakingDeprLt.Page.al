/// <summary>
/// 
/// 
/// Modules: [stocktaking]
/// </summary>
page 5079350 "BET FN Stocktaking Depr Lt"
{
    ApplicationArea = All;
    Caption = 'Stocktaking Depreciation List';
    CardPageId = "BET FN Stocktaking Depr Crd";
    DataCaptionFields = "No.", Description;
    Editable = false;
    PageType = List;
    RefreshOnActivate = true;
    SourceTable = "BET FN Stocktaking Depr";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                }
                field("Stocktaking Date"; Rec."Stocktaking Date")
                {
                    ToolTip = 'Specifies the Stocktaking Date.';
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies the Status.';
                }
                field("Calculation Base"; Rec."Calculation Base")
                {
                    ToolTip = 'Specifies the Calculation Base.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("No. of Divisions"; Rec."No. of Divisions")
                {
                    ToolTip = 'Specifies the number of Divisions.';
                }
                field("Number of Item Categories"; Rec."Number of Item Categories")
                {
                    ToolTip = 'Specifies the Number of Item Categories.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the Quantity.';
                }
                field("Value before Depreciation"; Rec."Value before Depreciation")
                {
                    ToolTip = 'Specifies the Value before Depreciation.';
                }
                field("Value after Depreciation"; Rec."Value after Depreciation")
                {
                    ToolTip = 'Specifies the Value after Depreciation.';
                }
                field("Depreciation Amount"; Rec."Depreciation Amount")
                {
                    ToolTip = 'Specifies the Depreciation Amount.';
                }
            }
        }
    }

    actions
    {
    }
}

