/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079240 "BET FN Price Classification"
{
    AccessByPermission = tabledata "BET FN Price Classification" = r;
    ApplicationArea = All;
    Caption = 'Price Class';
    DataCaptionFields = "Code";
    PageType = List;
    SourceTable = "BET FN Price Classification";
    UsageCategory = Lists;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Code"; Rec.Code)
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("No. of Price Ranges"; Rec."No. of Price Ranges")
                {
                }
                field("No. of Low Signs"; Rec."No. of Low Signs")
                {
                }
                field("No. of Normal Signs"; Rec."No. of Normal Signs")
                {
                }
                field("No. of High Signs"; Rec."No. of High Signs")
                {
                }
                field("No. of Exclusive Signs"; Rec."No. of Exclusive Signs")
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

