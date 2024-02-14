/// <summary>
/// [restacking]
/// </summary>
page 5594122 "BET FN Restacking Scan Reqs."
{
    Caption = 'Restacking Scan Requests';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Restacking Scan Request";
    ApplicationArea = All;
    UsageCategory = None;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(DocumentNo; Rec."Document No.")
                {
                    ToolTip = 'Specifies the Document No..';
                }
                field(SubDocumentNo; Rec."Sub Document No.")
                {
                    Visible = false;
                    ToolTip = 'Specifies the Sub Document No..';
                }
                field(FromLocationCode; Rec."From Location Code")
                {
                    ToolTip = 'Specifies the From Location Code.';
                }
                field(ToLocationCode; Rec."To Location Code")
                {
                    ToolTip = 'Specifies the To Location Code.';
                }
                field(RequestCreatedUser; Rec."Request Created User")
                {
                    Visible = false;
                    Enabled = false;
                    ToolTip = 'Specifies the Request Created User.';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#28857 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
                field("Shipped Quantity"; Rec."Shipped Quantity")
                {
                    ToolTip = 'Specifies the Shipped Quantity of the document.';
                }
                field(RequestCreatedDate; Rec."Request Created Date")
                {
                    Visible = false;
                    Enabled = false;
                    ToolTip = 'Specifies the Request Created Date.';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#28857 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
                field(RequestCreatedTime; Rec."Request Created Time")
                {
                    Visible = false;
                    Enabled = false;
                    ToolTip = 'Specifies the Request Created Time.';
                    ObsoleteState = Pending;
                    ObsoleteReason = '#28857 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
                field(RequestlistPrinted; Rec."Requestlist Printed")
                {
                    ToolTip = 'Specifies the Requestlist Printed.';
                }
                field(ScanStarted; Rec."Scan started")
                {
                    ToolTip = 'Specifies the Scan started.';
                }
                field(ScanStartedFromUser; Rec."Scan started from User")
                {
                    Visible = false;
                    ToolTip = 'Specifies the Scan started from User.';
                }
                field(ScanStartedDate; Rec."Scan started Date")
                {
                    ToolTip = 'Specifies the Scan started Date.';
                }
                field(ScanStartedTime; Rec."Scan started Time")
                {
                    Visible = false;
                    ToolTip = 'Specifies the Scan started Time.';
                }
                field(ScanFinished; Rec."Scan finished")
                {
                    ToolTip = 'Specifies the Scan finished.';
                }
                field(ScanFinishedFromUser; Rec."Scan finished from User")
                {
                    Visible = false;
                    ToolTip = 'Specifies the Scan finished from User.';
                }
                field(ScanFinishedDate; Rec."Scan finished Date")
                {
                    ToolTip = 'Specifies the Scan finished Date.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control5079201; Notes)
            {
            }
            systempart(Control5079200; Links)
            {
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action(ScanRequestForLocation)
            {
                Caption = 'Scan Request for Location';
                Image = "Report";
                ToolTip = 'Scan Request for Location.';

                trigger OnAction()
                var
                    RestackingScanRequest_LT: Record "BET FN Restacking Scan Request";
                    BETFNRestackingScanReq: Report "BET FN Restacking Scan Req.";
                begin
                    Clear(RestackingScanRequest_LT);
                    CurrPage.SetSelectionFilter(RestackingScanRequest_LT);
                    BETFNRestackingScanReq.SetTableView(RestackingScanRequest_LT);
                    BETFNRestackingScanReq.SetPrintQty(true);
                    BETFNRestackingScanReq.UseRequestPage(false);
                    BETFNRestackingScanReq.RunModal();
                end;
            }

            action(OutboundQty)
            {
                Caption = 'Outbound Quantity';
                Image = Open;
                ToolTip = 'Outbound Quantity.';

                trigger OnAction()
                var
                    BETFNRestackingQtyStat: Page "BET FN Restacking Qty. Stat.";
                begin
                    Clear(BETFNRestackingQtyStat);
                    BETFNRestackingQtyStat.SetLocations(Rec."From Location Code", Rec."To Location Code");
                    BETFNRestackingQtyStat.SetParameter(Rec."Document No.", true);
                    BETFNRestackingQtyStat.RunModal();

                    if not Rec."Requestlist Printed" then begin
                        Rec."Requestlist Printed" := true;
                        Rec.Modify();
                    end;
                end;
            }
        }
        area(Processing)
        {
            action(StartScan)
            {
                Caption = 'Start Transfer Scan';
                ToolTip = 'Start Transfer Scan';
                Image = TransferOrder;
                Visible = false;
                ObsoleteState = Pending;
                ObsoleteTag = '22.1';
                ObsoleteReason = 'replaced by "BET FN Scan Document" action';

                trigger OnAction()
                var
                    BETFNRestackingMgt: Codeunit "BET FN Restacking Mgt.";
                begin
                    BETFNRestackingMgt.StartTransferScan(Rec);
                    CurrPage.Close();
                end;
            }
            action("BET FN Scan Document")
            {
                Caption = 'Scan';
                ToolTip = 'Creates a new scan document.';
                Image = BarCode;
                Gesture = RightSwipe;
                Enabled = not Rec."Scan finished";

                trigger OnAction()
                var
                    BETFNRestackingMgt: Codeunit "BET FN Restacking Mgt.";
                begin
                    BETFNRestackingMgt.StartTransferScan(Rec);
                    CurrPage.Close();
                end;
            }
            action("BET FN Scan Documents")
            {
                ObsoleteState = Pending;
                ObsoleteTag = '22.1';
                ObsoleteReason = '#26273 Pending removal - action will be removed in future updates.';
                Caption = 'Scan Documents';
                ToolTip = 'Show all scan documents for the current transfer order.';
                Visible = false;
                Image = ShowList;
                Enabled = (Rec."Scan started") and (not Rec."Scan finished");

                trigger OnAction()
                var
                    BETFNScanCheckHeader: Record "BET FN Scan Check Header";
                    TransferHeader: Record "Transfer Header";
                    BETFNScanCheckList: Page "BET FN Scan Check List";
                begin
                    TransferHeader.Reset();
                    TransferHeader.SetRange("BET FN Source Type", Database::"BET FN Restacking Scan Request");
                    TransferHeader.SetRange("BET FN Source No", Rec."Document No.");
                    TransferHeader.SetRange("BET FN Source Subtype", 0);
                    TransferHeader.SetRange("Transfer-from Code", Rec."From Location Code");
                    TransferHeader.SetRange("Transfer-to Code", Rec."To Location Code");
                    TransferHeader.FindFirst();

                    BETFNScanCheckHeader.Reset();
                    BETFNScanCheckHeader.SetRange("Source No.", TransferHeader."No.");
                    BETFNScanCheckList.SetTableView(BETFNScanCheckHeader);
                    BETFNScanCheckList.Run();
                end;
            }
            action("Finish Restacking Scan Request")
            {
                Caption = 'Finish Restacking Scan Request';
                ToolTip = 'Finish the Restacking Scan Request';
                Image = Approval;
                Enabled = (Rec."Scan started") and (not Rec."Scan finished");

                trigger OnAction()
                var
                    BETFNRestackingMgt: Codeunit "BET FN Restacking Mgt.";
                begin
                    BETFNRestackingMgt.FinishScan(Rec, true);
                end;
            }
        }
        area(Promoted)
        {
            group(Scanning)
            {
                Caption = 'Scanning';
                Image = BarCode;
                ShowAs = SplitButton;
                actionref("BET FN Scan Document_Promoted"; "BET FN Scan Document")
                {
                }
                actionref("Finish Restacking Scan Request_Promoted"; "Finish Restacking Scan Request")
                {
                }
#pragma warning disable AL0432
                actionref(StartScan_Promoted; StartScan)
                {
                    ObsoleteState = Pending;
                    ObsoleteTag = '22.1';
                    ObsoleteReason = 'replaced by "BET FN Scan Document_Promoted" actionref';
                }
                actionref("BET FN Scan Documents_Promoted"; "BET FN Scan Documents")
                {
                }
#pragma warning restore AL0432
            }
            group(Category_Report)
            {
                Caption = 'Reports';

                actionref(ScanRequestForLocation_Promoted; ScanRequestForLocation)
                {
                }
                actionref(OutboundQty_Promoted; OutboundQty)
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    var
        BETFNHelpersGeneral: Codeunit "BET FN Helpers General";
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeOnOpenPage(Rec, IsHandled);
        if IsHandled then
            exit;
        Rec.SetFilter("From Location Code", BETFNHelpersGeneral.GetDefaultLocation(CopyStr(UserId(), 1, 50), false));
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeOnOpenPage(var BETFNRestackingScanRequest: Record "BET FN Restacking Scan Request"; var IsHandled: Boolean)
    begin
    end;
}

