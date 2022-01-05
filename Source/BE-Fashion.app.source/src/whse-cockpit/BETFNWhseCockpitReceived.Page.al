page 5594076 "BET FN Whse. Cockpit Received"
{
    Caption = 'Receipt Book';
    Editable = false;
    PageType = ListPart;
    SourceTable = "BET FN Receipt Book";

    layout
    {
        area(content)
        {
            field(Control5079213; Rec.GetFilters)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the Filters.';
                CaptionClass = Format(Rec.GetFilters);
                Editable = false;
                ShowCaption = false;
                Style = Unfavorable;
                StyleExpr = true;
            }
            repeater(Control5079212)
            {
                field(No; Rec."No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the No.';
                    Visible = false;
                }
                field(ReceiptDate; Rec."Receipt Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Receipt Date.';
                    StyleExpr = LineStyle_G;
                }
                field(SourceDocument2; Rec."Source Document")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Source Document.';
                }
                field(SourceDocumentNo; Rec."Source Document No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Source Document No.';
                }
                field(VendorCustomerNo; Rec."Vendor/Customer No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Vendor/Customer No.';
                }
                field(Name; Rec.Name)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Name.';
                }
                field(LocationCode; Rec."Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Location Code.';
                }
                field(Comment; Rec.Comment)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Comment.';
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(NewReceiptBook)
            {
                ApplicationArea = All;
                Caption = 'New Receipt Book';
                ToolTip = 'New Receipt Book.';
                Image = NewDocument;
                Promoted = true;
                PromotedCategory = New;
                PromotedIsBig = true;
                PromotedOnly = true;
                RunObject = Page "BET FN Receipt Book Card";
                RunPageMode = Create;
            }
            action(OpenReceiptBook)
            {
                ApplicationArea = All;
                Caption = 'Open Receipt Book';
                ToolTip = 'Open Receipt Book.';
                Image = Receipt;
                Promoted = true;
                PromotedCategory = Process;
                PromotedOnly = true;
                ShortCutKey = 'Ctrl+E';

                trigger OnAction()
                begin
                    ShowReceiptBook();
                end;
            }
            action(SourceDocument)
            {
                ApplicationArea = All;
                Caption = 'Source Document';
                ToolTip = 'Source Document.';
                Image = "Order";
                Promoted = true;
                PromotedCategory = Process;
                PromotedOnly = true;

                trigger OnAction()
                begin
                    ShowOrder();
                end;
            }
        }
    }

    var
        LineStyle_G: Text;

    procedure UpdateFilters(LocationCode_P: Code[10])
    begin
        Rec.FilterGroup(2);
        if LocationCode_P <> Rec.GetFilter("Location Code") then begin
            Rec.Reset();
            Rec.FilterGroup(2);
            Rec.SetFilter(Status, '<>%1', Rec.Status::Finished);
            Rec.SetFilter("Location Code", LocationCode_P);
        end;
        Rec.FilterGroup(0);

        CurrPage.Update(false);
    end;

    procedure ShowReceiptBook()
    var
        ReceiptBook_LT: Record "BET FN Receipt Book";
    begin
        if ReceiptBook_LT.Get(Rec."No.") then begin
            ReceiptBook_LT.FilterGroup(2);
            ReceiptBook_LT.SetRange("No.", Rec."No.");
            ReceiptBook_LT.FilterGroup(0);
            Page.RunModal(Page::"BET FN Receipt Book Card", ReceiptBook_LT);
        end;
    end;

    procedure ShowOrder()
    var
        PurchHeader_LT: Record "Purchase Header";
        SalesHeader_LT: Record "Sales Header";
        AdviceHeader_LT: Record "BET FN Advice Header";
    begin
        case Rec."Source Document" of
            Rec."Source Document"::"Purchase Order":
                if PurchHeader_LT.Get(PurchHeader_LT."Document Type"::Order, Rec."Source Document No.") then begin
                    PurchHeader_LT.FilterGroup(2);
                    PurchHeader_LT.SetRange("Document Type", PurchHeader_LT."Document Type"::Order);
                    PurchHeader_LT.SetRange("No.", Rec."Source Document No.");
                    PurchHeader_LT.FilterGroup(0);
                    Page.RunModal(Page::"Purchase Order", PurchHeader_LT);

                    exit;
                end;
            Rec."Source Document"::Advice:
                if AdviceHeader_LT.Get(Rec."Source Document No.") then begin
                    AdviceHeader_LT.FilterGroup(2);
                    AdviceHeader_LT.SetRange("No.", Rec."Source Document No.");
                    AdviceHeader_LT.FilterGroup(0);
                    Page.RunModal(Page::"BET FN Advice", AdviceHeader_LT);

                    exit;
                end;
            Rec."Source Document"::"Sales Return Order":
                if SalesHeader_LT.Get(PurchHeader_LT."Document Type"::Order, Rec."Source Document No.") then begin
                    SalesHeader_LT.FilterGroup(2);
                    SalesHeader_LT.SetRange("Document Type", SalesHeader_LT."Document Type"::"Return Order");
                    SalesHeader_LT.SetRange("No.", Rec."Source Document No.");
                    SalesHeader_LT.FilterGroup(0);
                    Page.RunModal(Page::"Sales Return Order", SalesHeader_LT);

                    exit;
                end;
        end;
    end;
}

