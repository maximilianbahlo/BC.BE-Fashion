/// <summary>
/// 
/// 
/// Modules: [stocktaking]
/// </summary>
page 5079346 "BET FN Stocktaking Age Group"
{
    ApplicationArea = All;
    Caption = 'Stocktaking Age Group';
    PageType = List;
    SourceTable = "BET FN Stock Depr Age Group";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                    ToolTip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("Start Date"; Rec."Start Date")
                {
                    ToolTip = 'Specifies the Start Date.';
                }
                field("End Date"; Rec."End Date")
                {
                    ToolTip = 'Specifies the End Date.';
                }
                field("Depreciation %"; Rec."Depreciation %")
                {
                    ToolTip = 'Specifies the Depreciation %.';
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

