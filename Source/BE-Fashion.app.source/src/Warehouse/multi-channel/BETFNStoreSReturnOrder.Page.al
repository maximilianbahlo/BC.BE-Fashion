/// <summary>
/// [multi-channel]
/// Modules: 
/// </summary>
page 5407596 "BET FN Store S. Return Order"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Store Sales Return Order';
    PageType = Document;
    RefreshOnActivate = true;
    SourceTable = "Sales Header";
    SourceTableView = where("Document Type" = filter("Return Order"));
    Extensible = true;
    Permissions = tabledata "General Ledger Setup" = r,
                      tabledata "Return Reason" = r,
                      tabledata "Sales Line" = r;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("Sell-to Customer Name"; Rec."Sell-to Customer Name")
                {
                    ApplicationArea = SalesReturnOrder;
                    Caption = 'Customer Name';
                    ShowMandatory = true;
                    ToolTip = 'Specifies the name of the customer.';

                    trigger OnValidate()
                    begin
                        Rec.SelltoCustomerNoOnAfterValidate(Rec, xRec);
                        CurrPage.Update();
                    end;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        exit(Rec.LookupSellToCustomerName(Text));
                    end;
                }
                field("BET FN Return Type"; Rec."BET FN Return Type")
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = '#38662 Pending - Replaced by enum: use "BET FN ReturnType" instead';
                    ObsoleteTag = '26.3';
                    Visible = false;
                }

                field("BET FN ReturnType"; Rec."BET FN ReturnType")
                {
                }
                field("Location Code"; Rec."Location Code")
                {
                    ShowMandatory = true;
                    Caption = 'Location Code';
                    ToolTip = 'Specifies the location the items will be returned to.';

                    trigger OnValidate()
                    var
                        SalesLine: Record "Sales Line";
                        HasLineErr: Label 'You cannot change the location code since there are lines already.';
                    begin
                        SalesLine.SetRange("Document Type", Rec."Document Type");
                        SalesLine.SetRange("Document No.", Rec."No.");
                        if not SalesLine.IsEmpty() then
                            Error(HasLineErr);
                    end;
                }
                field("Payment Method Code"; Rec."Payment Method Code")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies how to make payment, such as with bank transfer, cash, or check.';
                    Importance = Additional;
                    Visible = IsPaymentMethodCodeVisible;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = SalesReturnOrder;
                    StyleExpr = StatusStyleTxt;
                    ToolTip = 'Specifies whether the document is open, waiting to be approved, has been invoiced for prepayment, or has been released to the next stage of processing.';
                }
                group(Search_Options)
                {
                    Caption = 'Search Options';
                    field(PostedWhseShipmentNo; PostedWhseShipmentNo)
                    {
                        Caption = 'Posted Whse. Shipment No.';
                        ToolTip = 'Specifies the Posted Whse. Shipment No. to use when searching for posted lines to reverse. (optional)';
                    }
                    field(EANCode; EANCode)
                    {
                        Caption = 'EAN Code';
                        ToolTip = 'Specifies the EAN to use when searching for posted lines to reverse. (optional)';
                    }
                    field(ReturnReason; ReturnReason)
                    {
                        Caption = 'Return Reason';
                        ToolTip = 'Specifies the Return Reason to use for the return. (optional)';

                        trigger OnLookup(var Text: Text): Boolean
                        var
                            ReturnReasonRec: Record "Return Reason";
                        begin
                            ReturnReason := '';
                            ReturnReasonText := '';
                            ReturnReasonRec.Reset();
                            if Page.RunModal(0, ReturnReasonRec) = Action::LookupOK then begin
                                ReturnReason := ReturnReasonRec.Code;
                                ReturnReasonText := ReturnReasonRec.Description;
                            end;
                        end;

                        trigger OnValidate()
                        var
                            ReturnReasonRec: Record "Return Reason";
                        begin
                            ReturnReasonText := '';
                            if ReturnReason <> '' then begin
                                ReturnReasonRec.Get(ReturnReason);
                                ReturnReasonText := ReturnReasonRec.Description;
                            end;
                        end;
                    }
                    field("BET FN ReturnReasonText"; ReturnReasonText)
                    {
                        ToolTip = 'Specifies the Return Reason Description.';
                        Caption = 'Return Reason Description';
                        Editable = false;
                    }
                    field(ShowRevLine; ShowRevLinesOnly)
                    {
                        Caption = 'Show Reversible Lines Only';
                        ToolTip = 'Specifies if only lines with quantities that are available to be reversed are searched. For example, for an original quantity of 20, and a returned quantity of 15, the quantity that is available to be reversed is 5.';
                    }
                }
            }
            part(ReturnLines; "BET FN Store S. Ret. Order Sub")
            {
                Caption = 'Lines';
                SubPageLink = "Document No." = field("No.");
                UpdatePropagation = Both;
            }
        }
    }
    actions
    {
        area(Processing)
        {
            group(Preparation)
            {
                action(GetPostedDocumentLinesToReverse)
                {
                    Caption = 'Get Posted Document Lines to Reverse';
                    Enabled = (Rec."Sell-to Customer No." <> '');
                    Ellipsis = true;
                    Image = ReverseLines;
                    ShortcutKey = 'F8';
                    ToolTip = 'Copy one or more posted document lines to reverse the original sales order.';

                    trigger OnAction()
                    var
                        BETFNMultiChannelMgt: Codeunit "BET FN Multi-Channel Mgt.";
                    begin
                        if BETFNMultiChannelMgt.GetSalesShipmentLinesToReverse(Rec, PostedWhseShipmentNo, EANCode, ShowRevLinesOnly) then begin
                            BETFNMultiChannelMgt.ModifyStoreReturnAfterGettingLinesToReverse(Rec, ReturnReason);
                            Commit();
                            CurrPage.ReturnLines.Page.Update(false);
                        end;
                    end;
                }
            }
            group(ReleaseOpen)
            {
                Caption = 'Release';

                action(Release)
                {
                    Caption = 'Re&lease';
                    Image = ReleaseDoc;
                    ToolTip = 'Release the document to the next stage of processing. You must reopen the document before you can make changes to it.';

                    trigger OnAction()
                    var
                        ReleaseSalesDoc: Codeunit "Release Sales Document";
                    begin
                        if Rec.Status <> Rec.Status::Released then begin
                            ReleaseSalesDoc.PerformManualRelease(Rec);
                            Commit();
                        end;
                    end;
                }
                action(Reopen)
                {
                    Caption = 'Re&open';
                    Enabled = Rec.Status <> Rec.Status::Open;
                    Image = ReOpen;
                    ToolTip = 'Reopen the document to change it after it has been approved. Approved documents have the Released status and must be opened before they can be changed';

                    trigger OnAction()
                    var
                        ReleaseSalesDoc: Codeunit "Release Sales Document";
                    begin
                        ReleaseSalesDoc.PerformManualReopen(Rec);
                    end;
                }
            }
            group(Posting)
            {
                action(Finish)
                {
                    Caption = 'Finish Return';
                    Enabled = (Rec."Sell-to Customer No." <> '');
                    Ellipsis = true;
                    Image = PostPrint;
                    ShortcutKey = 'F9';
                    ToolTip = 'Finish the return process and optionally print the posted sales credit memo.';

                    trigger OnAction()
                    var
                        BETFNMultiChannelMgt: Codeunit "BET FN Multi-Channel Mgt.";
                    begin
                        if BETFNMultiChannelMgt.FinishStoreReturn(Rec) then
                            CurrPage.Close();
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';
                actionref(GetPostedDocumentLinesToReverse_Promoted; GetPostedDocumentLinesToReverse)
                {
                }
                actionref(Finish_Promoted; Finish)
                {
                }
            }
        }
    }

    trigger OnInit()
    begin
        ShowRevLinesOnly := true;
    end;

    trigger OnOpenPage()
    var
        GeneralLedgerSetup: Record "General Ledger Setup";
    begin
        IsPaymentMethodCodeVisible := not GeneralLedgerSetup."Hide Payment Method Code";
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    var
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";
        DefaultLocationCode: Code[10];
    begin
        //pre-fill location code (via global variable because of InitRecord function)
        DefaultLocationCode := BETFNHelpersGeneral.GetDefaultLocation(CopyStr(UserId(), 1, 50), true);
        LocationCode := DefaultLocationCode;
    end;

    trigger OnAfterGetCurrRecord()
    begin
        StatusStyleTxt := Rec.GetStatusStyleText();
    end;

    trigger OnAfterGetRecord()
    begin
        if (Rec."Location Code" = '') and (LocationCode <> '') then
            Rec.Validate("Location Code", LocationCode);

        if Rec."No." <> xRec."No." then
            ReturnReason := '';
    end;

    var
        IsPaymentMethodCodeVisible: Boolean;
        ShowRevLinesOnly: Boolean;
        LocationCode: Code[10];
        ReturnReason: Code[10];
        EANCode: Code[20];
        PostedWhseShipmentNo: Code[20];
        StatusStyleTxt: Text;
        ReturnReasonText: Text[100];
}
