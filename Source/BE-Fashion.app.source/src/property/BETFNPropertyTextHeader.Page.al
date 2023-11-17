/// <summary>
/// [property]
/// Modules: 
/// </summary>
page 5138706 "BET FN Property Text Header"
{
    ApplicationArea = All;
    Caption = 'Property Text';
    PageType = List;
    PopulateAllFields = true;
    SourceTable = "BET FN Property Text Header";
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
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteTag = '22.4';
                    ObsoleteReason = '#17645 Pending removal - field will be replaced with field Description 2';
                }
                field(Description2; Rec.Description2)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field(Textclass; Rec.Textclass)
                {
                    ToolTip = 'Specifies the Textclass.';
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
        area(Navigation)
        {
            group("&Description")
            {
                Caption = 'Description';
                action("&Lines")
                {
                    Caption = 'Lines';
                    ToolTip = 'Lines';
                    Image = GetLines;
                    RunObject = page "BET FN Property Text Line";
                    RunPageLink = "Text Code" = field(Code);
                    RunPageView = sorting("Text Code", "Line No.");
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("&Lines_Promoted"; "&Lines")
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        CurrPage.Editable(not CurrPage.LookupMode());
    end;
}

