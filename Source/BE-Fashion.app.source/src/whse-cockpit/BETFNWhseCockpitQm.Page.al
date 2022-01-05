page 5594075 "BET FN Whse. Cockpit QM"
{
    Caption = 'Quality Checks';
    Editable = false;
    PageType = ListPart;
    SourceTable = "BET FN Quality Check Header";
    SourceTableView = where(Finished = const(false));

    layout
    {
        area(content)
        {
            field(Control5079218; Rec.GetFilters)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Filters.';
                CaptionClass = Format(Rec.GetFilters);
                Editable = false;
                ShowCaption = false;
                Style = Unfavorable;
                StyleExpr = true;
            }
            repeater(Group)
            {
                FreezeColumn = OrderNo;
                field(No; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the No.';
                }
                field(AtLeastOnePieceIsBlocked; Rec."At least one piece is blocked")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the At least one piece is blocked.';
                }
                field(OrderNo; Rec."Order No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Purchase Order No.';
                    Style = Strong;
                    StyleExpr = true;
                }
                field(FirstShipmentDate; Rec."First Shipment Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the First Shipment Date.';
                }
                field(ItemNo; Rec."Item No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Item No.';
                    Style = Strong;
                    StyleExpr = true;
                }
                field(ItemDescription; Rec."Item Description")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Item Description.';
                }
                field(QMLocationCode; Rec."QM Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the QM Location Code.';
                }
                field(CreationDate; Rec."Creation Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Creation Date.';
                }
                field(CreationTime; Rec."Creation Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Creation Time.';
                }
                field(CreatedByUser; Rec."Created By User")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Created By User.';
                }
                field(Finished; Rec.Finished)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Finished.';
                }
                field(FinishingDate; Rec."Finishing Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Finishing Date.';
                }
                field(FinishingTime; Rec."Finishing Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Finishing Time.';
                }
                field(FinishedByUser; Rec."Finished by User")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Finished by User.';
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(QualityCheck)
            {
                ApplicationArea = All;
                Caption = '&Quality Check';
                ToolTip = 'Quality Check.';
                Image = CheckList;
                Promoted = true;
                PromotedCategory = Process;
                PromotedOnly = true;
                ShortCutKey = 'Ctrl+Q';

                trigger OnAction()
                begin
                    ShowCard();
                end;
            }
        }
    }

    procedure UpdateFilters(LocationCode_P: Code[10])
    begin
        Rec.FilterGroup(2);
        if LocationCode_P <> Rec.GetFilter("Target Location") then begin
            Rec.Reset();
            Rec.FilterGroup(2);
            Rec.SetRange("Target Location", LocationCode_P);
            Rec.FilterGroup(0);
        end;
        Rec.FilterGroup(0);

        if Rec.FindLast() then;

        CurrPage.Update(false);
    end;

    procedure ShowCard()
    var
        QualityCheckHeader_LT: Record "BET FN Quality Check Header";
    begin
        if QualityCheckHeader_LT.Get(Rec."No.") then begin
            QualityCheckHeader_LT.FilterGroup(2);
            QualityCheckHeader_LT.SetRange("No.", Rec."No.");
            QualityCheckHeader_LT.FilterGroup(0);
            Page.RunModal(Page::"BET FN Quality Check", QualityCheckHeader_LT);
        end;
    end;
}

