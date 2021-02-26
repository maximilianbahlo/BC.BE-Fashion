/// <summary>
/// [retail-action]
/// Modules: 
/// </summary>
page 5079235 "BET FN Rounded Prices"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Rounded Prices';
    DataCaptionFields = "Code";
    PageType = ListPlus;
    SourceTable = "BET FN Rounded Prices Header";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Code"; Rec.Code)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field(Date; Rec.Date)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Date.';
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code.';
                }
            }
            part(Control9; "BET FN Rounded Prices Lines")
            {
                ApplicationArea = All;
                SubPageLink = "Rounded Price Code" = FIELD(Code);
                SubPageView = SORTING("Rounded Price Code", "Price To");
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
    }
}

