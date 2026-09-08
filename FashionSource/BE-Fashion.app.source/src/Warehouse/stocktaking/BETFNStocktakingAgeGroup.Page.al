/// <summary>
/// 
/// 
/// Modules: [stocktaking]
/// </summary>
page 5079346 "BET FN Stocktaking Age Group"
{
    AccessByPermission = tabledata "BET FN Stocktaking Depr" = r;
    ApplicationArea = All;
    Caption = 'Stocktaking Age Group';
    PageType = List;
    SourceTable = "BET FN Stock Depr Age Group";
    UsageCategory = Lists;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Start Date"; Rec."Start Date")
                {
                }
                field("End Date"; Rec."End Date")
                {
                }
                field("Depreciation %"; Rec."Depreciation %")
                {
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

