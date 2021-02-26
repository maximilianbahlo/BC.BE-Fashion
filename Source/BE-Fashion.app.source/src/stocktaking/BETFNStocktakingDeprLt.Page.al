/// <summary>
/// 
/// 
/// Modules: [stocktaking]
/// </summary>
page 5079350 "BET FN Stocktaking Depr Lt"
{
    ApplicationArea = All;
    Caption = 'Stocktaking  Depreciation List';
    CardPageID = "BET FN Stocktaking Depr Crd";
    DataCaptionFields = "No.", Description;
    Editable = false;
    PageType = List;
    RefreshOnActivate = true;
    SourceTable = "BET FN Stocktaking Depr";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field("Stocktaking Date"; Rec."Stocktaking Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Stocktaking Date.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
                }
                field("Calculation Base"; Rec."Calculation Base")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculation Base.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("No. of Divisions"; Rec."No. of Divisions")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Divisions.';
                }
                field("Number of Item Categories"; Rec."Number of Item Categories")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Number of Item Categories.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                }
                field("Value before Depreciation"; Rec."Value before Depreciation")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value before Depreciation.';
                }
                field("Value after Depreciation"; Rec."Value after Depreciation")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value after Depreciation.';
                }
                field("Depreciation Amount"; Rec."Depreciation Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Depreciation Amount.';
                }
            }
        }
    }

    actions
    {
    }
}

