page 5407860 "Branch Retail Actions"
{
    // beterna FD 05.09.2018 Objekt angelegt

    Caption = 'Branch Retail Actions';
    Editable = false;
    PageType = List;
    SourceTable = "Campaign Location Schedule";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Campaign No."; "Campaign No.")
                {
                }
                field("Campaign Description"; "Campaign Description")
                {
                }
                field("Starting Date"; "Starting Date")
                {
                }
                field("Ending Date"; "Ending Date")
                {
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
                Caption = 'Card';
                Image = Card;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "Retail Action";
                RunPageLink = "No." = FIELD("Campaign No.");
            }
        }
    }
}

