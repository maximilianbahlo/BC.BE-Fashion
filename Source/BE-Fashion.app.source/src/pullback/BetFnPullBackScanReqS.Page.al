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
        area(content)
        {
            repeater(Group)
            {
                field(DocumentNo; Rec."Document No.")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Document No..';
                }
                field(FromLocationCode; Rec."From Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the From Location Code.';
                }
                field(ToLocationCode; Rec."To Location Code")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the To Location Code.';
                }
                field("Shipped Quantity"; Rec."Shipped Quantity")
                {
                    ToolTip = 'Specifies the Shipped Quantity of the document.';
                }
                field(RequestCreatedUser; Rec."Request Created User")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Request Created User.';
                }
                field(RequestCreatedDate; Rec."Request Created Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Request Created Date.';
                }
                field(RequestCreatedTime; Rec."Request Created Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Request Created Time.';
                }
                field(RequestlistPrinted; Rec."Requestlist Printed")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Requestlist Printed.';
                }
                field(ScanStarted; Rec."Scan Started")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Scan Started.';
                }
                field(ScanStartedFromUser; Rec."Scan Started from User")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Scan Started from User.';
                }
                field(ScanStartedDate; Rec."Scan Started Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Scan Started Date.';
                }
                field(ScanStartedTime; Rec."Scan Started Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Scan Started Time.';
                }
                field(ScanFinished; Rec."Scan Finished")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Scan Finished.';
                }
                field(ScanFinishedFromUser; Rec."Scan Finished from User")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Scan Finished from User.';
                }
                field(ScanFinishedDate; Rec."Scan Finished Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Scan Finished Date.';
                }
                field(ScanFinishedTime; Rec."Scan Finished Time")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Scan Finished Time.';
                }
                field(DocumentFinished; Rec."Document Finished")
                {
                    Visible = false;
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Document Finished.';
                }
                field(QuantityCalculated; Rec."Quantity Calculated")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Quantity Calculated.';
                }
                field(QuantityPicked; Rec."Quantity Picked")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the Quantity Picked.';
                }
                field(InventoryQuantity; Rec."Inventory Quantity")
                {
                    ApplicationArea = All;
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
                ApplicationArea = All;
                Caption = 'Scan';
                ToolTip = 'Creates a new scan document.';
                Image = BarCode;
                Gesture = RightSwipe;
                Enabled = not Rec."Scan finished";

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
                ApplicationArea = All;
                Caption = 'Finish Pull Back Scan Request';
                ToolTip = 'Finish the Pull Back Scan Request';
                Image = Approval;
                Enabled = (Rec."Scan started") and (not Rec."Scan finished");

                trigger OnAction()
                var

                    BETFNPullBackMgt: Codeunit "BET FN Pull Back Mgt.";
                begin
                    BETFNPullBackMgt.FinishScan(Rec, true);
                end;
            }
        }
        area(reporting)
        {
            action(ScanRequestForLocation)
            {
                Caption = 'Scan Request for Location';
                Image = "Report";
                ApplicationArea = All;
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

