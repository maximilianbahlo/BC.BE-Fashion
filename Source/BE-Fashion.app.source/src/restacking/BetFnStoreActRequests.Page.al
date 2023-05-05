/// <summary>
/// [restacking]
/// </summary>
page 5594125 "BET FN Store Act. Requests"
{
    Caption = 'Store Activities';
    PageType = CardPart;
    SourceTable = "BET FN Sales Area Mgt Cue";

    layout
    {
        area(content)
        {
            group(Control62511)
            {
                ShowCaption = false;

                cuegroup(PullBacks)
                {
                    Caption = 'Pull Backs';
                    field(NoOfLocScanNotStarted; Rec."No. of Loc. Scan not started")
                    {
                        Caption = 'Loc. Scan not started';
                        DrillDownPageId = "BET FN Pull Back Scan Req.s";
                        LookupPageId = "BET FN Pull Back Scan Req.s";
                        ToolTip = 'Specifies the Loc. Scan not started.';
                        ApplicationArea = All;
                    }
                    field(NoOfLocScanStartnotFin; Rec."No. of Loc. Scan startnot fin")
                    {
                        Caption = 'Loc. Scan started and not finished';
                        DrillDownPageId = "BET FN Pull Back Scan Req.s";
                        LookupPageId = "BET FN Pull Back Scan Req.s";
                        ToolTip = 'Specifies the Loc. Scan started and not finished.';
                        ApplicationArea = All;
                    }
                    field(NoOfLocScanFinished; Rec."No. of Loc. Scan finished")
                    {
                        Caption = 'Loc. Scan finished';
                        DrillDownPageId = "BET FN Pull Back Scan Req.s";
                        LookupPageId = "BET FN Pull Back Scan Req.s";
                        ToolTip = 'Specifies the Loc. Scan finished.';
                        ApplicationArea = All;
                    }
                }
                cuegroup(PullBackActions)
                {
                    Caption = 'Actions';

                    actions
                    {
                        action(PrintOpenPullBackDocuments)
                        {
                            Caption = 'Print open Pull Back Documents';
                            Image = TileReport;
                            ApplicationArea = All;
                            ToolTip = 'Print open Pull Back Documents.';

                            trigger OnAction()
                            var
                                PullBackScanRequest_LT: Record "BET FN Pull Back Scan Request";
                                PullBackScanRequest_LR: Report "BET FN Pull Back Scan Request";
                            begin
                                PullBackScanRequest_LT.Reset();
                                PullBackScanRequest_LT.SetFilter("From Location Code", Rec.GetFilter("Location Filter"));
                                PullBackScanRequest_LT.SetRange("Requestlist Printed", false);
                                PullBackScanRequest_LR.SetTableView(PullBackScanRequest_LT);
                                PullBackScanRequest_LR.RunModal();
                            end;
                        }
                        action(ScanPullBackTransferDocument)
                        {
                            Caption = 'Scan Pull Back Transfer Document';
                            Image = TileNew;
                            ApplicationArea = All;
                            ToolTip = 'Scan Pull Back Transfer Document.';

                            trigger OnAction()
                            var
                                ScanPagePullBackandRest_LP: Page "BET FN Scan Pull B. and Rest.";
                                BETFNPullBackActionTypes: Enum "BET FN Pull Back Action Types";
                            begin
                                Clear(ScanPagePullBackandRest_LP);
                                ScanPagePullBackandRest_LP.SetActionType(1, BETFNPullBackActionTypes::"Create Transfer");
                                ScanPagePullBackandRest_LP.Run();
                            end;
                        }
                        action(CompletePullBack)
                        {
                            Caption = 'Complete Pull Back';
                            Image = TileTeal;
                            ApplicationArea = All;
                            ToolTip = 'Complete Pull Back.';

                            trigger OnAction()
                            var
                                ScanPagePullBackandRest_LP: Page "BET FN Scan Pull B. and Rest.";
                                BETFNPullBackActionTypes: Enum "BET FN Pull Back Action Types";
                            begin
                                Clear(ScanPagePullBackandRest_LP);
                                ScanPagePullBackandRest_LP.SetActionType(1, BETFNPullBackActionTypes::"Finish Document");
                                ScanPagePullBackandRest_LP.Run();
                            end;
                        }
                    }
                }
            }
            group(Control62512)
            {
                ShowCaption = false;
                cuegroup(Restacking)
                {
                    Caption = 'Restacking';
                    field(RestNoOfLScanNotStarte; Rec."Rest. No of L Scan not starte")
                    {
                        Caption = 'Loc. Scan not started';
                        DrillDownPageId = "BET FN Restacking Scan Reqs.";
                        LookupPageId = "BET FN Restacking Scan Reqs.";
                        ToolTip = 'Specifies the Loc. Scan not started.';
                        ApplicationArea = All;
                    }
                    field(RestNoOfLScanStartNfin; Rec."Rest. No of L Scan start nfin")
                    {
                        Caption = 'Loc. Scan started and not finished';
                        DrillDownPageId = "BET FN Restacking Scan Reqs.";
                        LookupPageId = "BET FN Restacking Scan Reqs.";
                        ToolTip = 'Specifies the Loc. Scan started and not finished.';
                        ApplicationArea = All;
                    }
                    field(RestNoOfLScanFinished; Rec."Rest. No of L Scan finished")
                    {
                        Caption = 'Loc. Scan finished';
                        DrillDownPageId = "BET FN Restacking Scan Reqs.";
                        LookupPageId = "BET FN Restacking Scan Reqs.";
                        ToolTip = 'Specifies the Loc. Scan finished.';
                        ApplicationArea = All;
                    }
                }
                cuegroup(RestackingActions)
                {
                    Caption = 'Actions';

                    actions
                    {
                        action(PrintOpenRestackingDocuments)
                        {
                            Caption = 'Print open Restacking Documents';
                            Image = TileReport;
                            ApplicationArea = All;
                            ToolTip = 'Print open Restacking Documents.';

                            trigger OnAction()
                            var
                                RestackingScanRequest_LT: Record "BET FN Restacking Scan Request";
                                RestackingScanRequest_LR: Report "BET FN Restacking Scan Req.";
                                IsHandled: Boolean;
                            begin
                                IsHandled := false;
                                OnBeforePrintOpenRestackingDocuments(Rec, IsHandled);
                                if IsHandled then
                                    exit;
                                RestackingScanRequest_LT.Reset();
                                RestackingScanRequest_LT.SetFilter("From Location Code", Rec.GetFilter("Location Filter"));
                                RestackingScanRequest_LT.SetRange("Requestlist Printed", false);
                                RestackingScanRequest_LR.SetTableView(RestackingScanRequest_LT);
                                RestackingScanRequest_LR.RunModal();
                            end;
                        }
                        action(ScanRestackingTransferDocument)
                        {
                            Caption = 'Scan Restacking Transfer Document';
                            Image = TileNew;
                            ApplicationArea = All;
                            ToolTip = 'Scan Restacking Transfer Document.';

                            trigger OnAction()
                            var
                                ScanPagePullBackandRest_LP: Page "BET FN Scan Pull B. and Rest.";
                                BETFNPullBackActionTypes: Enum "BET FN Pull Back Action Types";
                            begin
                                Clear(ScanPagePullBackandRest_LP);
                                ScanPagePullBackandRest_LP.SetActionType(2, BETFNPullBackActionTypes::"Create Transfer");
                                ScanPagePullBackandRest_LP.Run();
                            end;
                        }
                        action(SetRestackingReady)
                        {
                            Caption = 'Complete Restacking';
                            Image = TileTeal;
                            ApplicationArea = All;
                            ToolTip = 'Complete Restacking.';

                            trigger OnAction()
                            var
                                ScanPagePullBackandRest_LP: Page "BET FN Scan Pull B. and Rest.";
                                BETFNPullBackActionTypes: Enum "BET FN Pull Back Action Types";
                            begin
                                Clear(ScanPagePullBackandRest_LP);
                                ScanPagePullBackandRest_LP.SetActionType(2, BETFNPullBackActionTypes::"Finish Document");
                                ScanPagePullBackandRest_LP.Run();
                            end;
                        }
                    }
                }
            }
        }
    }

    actions
    {
    }

    trigger OnOpenPage()
    begin
        Rec.Reset();
        if not Rec.Get() then begin
            Rec.Init();
            Rec.Insert();
        end;

        GetFilterValues();
    end;

    trigger OnAfterGetRecord()
    begin
        GetFilterValues();
    end;

    procedure GetFilterValues()
    var
        WMSManagementFunctions_LC: Codeunit "BET FN WMS Mgt Functions";
        IsHandled: Boolean;
    begin
        OnBeforeGetFilterValues(Rec, IsHandled);
        if IsHandled then
            exit;
        Rec.SetFilter("Location Filter", WMSManagementFunctions_LC.GetLocationFilterFromWhseEmployee_FN(UserId()));
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetFilterValues(var BETFNSalesAreaMgtCue: Record "BET FN Sales Area Mgt Cue"; var IsHandled: Boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePrintOpenRestackingDocuments(var BETFNSalesAreaMgtCue: Record "BET FN Sales Area Mgt Cue"; var IsHandled: Boolean);
    begin
    end;

}

