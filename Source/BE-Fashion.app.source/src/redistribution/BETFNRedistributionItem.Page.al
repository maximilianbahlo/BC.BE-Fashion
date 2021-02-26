/// <summary>
/// [redistribution]
/// Modules: 
/// </summary>
page 5079272 "BET FN Redistribution Item"
{
    AutoSplitKey = true;
    Caption = 'Lines';
    DataCaptionFields = "Document No.", "Item No.";
    PageType = ListPart;
    SourceTable = "BET FN Redistribution Item";

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field(Season; Rec.Season)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Season.';
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Code.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Description 2"; Rec."Description 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description 2.';
                }
                field(Inventory; Rec.Inventory)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory.';
                }
                field("Sales (Quantity)"; Rec."Sales (Quantity)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales (Quantity).';
                }
                field("Redistribution (Quantity)"; Rec."Redistribution (Quantity)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Redistribution (Quantity).';
                }
                field("Redistribution Date"; Rec."Redistribution Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Redistribution Date.';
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
                    ApplicationArea = All;
                    Caption = '&Ranking';
                    Tooltip = '&Ranking';
                    Image = BOMLevel;

                    trigger OnAction()
                    begin
                        ShowRanking();
                    end;
                }
                action("&Variants")
                {
                    ApplicationArea = All;
                    Caption = '&Variants';
                    Tooltip = '&Variants';
                    Image = ItemVariant;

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
                    ApplicationArea = All;
                    Caption = '&All Redistributions';
                    Tooltip = '&All Redistributions';
                    Image = DistributionGroup;

                    trigger OnAction()
                    begin
                        ShowAllRedistributions();
                    end;
                }
            }
        }
    }

    var
        RedistrFromTo_GT: Record "BET FN Redistribution From To";
        RedistrRank_GT: Record "BET FN Redistribution Ranking";
        RedistrVariant_GT: Record "BET FN Redistribution Variant";

    [Scope('OnPrem')]
    procedure ShowAllRedistributions()
    begin
        RedistrFromTo_GT.SetRange("Document No.", Rec."Document No.");
        Page.RunModal(Page::"BET FN Redistribution From To", RedistrFromTo_GT);
    end;

    [Scope('OnPrem')]
    procedure ShowRanking()
    begin
        RedistrRank_GT.SetCurrentKey("Document No.", "Item No.", Ranking, Sequence);
        RedistrRank_GT.SetRange("Document No.", Rec."Document No.");
        RedistrRank_GT.SetRange("Item No.", Rec."Item No.");
        Page.RunModal(Page::"BET FN Redistribution Rank", RedistrRank_GT);
    end;

    [Scope('OnPrem')]
    procedure ShowVariant()
    begin
        RedistrVariant_GT.SetRange("Document No.", Rec."Document No.");
        RedistrVariant_GT.SetRange("Item No.", Rec."Item No.");
        Page.RunModal(Page::"BET FN Redistribution Variant", RedistrVariant_GT);
    end;
}

