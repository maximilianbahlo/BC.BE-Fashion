page 5138710 "Property Text Line"
{
    AutoSplitKey = true;
    Caption = 'Property Text Line';
    DataCaptionFields = "Text Code";
    PageType = List;
    PopulateAllFields = true;
    SourceTable = "Property Text Line";

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Text Code"; "Text Code")
                {
                    Visible = false;
                }
                field("Line No."; "Line No.")
                {
                    Visible = false;
                }
                field(Text; Text)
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
                Visible = false;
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

