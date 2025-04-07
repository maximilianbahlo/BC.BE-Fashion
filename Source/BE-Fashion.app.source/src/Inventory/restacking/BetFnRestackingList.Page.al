/// <summary>
/// [restacking]
/// </summary>
page 5594112 "BET FN Restacking List"
{
    Caption = 'Restackings';
    CardPageId = "BET FN Restacking";
    Editable = false;
    PageType = List;
    SourceTable = "BET FN Restacking Header";
    UsageCategory = Lists;
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(No; Rec."No.")
                {
                }
                field(Status; Rec.Status)
                {
                }
                field(PurchaserCode; Rec."Purchaser Code")
                {
                    Editable = false;
                }
                field(Description; Rec.Description)
                {
                }
                field(NoOfFromLocations; Rec."No. of From Locations")
                {
                }
                field(NoOfToLocations; Rec."No. of To-Locations")
                {
                }
                field(NoOfItemColours; Rec."No. of Item Colours")
                {
                }
                field(NoOfLocScanNotStarted; Rec."No. of Loc. Scan not started")
                {
                }
                field(NoOfLocScanStartNotFin; Rec."No. of Loc. Scan startNot fin")
                {
                }
                field(NoOfLocScanFinished; Rec."No. of Loc. Scan finished")
                {
                }
                field("No. of Loc. Scan finished Ratio"; RestackingMgt_GC.CalcFinishedPercent(Rec))
                {
                    Caption = 'No. of Loc. Scan finished';
                    Enabled = false;
                    ExtendedDatatype = Ratio;
                    ToolTip = 'Specifies the No. of Loc. Scan finished.';
                }
                field(CreatedDate; Rec."Created Date")
                {
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
                field(CreatedTime; Rec."Created Time")
                {
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
                field(CreatedByUser; Rec."Created by user")
                {
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
                    ObsoleteTag = '23.1';
                }
                field("No Item and Quantity Check"; Rec."No Item and Quantity Check")
                {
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
        area(Reporting)
        {
            action(ScanRequestForLocation)
            {
                Caption = 'Scan Request for Location';
                Image = "Report";
                ToolTip = 'Scan Request for Location.';

                trigger OnAction()
                var
                    RestackingScanRequest_LT: Record "BET FN Restacking Scan Request";
                    RestackingPrintScanRequest_LR: Report "BET FN Restacking Scan Req.";
                begin
                    Rec.TestField(Status, Rec.Status::Released);
                    Clear(RestackingScanRequest_LT);
                    Clear(RestackingPrintScanRequest_LR);
                    RestackingScanRequest_LT.SetRange("Document No.", Rec."No.");
                    RestackingPrintScanRequest_LR.SetTableView(RestackingScanRequest_LT);
                    RestackingPrintScanRequest_LR.SetPrintQty(true);
                    RestackingPrintScanRequest_LR.UseRequestPage(false);
                    RestackingPrintScanRequest_LR.RunModal();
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
            }
        }
    }

    trigger OnOpenPage()
    begin
        // [licensing]
        CheckLicence();
    end;

    /// <summary>
    /// Check if BE-terna Fashion is licensed.
    /// </summary>
    local procedure CheckLicence(): Boolean;
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();
    end;

    var
        RestackingMgt_GC: Codeunit "BET FN Restacking Mgt.";
}

