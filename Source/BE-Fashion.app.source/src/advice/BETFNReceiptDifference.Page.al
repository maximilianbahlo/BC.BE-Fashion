/// <summary>
/// [advice]
/// Modules: 
/// </summary>
page 5407710 "BET FN Receipt Difference"
{
    // beterna CLI 07.12.18 Upgrade BC 130 CU1 - Codeunit 1 ersetzt durch Codeunit 41

    ApplicationArea = All;
    Caption = 'Receipt Differences';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = Worksheet;
    SourceTable = "BET FN Receipt Difference Buf";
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
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Filter.';
                    Caption = 'Order Filter';
                    TableRelation = "Purchase Header"."No." where("Document Type" = const(Order));

                    trigger OnValidate()
                    begin
                        SetFlowFilters(Rec.FieldNo("Order No. Filter"), RcptDiffBufferFilter_GT."Order No. Filter");
                    end;
                }
                field(BuyFromFilter; RcptDiffBufferFilter_GT."Buy-from Vendor No. Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Buy-from Vendor No. Filter.';
                    Caption = 'Buy-from Vendor No. Filter';
                    TableRelation = Vendor;

                    trigger OnValidate()
                    begin
                        SetFlowFilters(Rec.FieldNo("Buy-from Vendor No. Filter"), RcptDiffBufferFilter_GT."Buy-from Vendor No. Filter");
                    end;
                }
                field(PayToFilter; RcptDiffBufferFilter_GT."Pay-to Vendor No. Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Pay-to Vendor No. Filter.';
                    Caption = 'Pay-to Vendor No. Filter';
                    TableRelation = Vendor;

                    trigger OnValidate()
                    begin
                        SetFlowFilters(Rec.FieldNo("Pay-to Vendor No. Filter"), RcptDiffBufferFilter_GT."Pay-to Vendor No. Filter");
                    end;
                }
                field(ItemFilter; RcptDiffBufferFilter_GT."Item No. Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Filter.';
                    Caption = 'Item Filter';
                    TableRelation = Item;

                    trigger OnValidate()
                    begin
                        SetFlowFilters(Rec.FieldNo("Item No. Filter"), RcptDiffBufferFilter_GT."Item No. Filter");
                    end;
                }
                field(PostingDate; PostingDateInput)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchase Credit Memo Posting Date.';
                    Caption = 'Posting Date';


                }
                field(DateFilter; RcptDiffBufferFilter_GT."Date Filter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Date Filter.';
                    Caption = 'Date Filter';

                    trigger OnValidate()
                    begin
                        FilterTokens_GC.MakeDateFilter(RcptDiffBufferFilter_GT."Date Filter");
                        SetFlowFilters(Rec.FieldNo("Date Filter"), RcptDiffBufferFilter_GT."Date Filter");
                    end;
                }
                field(ShowFinished; ShowFinished_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if finished differences are shown.';
                    Caption = 'Show finished Differences';
                }
            }
            repeater(Lines)
            {
                Caption = 'Lines';
                IndentationColumn = Rec.Indentation;
                ShowAsTree = true;
                field("Order No."; Rec."Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order No.';
                    Editable = false;
                    Style = Strong;
                    StyleExpr = FontBold_G;
                }
                field("Whse. Receipt Date"; Rec."Whse. Receipt Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Whse. Receipt Date.';
                }
                field("Buy-From Vendor No."; Rec."Buy-From Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Buy-From Vendor No.';
                    Editable = false;
                    Style = Strong;
                    StyleExpr = FontBold_G;
                }
                field("Buy-From Vendor Name"; Rec."Buy-From Vendor Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Buy-From Vendor Name.';
                }
                field("Pay-To Vendor No."; Rec."Pay-To Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Pay-to Vendor No.';
                    Editable = false;
                    Style = Strong;
                    StyleExpr = FontBold_G;
                }
                field("Pay-To Vendor Name"; Rec."Pay-To Vendor Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Pay-to Vendor Name.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Editable = false;
                }
                field("Item No. 2"; Item_GT."No. 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. 2.';
                    Caption = 'Item No. 2';
                    Editable = false;
                }
                field("Item Description"; Rec."Item Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Description.';
                    Editable = false;
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                    Editable = false;
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                    Editable = false;
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                    Editable = false;
                }
                field(Size; Rec.Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                    Editable = false;
                }
                field("Qty. Overshipment"; Rec."Qty. Overshipment")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the overshipment quantity.';
                    BlankZero = true;
                    Editable = false;
                    Style = Strong;
                    StyleExpr = FontBold_G;
                }
                field("Qty. Undershipment"; Rec."Qty. Undershipment")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the undershipment quantity.';
                    BlankZero = true;
                    Editable = false;
                    Style = Strong;
                    StyleExpr = FontBold_G;
                }
                field("Total Difference"; Rec."Total Difference")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Difference.';
                    Editable = false;
                    Style = Strong;
                    StyleExpr = FontBold_G;
                }
                field("Total Amount"; Rec."Total Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Amount.';
                    Editable = false;
                    Style = Strong;
                    StyleExpr = FontBold_G;
                }
                field("Total Amount (LCY)"; Rec."Total Amount (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Amount (LCY).';
                    Editable = false;
                }
                field("Cost Amount (Actual)"; Rec."Cost Amount (Actual)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cost Amount (Actual).';
                    Editable = false;
                }
                field("Item Ledger Entry No."; Rec."Item Ledger Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Ledger Entry No.';
                    BlankZero = true;
                    Editable = false;
                    Visible = false;
                }
                field(Invoiced; Rec.Invoiced)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the position is invoiced.';
                    HideValue = InvoicedHide_G;
                    StyleExpr = InvoicedStyle_G;
                }
                field("Create Cr. Memo"; Rec."Create Cr. Memo")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a Credit Memo will be created.';

                    trigger OnValidate()
                    var
                        xInvoiced_L: Boolean;
                        NotInvoicedLinesInOrderErr: Label 'There are not-invoiced Lines in the order. A Credit Memo is only possible for invoiced Lines.';
                    begin
                        if Rec."Create Cr. Memo" <> xRec."Create Cr. Memo" then begin
                            Rec.TestField("Cr. Memo Created", false);
                            Rec.TestField(Finished, false);

                            if Rec."Item No." <> '' then begin
                                Rec.CalcFields(Invoiced);
                                Rec.TestField(Invoiced, true);
                            end;

                            if Rec."Item No." = '' then begin
                                TempRcptDiffBuffer_GTT.Reset();
                                TempRcptDiffBuffer_GTT.SetRange("Order No.", Rec."Order No.");
                                TempRcptDiffBuffer_GTT.SetFilter("Entry No.", '<>%1', Rec."Entry No.");
                                TempRcptDiffBuffer_GTT.SetRange("Cr. Memo Created", false);
                                TempRcptDiffBuffer_GTT.SetRange(Finished, false);
                                if TempRcptDiffBuffer_GTT.Find('-') then begin
                                    TempRcptDiffBuffer_GTT.CalcFields(Invoiced);
                                    xInvoiced_L := TempRcptDiffBuffer_GTT.Invoiced;
                                    repeat
                                        TempRcptDiffBuffer_GTT.CalcFields(Invoiced);
                                        if TempRcptDiffBuffer_GTT.Invoiced then begin
                                            TempRcptDiffBuffer_GTT."Create Cr. Memo" := Rec."Create Cr. Memo";
                                            TempRcptDiffBuffer_GTT.Modify();
                                        end;

                                        if xInvoiced_L <> TempRcptDiffBuffer_GTT.Invoiced then begin
                                            TempRcptDiffBuffer_GTT.ModifyAll("Create Cr. Memo", false);
                                            Error(NotInvoicedLinesInOrderErr);
                                        end;
                                        xInvoiced_L := TempRcptDiffBuffer_GTT.Invoiced;
                                    until TempRcptDiffBuffer_GTT.Next() = 0;
                                end;
                            end;
                        end;
                    end;
                }
                field("Cr. Memo Created"; Rec."Cr. Memo Created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a Credit Memo is created.';
                    Editable = false;
                }
                field(Finished; Rec.Finished)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the process is finished.';

                    trigger OnValidate()
                    var
                        RcptDifference_LT: Record "BET FN Receipt Difference";
                    begin
                        if Rec.Finished <> xRec.Finished then begin
                            Rec.TestField("Create Cr. Memo", false);

                            if RcptDifference_LT.Get(Rec."Diff. Entry No.") then
                                RcptDifference_LT.TestField(Finished, false);

                            if Rec."Item No." = '' then begin
                                TempRcptDiffBuffer_GTT.Reset();
                                TempRcptDiffBuffer_GTT.SetRange("Order No.", Rec."Order No.");
                                TempRcptDiffBuffer_GTT.SetFilter("Entry No.", '<>%1', Rec."Entry No.");
                                TempRcptDiffBuffer_GTT.SetRange("Create Cr. Memo", false);
                                if TempRcptDiffBuffer_GTT.Find('-') then
                                    repeat
                                        RcptDifference_LT.Get(TempRcptDiffBuffer_GTT."Diff. Entry No.");
                                        if not RcptDifference_LT.Finished then begin
                                            TempRcptDiffBuffer_GTT.Finished := Rec.Finished;
                                            TempRcptDiffBuffer_GTT.Modify();
                                        end;
                                    until TempRcptDiffBuffer_GTT.Next() = 0;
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
                ApplicationArea = All;
                Caption = 'Get Receipt Differences';
                Tooltip = 'Get Receipt Differences';
                Image = CalculateLines;

                trigger OnAction()
                begin
                    CallTempTableCreation();
                end;
            }
            action("Create Credit Memo")
            {
                ApplicationArea = All;
                Caption = 'Create Credit Memo';
                Tooltip = 'Create Credit Memo';
                Ellipsis = true;
                Image = CreateCreditMemo;

                trigger OnAction()
                var
                    FinishMarkedLinesQst: Label 'Do you really want to finish the marked lines?';
                begin
                    if not Confirm(FinishMarkedLinesQst, false) then
                        exit;

                    Rec.CreateCreditMemoFromRcptDiff(Rec, PostingDateInput);
                    Rec.Reset();
                    CallTempTableCreation();
                end;
            }
        }
        area(navigation)
        {
            action("Credit Memos")
            {
                ApplicationArea = All;
                Caption = 'Credit Memos';
                Tooltip = 'Credit Memos';
                Image = CreditMemo;
                RunObject = Page "Purchase Credit Memos";
                RunPageView = where("BET FN Source Type" = const(5407690));
            }
            action("Pstd Purch. Credit Memos")
            {
                ApplicationArea = All;
                Caption = 'Pstd Purch. Credit Memos';
                Tooltip = 'Pstd Purch. Credit Memos';
                Image = CreditMemo;
                RunObject = Page "Posted Purchase Credit Memos";
                RunPageView = where("BET FN Source Type" = const(5407690));
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Get Receipt Differences_Promoted"; "Get Receipt Differences")
                {
                }
                actionref("Create Credit Memo_Promoted"; "Create Credit Memo")
                {
                }
            }
        }
    }
    var
        PostingDateInput: Date;

    trigger OnAfterGetRecord()
    begin
        ControlOnFormat();
        if Item_GT.Get(Rec."Item No.") then;
    end;

    trigger OnOpenPage()
    begin
        PostingDateInput := WorkDate();
    end;

    var
        TempRcptDiffBuffer_GTT: Record "BET FN Receipt Difference Buf" temporary;
        RcptDiffBufferFilter_GT: Record "BET FN Receipt Difference Buf";
        Item_GT: Record Item;
        FilterTokens_GC: Codeunit "Filter Tokens";
        ShowFinished_G: Boolean;
        FontBold_G: Boolean;
        InvoicedStyle_G: Text;
        InvoicedHide_G: Boolean;

    procedure ControlOnFormat()
    begin
        FontBold_G := Rec.Indentation = 0;
        Rec.CalcFields(Invoiced);
        if Rec.Invoiced then
            InvoicedStyle_G := 'Favorable'
        else
            InvoicedStyle_G := 'Unfavorable';
        InvoicedHide_G := Rec."Item No." = '';
    end;

    procedure CallTempTableCreation()
    begin
        Rec.SetShowFinished(ShowFinished_G);
        Rec.FillTempTable(Rec);
        TempRcptDiffBuffer_GTT.Copy(Rec, true);

        CurrPage.Update(false);
    end;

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

