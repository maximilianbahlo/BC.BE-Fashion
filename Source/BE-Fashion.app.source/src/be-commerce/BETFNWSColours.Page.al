/// <summary>
/// [be-commerce]
/// Modules: 
/// </summary>
page 5407574 "BET FN WS Colours"
{
    ApplicationArea = All;
    Caption = 'Webshop Colours';
    DataCaptionFields = "Code";
    PageType = List;
    SourceTable = "BET FN WS Colour";
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            repeater(Control1)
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
        area(navigation)
        {
            group("Co&lours")
            {
                Caption = 'Co&lours';
                action(Translations)
                {
                    ApplicationArea = All;
                    Caption = 'Translations';
                    Tooltip = 'Translations';
                    Image = Translations;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "BET FN Table Translations";
                    RunPageLink = "Table ID" = CONST(5407569),
                                  Code = FIELD(Code),
                                  "Line Type" = CONST("Table ID");
                }
            }
        }
    }
}

