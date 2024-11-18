/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079240 "BET FN Price Classification"
{
    ApplicationArea = All;
    Caption = 'Price Class';
    DataCaptionFields = "Code";
    PageType = List;
    SourceTable = "BET FN Price Classification";
    UsageCategory = Lists;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                    ToolTip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("No. of Price Ranges"; Rec."No. of Price Ranges")
                {
                    ToolTip = 'Specifies the number of Price Ranges.';
                }
                field("No. of Low Signs"; Rec."No. of Low Signs")
                {
                    ToolTip = 'Specifies the number of low price classes.';
                }
                field("No. of Normal Signs"; Rec."No. of Normal Signs")
                {
                    ToolTip = 'Specifies the number of normal price classes.';
                }
                field("No. of High Signs"; Rec."No. of High Signs")
                {
                    ToolTip = 'Specifies the number of high price classes.';
                }
                field("No. of Exclusive Signs"; Rec."No. of Exclusive Signs")
                {
                    ToolTip = 'Specifies the number of exclusive price classes.';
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
                Visible = true;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group("&Price Classes")
            {
                Caption = 'Price Classes';
                action("&Track")
                {
                    Caption = 'Track';
                    ToolTip = 'Track';
                    Image = ViewPage;
                    RunObject = page "BET FN Price Class Rngs";
                    RunPageLink = "Price Class Code" = field(Code);
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("&Track_Promoted"; "&Track")
                {
                }
            }
        }
    }
}

