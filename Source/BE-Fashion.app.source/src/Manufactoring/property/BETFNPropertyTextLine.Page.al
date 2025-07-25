/// <summary>
/// [property]
/// Modules: 
/// </summary>
page 5138710 "BET FN Property Text Line"
{
    ApplicationArea = All;
    UsageCategory = None;
    AutoSplitKey = true;
    Caption = 'Property Text Lines';
    DataCaptionFields = "Text Code";
    PageType = List;
    PopulateAllFields = true;
    SourceTable = "BET FN Property Text Line";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Text Code"; Rec."Text Code")
                {
                    Visible = false;
                }
                field("Line No."; Rec."Line No.")
                {
                    Visible = false;
                }
                field(Text2; Rec.Text2)
                {
                }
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

