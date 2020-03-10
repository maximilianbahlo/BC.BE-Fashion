page 5407574 "Webshop Colours"
{
    Caption = 'Webshop Colours';
    DataCaptionFields = "Code";
    PageType = List;
    SourceTable = "Webshop Colour";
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
                }
                field(Description; Description)
                {
                }
            }
        }
        area(factboxes)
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
        area(navigation)
        {
            group("Co&lours")
            {
                Caption = 'Co&lours';
                action(Translations)
                {
                    Caption = 'Translations';
                    Image = Translations;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    RunObject = Page "Table Translations";
                    RunPageLink = "Table ID" = CONST(5407569),
                                  Code = FIELD(Code),
                                  "Line Type" = CONST("Table ID");
                }
            }
        }
    }
}

