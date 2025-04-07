/// <summary>
/// 
/// 
/// Modules: [stocktaking]
/// </summary>
page 5079355 "BET FN Stocktaking Depr Div"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Stockt. Depr. Division';
    DataCaptionFields = "No.";
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = ListPlus;
    SourceTable = "BET FN Stock Depr Div";
    Extensible = true;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field(Division; Rec.Division)
                {
                    Editable = false;
                }
                field("No."; Rec."No.")
                {
                    Editable = false;
                }
                field("Stocktaking Date"; Rec."Stocktaking Date")
                {
                    Editable = false;
                }
                field(Description; Rec.Description)
                {
                    Caption = 'Description';
                    Editable = false;
                }
                field(Quantity; Rec.Quantity)
                {
                }
                field("Value before Depreciation"; Rec."Value before Depreciation")
                {
                }
                field("Value after Depreciation"; Rec."Value after Depreciation")
                {
                }
                field("Depreciation Amount"; Rec."Depreciation Amount")
                {
                }
            }
            part(Control7; "BET FN Stock Depr Div Prd")
            {
                SubPageLink = "No." = field("No."),
                              "Stocktaking Date" = field("Stocktaking Date"),
                              Division = field(Division);
                SubPageView = sorting("No.", "Stocktaking Date", Division, "Season Age Group");
            }
        }
    }

    actions
    {
    }
}

