/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5079207 "BET FN Size Run Card"
{
    // FN ROP 25.06.18 #1139, Action Ländergrößen

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Size Run Card';
    PageType = ListPlus;
    SourceTable = "BET FN Size Runs Total";

    layout
    {
        area(Content)
        {
            group(Options)
            {
                Caption = 'Options';
                field("Code"; Rec.Code)
                {
                    ToolTip = 'Specifies the Code.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("Short Description"; Rec."Short Description")
                {
                    ToolTip = 'Specifies the Short Description.';
                }
                field("Size Run Group"; Rec."Size Run Group")
                {
                    ToolTip = 'Specifies the Size Run Group.';
                }
                field("Size Run Group Sequence"; Rec."Size Run Group Sequence")
                {
                    ToolTip = 'Specifies the Size Run Group Sequence.';
                }
                field("No. of Sizes"; Rec."No. of Sizes")
                {
                    ToolTip = 'Specifies the number of Sizes.';
                }
            }
            part(Control11; "BET FN Sizes Assigned Subpage")
            {
                SubPageLink = "Size Run" = field(Code);
                SubPageView = sorting("Size Run", Sequence, Size);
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
            action("Country Size Translation")
            {
                Caption = 'Country Size Translation';
                ToolTip = 'Country Size Translation';
                Image = CountryRegion;
                RunObject = page "BET FN Country Size Tranln";
                RunPageLink = "Size Run" = field(Code);
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Country Size Translation_Promoted"; "Country Size Translation")
                {
                }
            }
        }
    }
}

