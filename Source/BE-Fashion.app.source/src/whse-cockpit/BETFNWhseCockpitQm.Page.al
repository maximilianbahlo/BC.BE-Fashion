page 5594075 "BET FN Whse. Cockpit QM"
{
    Caption = 'Quality Checks';
    Editable = false;
    PageType = ListPart;
    SourceTable = "BET FN Quality Check Header";
    SourceTableView = where(Finished = const(false));
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            field(Control5079218; Rec.GetFilters)
            {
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
                    ToolTip = 'Specifies the No.';
                }
                field(AtLeastOnePieceIsBlocked; Rec."At least one piece is blocked")
                {
                    ToolTip = 'Specifies the At least one piece is blocked.';
                }
                field(OrderNo; Rec."Order No.")
                {
                    ToolTip = 'Specifies the Purchase Order No.';
                    Style = Strong;
                    StyleExpr = true;
                }
                field(FirstShipmentDate; Rec."First Shipment Date")
                {
                    ToolTip = 'Specifies the First Shipment Date.';
                }
                field(ItemNo; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                    Style = Strong;
                    StyleExpr = true;
                }
                field(ItemDescription; Rec."Item Description")
                {
                    ToolTip = 'Specifies the Item Description.';
                }
                field(QMLocationCode; Rec."QM Location Code")
                {
                    ToolTip = 'Specifies the QM Location Code.';
                }
                field(CreationDate; Rec."Creation Date")
                {
                    ToolTip = 'Specifies the Creation Date.';
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
                field(CreationTime; Rec."Creation Time")
                {
                    ToolTip = 'Specifies the Creation Time.';
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
                field(CreatedByUser; Rec."Created By User")
                {
                    ToolTip = 'Specifies the Created By User.';
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
                field(Finished; Rec.Finished)
                {
                    ToolTip = 'Specifies the Finished.';
                }
                field(FinishingDate; Rec."Finishing Date")
                {
                    ToolTip = 'Specifies the Finishing Date.';
                }
                field(FinishingTime; Rec."Finishing Time")
                {
                    ToolTip = 'Specifies the Finishing Time.';
                }
                field(FinishedByUser; Rec."Finished by User")
                {
                    ToolTip = 'Specifies the Finished by User.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(QualityCheck)
            {
                Caption = 'Quality Check';
                ToolTip = 'Quality Check.';
                Image = CheckList;
                ShortcutKey = 'Ctrl+Q';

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

