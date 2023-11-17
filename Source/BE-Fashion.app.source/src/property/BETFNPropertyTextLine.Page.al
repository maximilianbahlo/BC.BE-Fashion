/// <summary>
/// [property]
/// Modules: 
/// </summary>
page 5138710 "BET FN Property Text Line"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    AutoSplitKey = true;
    Caption = 'Property Text Line';
    DataCaptionFields = "Text Code";
    PageType = List;
    PopulateAllFields = true;
    SourceTable = "BET FN Property Text Line";

    layout
    {
        area(Content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Text Code"; Rec."Text Code")
                {
                    ToolTip = 'Specifies the Text Code.';
                    Visible = false;
                }
                field("Line No."; Rec."Line No.")
                {
                    ToolTip = 'Specifies the Line No.';
                    Visible = false;
                }
                field(Text; Rec.Text)
                {
                    ToolTip = 'Specifies the Text.';
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteTag = '22.4';
                    ObsoleteReason = '#17645 Pending removal - field will be replaced with field Text 2';
                }
                field(Text2; Rec.Text2)
                {
                    ToolTip = 'Specifies the Text.';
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

