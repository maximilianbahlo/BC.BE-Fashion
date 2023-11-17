/// <summary>
/// [retail-action]
/// Modules: 
/// </summary>
page 5407860 "BET FN Branch Retail Actions"
{
    // beterna FD 05.09.2018 Objekt angelegt

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Branch Retail Actions';
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Campaign Location Sched";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Campaign No."; Rec."Campaign No.")
                {
                    ToolTip = 'Specifies the Campaign No.';
                }
                field("Campaign Description"; Rec."Campaign Description")
                {
                    ToolTip = 'Specifies the Campaign Description.';
                }
                field("Starting Date"; Rec."Starting Date")
                {
                    ToolTip = 'Specifies the Starting Date.';
                }
                field("Ending Date"; Rec."Ending Date")
                {
                    ToolTip = 'Specifies the Ending Date.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Card)
            {
                Caption = 'Card';
                ToolTip = 'Card';
                Image = Card;
                RunObject = page "BET FN Retail Action";
                RunPageLink = "No." = field("Campaign No.");
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(Card_Promoted; Card)
                {
                }
            }
        }
    }
}

