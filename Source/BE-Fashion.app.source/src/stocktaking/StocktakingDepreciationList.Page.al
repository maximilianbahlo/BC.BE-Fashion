/// <summary>
/// [stocktaking]
/// Modules: 
/// </summary>
page 5079350 "Stocktaking Depreciation List"
{
    ApplicationArea = All;
    Caption = 'Stocktaking  Depreciation List';
    CardPageID = "Stocktaking Depreciation Card";
    DataCaptionFields = "No.", Description;
    Editable = false;
    PageType = List;
    RefreshOnActivate = true;
    SourceTable = "Stocktaking Depreciation";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field("Stocktaking Date"; "Stocktaking Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Stocktaking Date.';
                }
                field(Status; Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
                }
                field("Calculation Base"; "Calculation Base")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Calculation Base.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("No. of Divisions"; "No. of Divisions")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Divisions.';
                }
                field("Number of Item Categories"; "Number of Item Categories")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Number of Item Categories.';
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                }
                field("Value before Depreciation"; "Value before Depreciation")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value before Depreciation.';
                }
                field("Value after Depreciation"; "Value after Depreciation")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Value after Depreciation.';
                }
                field("Depreciation Amount"; "Depreciation Amount")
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

