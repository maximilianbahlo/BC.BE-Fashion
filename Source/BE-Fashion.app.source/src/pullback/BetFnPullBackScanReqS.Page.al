/// <summary>
/// [pullback]
/// </summary>
page 5594107 "BET FN Pull Back Scan Req.s"
{
    Caption = 'Pull Back Scan Request List';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Pull Back Scan Request";
    SourceTableView = sorting("Document No.", "From Location Code");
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
                field(FromLocationCode; Rec."From Location Code")
                {
                    ToolTip = 'Specifies the From Location Code.';
                }
                field(ToLocationCode; Rec."To Location Code")
                {
                    ToolTip = 'Specifies the To Location Code.';
                }
                field("Shipped Quantity"; Rec."Shipped Quantity")
                {
                    ToolTip = 'Specifies the Shipped Quantity of the document.';
                }
                field(RequestCreatedUser; Rec."Request Created User")
                {
                    ToolTip = 'Specifies the Request Created User.';
                }
                field(RequestCreatedDate; Rec."Request Created Date")
                {
                    ToolTip = 'Specifies the Request Created Date.';
                }
                field(RequestCreatedTime; Rec."Request Created Time")
                {
                    ToolTip = 'Specifies the Request Created Time.';
                }
                field(RequestlistPrinted; Rec."Requestlist Printed")
                {
                    ToolTip = 'Specifies the Requestlist Printed.';
                }
                field(ScanStarted; Rec."Scan Started")
                {
                    ToolTip = 'Specifies the Scan Started.';
                }
                field(ScanStartedFromUser; Rec."Scan Started from User")
                {
                    ToolTip = 'Specifies the Scan Started from User.';
                }
                field(ScanStartedDate; Rec."Scan Started Date")
                {
                    ToolTip = 'Specifies the Scan Started Date.';
                }
                field(ScanStartedTime; Rec."Scan Started Time")
                {
                    ToolTip = 'Specifies the Scan Started Time.';
                }
                field(ScanFinished; Rec."Scan Finished")
                {
                    ToolTip = 'Specifies the Scan Finished.';
                }
                field(ScanFinishedFromUser; Rec."Scan Finished from User")
                {
                    ToolTip = 'Specifies the Scan Finished from User.';
                }
                field(ScanFinishedDate; Rec."Scan Finished Date")
                {
                    ToolTip = 'Specifies the Scan Finished Date.';
                }
                field(ScanFinishedTime; Rec."Scan Finished Time")
                {
                    ToolTip = 'Specifies the Scan Finished Time.';
                }
                field(DocumentFinished; Rec."Document Finished")
                {
                    Visible = false;
                    ToolTip = 'Specifies the Document Finished.';
                }
                field(QuantityCalculated; Rec."Quantity Calculated")
                {
                    ToolTip = 'Specifies the Quantity Calculated.';
                }
                field(QuantityPicked; Rec."Quantity Picked")
                {
                    ToolTip = 'Specifies the Quantity Picked.';
                }
                field(InventoryQuantity; Rec."Inventory Quantity")
                {
                    ToolTip = 'Specifies the Inventory Quantity.';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(StartScan)
            {
                Caption = 'Scan';
                ToolTip = 'Creates a new scan document.';
                Image = BarCode;
                Gesture = RightSwipe;
                Enabled = not Rec."Scan Finished";

                trigger OnAction()
                var
                    BETFNPullBackMgt: Codeunit "BET FN Pull Back Mgt.";
                begin
                    BETFNPullBackMgt.StartScan(Rec);
                    CurrPage.Close();
                end;
            }
            action("Finish Pull Back Scan Request")
            {
                Caption = 'Finish Pull Back Scan Request';
                ToolTip = 'Finish the Pull Back Scan Request';
                Image = Approval;
                Enabled = (Rec."Scan Started") and (not Rec."Scan Finished");

                trigger OnAction()
                var

                    BETFNPullBackMgt: Codeunit "BET FN Pull Back Mgt.";
                begin
                    BETFNPullBackMgt.FinishScan(Rec, true);
                end;
            }
        }
        area(Reporting)
        {
            action(ScanRequestForLocation)
            {
                Caption = 'Scan Request for Location';
                Image = "Report";
                ToolTip = 'Scan Request for Location.';

                trigger OnAction()
                var
                    PullBackScanRequest_LT: Record "BET FN Pull Back Scan Request";
                begin
                    Clear(PullBackScanRequest_LT);
                    CurrPage.SetSelectionFilter(PullBackScanRequest_LT);
                    Report.RunModal(Report::"BET FN Pull Back Scan Request", false, false, PullBackScanRequest_LT);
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

                actionref("BET FN Scan Document_Promoted"; StartScan)
                {
                }
                actionref("Finish Restacking Scan Request_Promoted"; "Finish Pull Back Scan Request")
                {
                }
            }
            group(Category_Report)
            {
                Caption = 'Reports';
                actionref(ScanRequestForLocation_Promoted; ScanRequestForLocation)
                {
                }
            }
        }
    }
}

