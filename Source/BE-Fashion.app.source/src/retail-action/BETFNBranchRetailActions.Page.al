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
        area(content)
        {
            repeater(Group)
            {
                field("Campaign No."; Rec."Campaign No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Campaign No.';
                }
                field("Campaign Description"; Rec."Campaign Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Campaign Description.';
                }
                field("Starting Date"; Rec."Starting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Starting Date.';
                }
                field("Ending Date"; Rec."Ending Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ending Date.';
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(Card)
            {
                ApplicationArea = All;
                Caption = 'Card';
                Tooltip = 'Card';
                Image = Card;
                RunObject = Page "BET FN Retail Action";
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

