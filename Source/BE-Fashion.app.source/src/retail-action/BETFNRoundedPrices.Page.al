/// <summary>
/// [retail-action]
/// Modules: 
/// </summary>
page 5079235 "BET FN Rounded Prices"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Rounded Prices';
    DataCaptionFields = "Code";
    PageType = ListPlus;
    SourceTable = "BET FN Rounded Prices Header";

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("Code"; Rec.Code)
                {
                    ToolTip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field(Date; Rec.Date)
                {
                    ToolTip = 'Specifies the Date.';
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    ToolTip = 'Specifies the Currency Code.';
                }
            }
            part(Control9; "BET FN Rounded Prices Lines")
            {
                SubPageLink = "Rounded Price Code" = field(Code);
                SubPageView = sorting("Rounded Price Code", "Price To");
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
    }
}

