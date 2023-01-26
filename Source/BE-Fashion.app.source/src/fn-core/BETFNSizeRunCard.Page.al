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
        area(content)
        {
            group(Options)
            {
                Caption = 'Options';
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
                field("Short Description"; Rec."Short Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Short Description.';
                }
                field("Size Run Group"; Rec."Size Run Group")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run Group.';
                }
                field("Size Run Group Sequence"; Rec."Size Run Group Sequence")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run Group Sequence.';
                }
                field("No. of Sizes"; Rec."No. of Sizes")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Sizes.';
                }
            }
            part(Control11; "BET FN Sizes Assigned Subpage")
            {
                ApplicationArea = All;
                SubPageLink = "Size Run" = FIELD(Code);
                SubPageView = SORTING("Size Run", Sequence, Size);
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
            action("Country Size Translation")
            {
                ApplicationArea = All;
                Caption = 'Country Size Translation';
                Tooltip = 'Country Size Translation';
                Image = CountryRegion;
                RunObject = Page "BET FN Country Size Tranln";
                RunPageLink = "Size Run" = FIELD(Code);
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

