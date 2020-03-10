page 5407710 "Receipt Differences"
{
    // beterna CLI 07.12.18 Upgrade BC 130 CU1 - Codeunit 1 ersetzt durch Codeunit 41

    Caption = 'Receipt Differences';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Worksheet;
    SourceTable = "Receipt Difference Buffer";
    UsageCategory = Tasks;
    SourceTableTemporary = true;

    layout
    {
        area(content)
        {
            group("Filter")
            {
                Caption = 'Filter';
                field(OrderFilter; RcptDiffBufferFilter_GT."Order No. Filter")
                {
                    Caption = 'Order Filter';
                    TableRelation = "Purchase Header"."No." WHERE("Document Type" = CONST(Order));

                    trigger OnValidate()
                    begin
                        SetFlowFilters(FieldNo("Order No. Filter"), RcptDiffBufferFilter_GT."Order No. Filter");
                    end;
                }
                field(BuyFromFilter; RcptDiffBufferFilter_GT."Buy-from Vendor No. Filter")
                {
                    Caption = 'Buy-from Vendor No. Filter';
                    TableRelation = Vendor;

                    trigger OnValidate()
                    begin
                        SetFlowFilters(FieldNo("Buy-from Vendor No. Filter"), RcptDiffBufferFilter_GT."Buy-from Vendor No. Filter");
                    end;
                }
                field(PayToFilter; RcptDiffBufferFilter_GT."Pay-to Vendor No. Filter")
                {
                    Caption = 'Pay-to Vendor No. Filter';
                    TableRelation = Vendor;

                    trigger OnValidate()
                    begin
                        SetFlowFilters(FieldNo("Pay-to Vendor No. Filter"), RcptDiffBufferFilter_GT."Pay-to Vendor No. Filter");
                    end;
                }
                field(ItemFilter; RcptDiffBufferFilter_GT."Item No. Filter")
                {
                    Caption = 'Item Filter';
                    TableRelation = Item;

                    trigger OnValidate()
                    begin
                        SetFlowFilters(FieldNo("Item No. Filter"), RcptDiffBufferFilter_GT."Item No. Filter");
                    end;
                }
                field(DateFilter; RcptDiffBufferFilter_GT."Date Filter")
                {
                    Caption = 'Date Filter';

                    trigger OnValidate()
                    begin
                        FilterTokens_GC.MakeDateFilter(RcptDiffBufferFilter_GT."Date Filter");
                        SetFlowFilters(FieldNo("Date Filter"), RcptDiffBufferFilter_GT."Date Filter");
                    end;
                }
                field(ShowFinished; ShowFinished_G)
                {
                    Caption = 'Show finished Differences';
                }
            }
            repeater(Lines)
            {
                Caption = 'Lines';
                IndentationColumn = Indentation;
                ShowAsTree = true;
                field("Order No."; "Order No.")
                {
                    Editable = false;
                    Style = Strong;
                    StyleExpr = FontBold_G;
                }
                field("Whse. Receipt Date"; "Whse. Receipt Date")
                {
                }
                field("Buy-From Vendor No."; "Buy-From Vendor No.")
                {
                    Editable = false;
                    Style = Strong;
                    StyleExpr = FontBold_G;
                }
                field("Buy-From Vendor Name"; "Buy-From Vendor Name")
                {
                }
                field("Pay-To Vendor No."; "Pay-To Vendor No.")
                {
                    Editable = false;
                    Style = Strong;
                    StyleExpr = FontBold_G;
                }
                field("Pay-To Vendor Name"; "Pay-To Vendor Name")
                {
                }
                field("Item No."; "Item No.")
                {
                    Editable = false;
                }
                field("Item No. 2"; Item_GT."No. 2")
                {
                    Caption = 'Item No. 2';
                    Editable = false;
                }
                field("Item Description"; "Item Description")
                {
                    Editable = false;
                }
                field(Colour; Colour)
                {
                    Editable = false;
                }
                field("Colour Description"; "Colour Description")
                {
                    Editable = false;
                }
                field("Size Run"; "Size Run")
                {
                    Editable = false;
                }
                field(Size; Size)
                {
                    Editable = FALSE;
                }
                field("Qty. Overshipment"; "Qty. Overshipment")
                {
                    BlankZero = true;
                    Editable = false;
                    Style = Strong;
                    StyleExpr = FontBold_G;
                }
                field("Qty. Undershipment"; "Qty. Undershipment")
                {
                    BlankZero = true;
                    Editable = false;
                    Style = Strong;
                    StyleExpr = FontBold_G;
                }
                field("Total Difference"; "Total Difference")
                {
                    Editable = false;
                    Style = Strong;
                    StyleExpr = FontBold_G;
                }
                field("Total Amount"; "Total Amount")
                {
                    Editable = false;
                    Style = Strong;
                    StyleExpr = FontBold_G;
                }
                field("Total Amount (LCY)"; "Total Amount (LCY)")
                {
                    Editable = false;
                }
                field("Cost Amount (Actual)"; "Cost Amount (Actual)")
                {
                    Editable = false;
                }
                field("Item Ledger Entry No."; "Item Ledger Entry No.")
                {
                    BlankZero = true;
                    Editable = false;
                    Visible = false;
                }
                field(Invoiced; Invoiced)
                {
                    HideValue = InvoicedHide_G;
                    StyleExpr = InvoicedStyle_G;
                }
                field("Create Cr. Memo"; "Create Cr. Memo")
                {

                    trigger OnValidate()
                    var
                        xInvoiced_L: Boolean;
                        NotInvoicedLinesInOrderErr: Label 'There are not-invoiced Lines in the order. A Credit Memo is only possible for invoiced Lines.';
                    begin
                        if "Create Cr. Memo" <> xRec."Create Cr. Memo" then begin
                            TestField("Cr. Memo Created", false);
                            TestField(Finished, false);

                            if "Item No." <> '' then begin
                                CalcFields(Invoiced);
                                TestField(Invoiced, true);
                            end;

                            if "Item No." = '' then begin
                                RcptDiffBuffer_GTT.Reset();
                                RcptDiffBuffer_GTT.SetRange("Order No.", "Order No.");
                                RcptDiffBuffer_GTT.SetFilter("Entry No.", '<>%1', "Entry No.");
                                RcptDiffBuffer_GTT.SetRange("Cr. Memo Created", false);
                                RcptDiffBuffer_GTT.SetRange(Finished, false);
                                if RcptDiffBuffer_GTT.Find('-') then begin
                                    RcptDiffBuffer_GTT.CalcFields(Invoiced);
                                    xInvoiced_L := RcptDiffBuffer_GTT.Invoiced;
                                    repeat
                                        RcptDiffBuffer_GTT.CalcFields(Invoiced);
                                        if RcptDiffBuffer_GTT.Invoiced then begin
                                            RcptDiffBuffer_GTT."Create Cr. Memo" := "Create Cr. Memo";
                                            RcptDiffBuffer_GTT.Modify();
                                        end;

                                        if xInvoiced_L <> RcptDiffBuffer_GTT.Invoiced then begin
                                            RcptDiffBuffer_GTT.ModifyAll("Create Cr. Memo", false);
                                            Error(NotInvoicedLinesInOrderErr);
                                        end;
                                        xInvoiced_L := RcptDiffBuffer_GTT.Invoiced;
                                    until RcptDiffBuffer_GTT.Next() = 0;
                                end;
                            end;
                        end;
                    end;
                }
                field("Cr. Memo Created"; "Cr. Memo Created")
                {
                    Editable = false;
                }
                field(Finished; Finished)
                {

                    trigger OnValidate()
                    var
                        RcptDifference_LT: Record "Receipt Differences";
                    begin
                        if Finished <> xRec.Finished then begin
                            TestField("Create Cr. Memo", false);

                            if RcptDifference_LT.Get("Diff. Entry No.") then
                                RcptDifference_LT.TestField(Finished, false);

                            if "Item No." = '' then begin
                                RcptDiffBuffer_GTT.Reset();
                                RcptDiffBuffer_GTT.SetRange("Order No.", "Order No.");
                                RcptDiffBuffer_GTT.SetFilter("Entry No.", '<>%1', "Entry No.");
                                RcptDiffBuffer_GTT.SetRange("Create Cr. Memo", false);
                                if RcptDiffBuffer_GTT.Find('-') then
                                    repeat
                                        RcptDifference_LT.Get(RcptDiffBuffer_GTT."Diff. Entry No.");
                                        if not RcptDifference_LT.Finished then begin
                                            RcptDiffBuffer_GTT.Finished := Finished;
                                            RcptDiffBuffer_GTT.Modify();
                                        end;
                                    until RcptDiffBuffer_GTT.Next() = 0;
                            end;
                        end;
                    end;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Get Receipt Differences")
            {
                Caption = 'Get Receipt Differences';
                Image = CalculateLines;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    CallTempTableCreation();
                end;
            }
            action("Create Credit Memo")
            {
                Caption = 'Create Credit Memo';
                Ellipsis = true;
                Image = CreateCreditMemo;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    FinishMarkedLinesQst: Label 'Do you really want to finish the marked lines?';
                begin
                    if not Confirm(FinishMarkedLinesQst, false) then
                        exit;

                    CreateCreditMemoFromRcptDiff(Rec);
                    Reset();
                    CallTempTableCreation();
                end;
            }
        }
        area(navigation)
        {
            action("Credit Memos")
            {
                Caption = 'Credit Memos';
                Image = CreditMemo;
                RunObject = Page "Purchase Credit Memos";
                RunPageView = WHERE("Source Type" = CONST(5407690));
            }
            action("Pstd Purch. Credit Memos")
            {
                Caption = 'Pstd Purch. Credit Memos';
                Image = CreditMemo;
                RunObject = Page "Posted Purchase Credit Memos";
                RunPageView = WHERE("Source Type" = CONST(5407690));
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        ControlOnFormat();
        if Item_GT.Get("Item No.") then;
    end;

    var
        RcptDiffBuffer_GTT: Record "Receipt Difference Buffer" temporary;
        RcptDiffBufferFilter_GT: Record "Receipt Difference Buffer";
        Item_GT: Record Item;
        FilterTokens_GC: Codeunit "Filter Tokens";
        ShowFinished_G: Boolean;
        FontBold_G: Boolean;
        InvoicedStyle_G: Text;
        InvoicedHide_G: Boolean;

    [Scope('OnPrem')]
    procedure ControlOnFormat()
    begin
        FontBold_G := Indentation = 0;
        CalcFields(Invoiced);
        if Invoiced then
            InvoicedStyle_G := 'Favorable'
        else
            InvoicedStyle_G := 'Unfavorable';
        InvoicedHide_G := "Item No." = '';
    end;

    [Scope('OnPrem')]
    procedure CallTempTableCreation()
    begin
        SetShowFinished(ShowFinished_G);
        FillTempTable(Rec);
        RcptDiffBuffer_GTT.Copy(Rec, true);

        CurrPage.Update(false);
    end;

    [Scope('OnPrem')]
    procedure SetFlowFilters(FieldNo_P: Integer; FilterText_P: Text)
    var
        RecRef_LRR: RecordRef;
        FieldRef_LFR: FieldRef;
    begin
        RecRef_LRR.GetTable(Rec);
        FieldRef_LFR := RecRef_LRR.Field(FieldNo_P);
        FieldRef_LFR.SetFilter(FilterText_P);
        RecRef_LRR.SetTable(Rec);
    end;
}

