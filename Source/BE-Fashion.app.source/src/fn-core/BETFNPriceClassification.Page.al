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
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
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
                field("No. of Price Ranges"; Rec."No. of Price Ranges")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Price Ranges.';
                }
                field("No. of Low"; Rec."No. of Low")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Low price classes.';
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = 'v20 #18474 field wil be replaced by new field Price Class Range Sign';
                    ObsoleteTag = '20.2';
                }
                field("No. of Normal"; Rec."No. of Normal")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Normal price classes.';
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = 'v20 #18474 field wil be replaced by new field Price Class Range Sign';
                    ObsoleteTag = '20.2';
                }
                field("No. of High"; Rec."No. of High")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of High price classes.';
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = 'v20 #18474 field wil be replaced by new field Price Class Range Sign';
                    ObsoleteTag = '20.2';
                }
                field("No. of Exclusiv"; Rec."No. of Exclusiv")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Exclusiv price classes.';
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = 'v20 #18474 field wil be replaced by new field Price Class Range Sign';
                    ObsoleteTag = '20.2';
                }
                field("No. of Low Signs"; Rec."No. of Low Signs")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of low price classes.';
                }
                field("No. of Normal Signs"; Rec."No. of Normal Signs")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of normal price classes.';
                }
                field("No. of High Signs"; Rec."No. of High Signs")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of high price classes.';
                }
                field("No. of Exclusive Signs"; Rec."No. of Exclusive Signs")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of exclusive price classes.';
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
            group("&Price Classes")
            {
                Caption = '&Price Classes';
                action("&Track")
                {
                    ApplicationArea = All;
                    Caption = '&Track';
                    Tooltip = '&Track';
                    Image = ViewPage;
                    RunObject = Page "BET FN Price Class Rngs";
                    RunPageLink = "Price Class Code" = FIELD(Code);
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

