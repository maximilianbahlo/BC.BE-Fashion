/// <summary>
/// [stocktaking]
/// Modules: 
/// </summary>
page 5079346 "BET FN Stocktaking Age Group"
{
    ApplicationArea = All;
    Caption = 'Stocktaking Age Group';
    PageType = List;
    SourceTable = "BET FN Stock Depr Age Group";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Code"; Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Start Date"; "Start Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Start Date.';
                }
                field("End Date"; "End Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the End Date.';
                }
                field("Depreciation %"; "Depreciation %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Depreciation %.';
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        CurrPage.Editable(not CurrPage.LookupMode());
    end;
}

