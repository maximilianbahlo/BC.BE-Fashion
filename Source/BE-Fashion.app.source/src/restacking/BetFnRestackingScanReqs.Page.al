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

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(DocumentNo; Rec."Document No.")
                {
                    Visible = false;
                    ToolTip = 'Specifies the Document No..';
                    ApplicationArea = All;
                }
                field(SubDocumentNo; Rec."Sub Document No.")
                {
                    ToolTip = 'Specifies the Sub Document No..';
                    ApplicationArea = All;
                }
                field(FromLocationCode; Rec."From Location Code")
                {
                    ToolTip = 'Specifies the From Location Code.';
                    ApplicationArea = All;
                }
                field(ToLocationCode; Rec."To Location Code")
                {
                    ToolTip = 'Specifies the To Location Code.';
                    ApplicationArea = All;
                }
                field(RequestCreatedUser; Rec."Request Created User")
                {
                    Visible = false;
                    ToolTip = 'Specifies the Request Created User.';
                    ApplicationArea = All;
                }
                field(RequestCreatedDate; Rec."Request Created Date")
                {
                    ToolTip = 'Specifies the Request Created Date.';
                    ApplicationArea = All;
                }
                field(RequestCreatedTime; Rec."Request Created Time")
                {
                    Visible = false;
                    ToolTip = 'Specifies the Request Created Time.';
                    ApplicationArea = All;
                }
                field(RequestlistPrinted; Rec."Requestlist Printed")
                {
                    ToolTip = 'Specifies the Requestlist Printed.';
                    ApplicationArea = All;
                }
                field(ScanStarted; Rec."Scan started")
                {
                    ToolTip = 'Specifies the Scan started.';
                    ApplicationArea = All;
                }
                field(ScanStartedFromUser; Rec."Scan started from User")
                {
                    Visible = false;
                    ToolTip = 'Specifies the Scan started from User.';
                    ApplicationArea = All;
                }
                field(ScanStartedDate; Rec."Scan started Date")
                {
                    ToolTip = 'Specifies the Scan started Date.';
                    ApplicationArea = All;
                }
                field(ScanStartedTime; Rec."Scan started Time")
                {
                    Visible = false;
                    ToolTip = 'Specifies the Scan started Time.';
                    ApplicationArea = All;
                }
                field(ScanFinished; Rec."Scan finished")
                {
                    ToolTip = 'Specifies the Scan finished.';
                    ApplicationArea = All;
                }
                field(ScanFinishedFromUser; Rec."Scan finished from User")
                {
                    Visible = false;
                    ToolTip = 'Specifies the Scan finished from User.';
                    ApplicationArea = All;
                }
                field(ScanFinishedDate; Rec."Scan finished Date")
                {
                    ToolTip = 'Specifies the Scan finished Date.';
                    ApplicationArea = All;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control5079201; Notes)
            {
                ApplicationArea = All;
            }
            systempart(Control5079200; Links)
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            action(ScanRequestForLocation)
            {
                Caption = 'Scan Request for Location';
                Image = "Report";
                ApplicationArea = All;
                ToolTip = 'Scan Request for Location.';

                trigger OnAction()
                var
                    RestackingScanRequest_LT: Record "BET FN Restacking Scan Request";
                begin
                    Clear(RestackingScanRequest_LT);
                    CurrPage.SetSelectionFilter(RestackingScanRequest_LT);
                    Report.RunModal(Report::"BET FN Restacking Scan Req.", false, false, RestackingScanRequest_LT);
                end;
            }

            action(OutboundQty)
            {
                Caption = 'Outbound Quantity';
                Image = Open;
                ApplicationArea = All;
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
                ApplicationArea = All;
                Caption = 'Start Transfer Scan';
                ToolTip = 'Start Transfer Scan';
                Image = TransferOrder;
                Visible = not Rec."Scan finished";

                trigger OnAction()
                var
                    BETFNRestackingMgt: Codeunit "BET FN Restacking Mgt.";
                begin
                    BETFNRestackingMgt.StartTransferScan(Rec);
                    CurrPage.Close();
                end;
            }
        }
        area(Promoted)
        {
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

            group(Category_Process)
            {
                Caption = 'Functions';

                actionref(StartScan_Promoted; StartScan)
                {
                }
            }
        }
    }

    trigger OnOpenPage()
    var
        WMSManagementFunctions_LC: Codeunit "BET FN WMS Mgt Functions";
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeOnOpenPage(Rec, IsHandled);
        if IsHandled then
            exit;
        Rec.SetFilter("From Location Code", WMSManagementFunctions_LC.GetLocationFilterFromWhseEmployee_FN(UserId()));
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeOnOpenPage(var BETFNRestackingScanRequest: Record "BET FN Restacking Scan Request"; var IsHandled: Boolean)
    begin
    end;
}

