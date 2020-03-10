page 5079272 "Redistribution Item"
{
    AutoSplitKey = true;
    Caption = 'Lines';
    DataCaptionFields = "Document No.", "Item No.";
    PageType = ListPart;
    SourceTable = "Redistribution Item";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Item No."; "Item No.")
                {
                }
                field(Season; Season)
                {
                }
                field("Item Category Code"; "Item Category Code")
                {
                }
                field(Description; Description)
                {
                }
                field("Description 2"; "Description 2")
                {
                }
                field(Inventory; Inventory)
                {
                }
                field("Sales (Quantity)"; "Sales (Quantity)")
                {
                }
                field("Redistribution (Quantity)"; "Redistribution (Quantity)")
                {
                }
                field("Redistribution Date"; "Redistribution Date")
                {
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("&Line")
            {
                Caption = '&Line';
                action("&Ranking")
                {
                    Caption = '&Ranking';

                    trigger OnAction()
                    begin
                        ShowRanking();
                    end;
                }
                action("&Variants")
                {
                    Caption = '&Variants';

                    trigger OnAction()
                    begin
                        ShowVariant();
                    end;
                }
            }
            group("Re&distribution")
            {
                Caption = 'Re&distribution';
                action("&All Redistributions")
                {
                    Caption = '&All Redistributions';

                    trigger OnAction()
                    begin
                        ShowAllRedistributions();
                    end;
                }
            }
        }
    }

    var
        RedistrFromTo_GT: Record "Redistribution From To";
        RedistrRank_GT: Record "Redistribution Ranking";
        RedistrVariant_GT: Record "Redistribution Variant";

    [Scope('OnPrem')]
    procedure ShowAllRedistributions()
    begin
        RedistrFromTo_GT.SetRange("Document No.", "Document No.");
        Page.RunModal(Page::"Redistribution from to", RedistrFromTo_GT);
    end;

    [Scope('OnPrem')]
    procedure ShowRanking()
    begin
        RedistrRank_GT.SetCurrentKey("Document No.", "Item No.", Ranking, Sequence);
        RedistrRank_GT.SetRange("Document No.", "Document No.");
        RedistrRank_GT.SetRange("Item No.", "Item No.");
        Page.RunModal(Page::"Redistribution Rank", RedistrRank_GT);
    end;

    [Scope('OnPrem')]
    procedure ShowVariant()
    begin
        RedistrVariant_GT.SetRange("Document No.", "Document No.");
        RedistrVariant_GT.SetRange("Item No.", "Item No.");
        Page.RunModal(Page::"Redistribution Variant", RedistrVariant_GT);
    end;
}

