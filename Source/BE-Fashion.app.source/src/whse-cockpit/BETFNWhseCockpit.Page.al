page 5594062 "BET FN Whse. Cockpit"
{
    Caption = 'Whse. Cockpit';
    PageType = Document;
    RefreshOnActivate = true;
    UsageCategory = Tasks;
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            group(Control5079206)
            {
                Caption = 'General';
                field(LocaFilter; LocationCode_G)
                {
                    ApplicationArea = All;
                    Caption = 'Whse. Location';
                    ToolTip = 'Specifies the Whse. Location.';
                    Style = Strong;
                    StyleExpr = true;
                    TableRelation = Location;

                    trigger OnLookup(var Text: Text): Boolean
                    begin
                        WhseEmployee_GT.Reset();
                        WhseEmployee_GT.FilterGroup(2);
                        WhseEmployee_GT.SetRange("User ID", UserId);
                        WhseEmployee_GT.FilterGroup(0);
                        if Page.RunModal(0, WhseEmployee_GT) = Action::LookupOK then
                            LocationCode_G := WhseEmployee_GT."Location Code";

                        LocationCodeGOnAfterValidate();
                    end;

                    trigger OnValidate()
                    begin
                        LocationCodeGOnAfterValidate();
                    end;
                }
                field(AllocFilter; AllocationDocNo_G)
                {
                    ApplicationArea = All;
                    Caption = 'Allocation Doc. No.';
                    ToolTip = 'Specifies the Allocation Doc. No..';
                    Style = StrongAccent;
                    StyleExpr = true;

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        PickingProposalHeader_LT: Record "BET FN Picking Proposal Header";
                    begin
                        PickingProposalHeader_LT.Reset();
                        if Page.RunModal(0, PickingProposalHeader_LT) = Action::LookupOK then
                            AllocationDocNo_G := PickingProposalHeader_LT."No.";

                        AllocDocNoGOnAfterValidate();
                    end;

                    trigger OnValidate()
                    begin
                        AllocDocNoGOnAfterValidate();
                    end;
                }
            }
            part(WhseShpts_Ctrl; "BET FN Whse. Cockpit Shpts.")
            {
                ApplicationArea = All;
                Caption = 'Warehouse Shipments';
                SubPageView = sorting("No.")
                              order(descending);
                UpdatePropagation = Both;
                Visible = ShowWhseShpts_G;
            }
            part(WhsePickOrders_Ctrl; "BET FN Whse. Cockpit Pickings")
            {
                ApplicationArea = All;
                Caption = 'Whse. Pick Orders';
                SubPageView = where(Type = const(Pick));
                Visible = ShowWhseShpts_G;
            }
            part(FreightDocs_Ctrl; "BET FN Whse. Cockpit Freight")
            {
                ApplicationArea = All;
                Caption = 'Freight Documents';
                Visible = ShowWhseShpts_G;
            }
            part(Control5079234; "BET FN Daily Picking Chart")
            {
                ApplicationArea = All;
                Visible = ShowWhseShpts_G;
            }
            part(Control5079235; "BET FN Avg. Picking Chart")
            {
                ApplicationArea = All;
                Visible = ShowWhseShpts_G;
            }
            part(Advices_Ctrl; "BET FN Whse. Cockpit Advices")
            {
                ApplicationArea = All;
                Visible = ShowWhseIncoming_G;
            }
            part(OrderList_Ctrl; "BET FN Whse. Cockpit Received")
            {
                ApplicationArea = All;
                Caption = 'Receipts';
                Visible = ShowWhseIncoming_G;
            }
            part(WhseRcpts_Ctrl; "BET FN Whse. Cockpit Rcpts.")
            {
                ApplicationArea = All;
                Caption = 'Warehouse Receipts';
                Visible = ShowWhseIncoming_G;
            }
            part(QualityCheckList_Ctrl; "BET FN Whse. Cockpit QM")
            {
                ApplicationArea = All;
                Caption = 'Quality Checks';
                SubPageView = sorting("No.")
                              order(descending);
                Visible = ShowWhseIncoming_G;
            }
            part(BinList_Ctrl; "BET FN Whse. Cockpit Bins")
            {
                ApplicationArea = All;
                Caption = 'Bins';
                Visible = ShowWhseMove_G;
            }
            part(BinContentList_Ctrl; "BET FN Whse. Cockpit Bin Conts")
            {
                ApplicationArea = All;
                Caption = 'Bin Contents';
                Visible = ShowWhseMove_G;
            }
            part(WhseEntries_Ctrl; "BET FN Whse. Cockpit Entries")
            {
                ApplicationArea = All;
                Caption = 'Warehouse Entries';
                Visible = ShowWhseMove_G;
            }
        }
        area(factboxes)
        {
            part(Statistics_Ctrl; "BET FN Whse. Cockpit Statistic")
            {
                ApplicationArea = All;
                Caption = 'Whse. Information';
            }
            part(WhseShptStatistic_Ctrl; "BET FN Whse. Shpt. Statistics")
            {
                ApplicationArea = All;
                Caption = 'Statistics';
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(RefreshData)
            {
                ApplicationArea = All;
                Caption = 'Refresh Data';
                ToolTip = 'Refresh Data.';
                Image = Refresh;
                ShortCutKey = 'Shift+F5';

                trigger OnAction()
                begin
                    UpdateSubPages();
                    CurrPage.Statistics_Ctrl.Page.UpdateInfoVars();
                    CurrPage.Update(false);
                end;
            }
            action(ShipmentData)
            {
                ApplicationArea = All;
                Caption = 'Shipment Data';
                ToolTip = 'Shipment Data.';
                Image = Shipment;
                ShortCutKey = 'Ctrl+Alt+1';

                trigger OnAction()
                begin
                    ShowWhseShpts_G := not ShowWhseShpts_G;
                    UpdateSubPages();
                    CurrPage.Update(false);
                end;
            }
            action(ReceiptData)
            {
                ApplicationArea = All;
                Caption = 'Receipt Data';
                ToolTip = 'Receipt Data.';
                Image = Receipt;
                ShortCutKey = 'Ctrl+Alt+2';

                trigger OnAction()
                begin
                    ShowWhseIncoming_G := not ShowWhseIncoming_G;
                    UpdateSubPages();
                    CurrPage.Update(false);
                end;
            }
            action(WhseMovement)
            {
                ApplicationArea = All;
                Caption = 'Whse. Movement';
                ToolTip = 'Whse. Movement.';
                Image = MovementWorksheet;
                ShortCutKey = 'Ctrl+Alt+3';

                trigger OnAction()
                begin
                    ShowWhseMove_G := not ShowWhseMove_G;
                    UpdateSubPages();
                    CurrPage.Update(false);
                end;
            }
            group(Functions)
            {
                Caption = 'Functions';
                action(CalculateWhseShptStatistics)
                {
                    ApplicationArea = All;
                    Caption = 'Calculate Whse. Shpt. Statistics';
                    ToolTip = 'Calculate Whse. Shpt. Statistics.';
                    Image = Calculate;

                    trigger OnAction()
                    begin
                        CurrPage.WhseShptStatistic_Ctrl.Page.SetEnableTotaling(true);
                        UpdateWhseShptStatistics();
                    end;
                }
                action(ExpectedReceipts)
                {
                    ApplicationArea = All;
                    Caption = 'Expected Receipts';
                    ToolTip = 'Expected Receipts.';
                    Image = Receipt;

                    trigger OnAction()
                    begin
                        CallExpectedReceipts()
                    end;
                }
            }
            group(Scanpages)
            {
                Caption = 'Scan Pages';
                action(ScanPage)
                {
                    ApplicationArea = All;
                    Caption = 'Scan Page';
                    ToolTip = 'Scan Page.';
                    Image = BarCode;
                    RunObject = Page "BET FN Scanpage";
                }
                action(MDEActivities)
                {
                    ApplicationArea = All;
                    Caption = 'MDE Activities';
                    ToolTip = 'MDE Activities.';
                    Image = Category;
                    RunObject = Page "BET FN MDE Activities";
                    ObsoleteState = Pending;
                    ObsoleteReason = '#28419 - Pending removal - action will be removed in the future';
                    ObsoleteTag = '23.0';
                    Visible = false;
                }
                action(MDEControlLines)
                {
                    ApplicationArea = All;
                    Caption = 'MDE Control Lines';
                    ToolTip = 'MDE Control Lines.';
                    Image = SetupLines;
                    RunObject = Page "BET FN MDE Control Lines";
                }
            }
        }
        area(navigation)
        {
            action(Packages)
            {
                ApplicationArea = All;
                Caption = 'Packages';
                ToolTip = 'Packages.';
                Image = Item;
                RunObject = Page "BET FN Package List";
            }
            action(PackagesArchive)
            {
                ApplicationArea = All;
                Caption = 'Packages Archive';
                ToolTip = 'Packages Archive.';
                Image = ItemRegisters;
                RunObject = Page "BET FN Package Archive List";
            }
            action(PostedWarehouseShipments)
            {
                ApplicationArea = All;
                Caption = 'Posted Warehouse Shipments';
                ToolTip = 'Posted Warehouse Shipments.';
                Image = Shipment;
                RunObject = Page "Posted Whse. Shipment List";
            }
            action(RegisteredFreightDocuments)
            {
                ApplicationArea = All;
                Caption = 'Registered Freight Documents';
                ToolTip = 'Registered Freight Documents.';
                Image = ShipmentLines;
                RunObject = Page "BET FN Freight Document Archs";
            }
            action(PostedWarehouseReceipts)
            {
                ApplicationArea = All;
                Caption = 'Posted Warehouse Receipts';
                ToolTip = 'Posted Warehouse Receipts.';
                Image = PostedReceipt;
                RunObject = Page "Posted Whse. Receipt List";
            }
            action(BinContent)
            {
                ApplicationArea = All;
                Caption = 'Bin Content';
                ToolTip = 'Bin Content.';
                Image = BinContent;
                RunObject = Page "Bin Contents";
            }
            action(Bins)
            {
                ApplicationArea = All;
                Caption = 'Bins';
                ToolTip = 'Bins.';
                Image = Bin;
                RunObject = Page Bins;
            }
            action(WhseEntries)
            {
                ApplicationArea = All;
                Caption = 'Whse. Entries';
                ToolTip = 'Whse. Entries.';
                Image = WarehouseRegisters;
                RunObject = Page "Warehouse Entries";
            }
        }
        area(Promoted)
        {
            group(Category_New)
            {
                Caption = 'New', Comment = 'Generated from the PromotedActionCategories property index 0.';

                actionref(RefreshData_Promoted; RefreshData)
                {
                }
            }
            group(Category_Report)
            {
                Caption = 'Report', Comment = 'Generated from the PromotedActionCategories property index 2.';
            }
            group(Category_Category4)
            {
                Caption = 'View', Comment = 'Generated from the PromotedActionCategories property index 3.';

                actionref(ShipmentData_Promoted; ShipmentData)
                {
                }
                actionref(ReceiptData_Promoted; ReceiptData)
                {
                }
                actionref(WhseMovement_Promoted; WhseMovement)
                {
                }
            }
            group(Category_Category5)
            {
                Caption = 'Functions', Comment = 'Generated from the PromotedActionCategories property index 4.';

                actionref(CalculateWhseShptStatistics_Promoted; CalculateWhseShptStatistics)
                {
                }
                actionref(ExpectedReceipts_Promoted; ExpectedReceipts)
                {
                }
            }
            group(Category_Category6)
            {
                Caption = 'Scan Logistics', Comment = 'Generated from the PromotedActionCategories property index 5.';

                actionref(ScanPage_Promoted; ScanPage)
                {
                }
                actionref(MDEActivities_Promoted; MDEActivities)
                {
                }
                actionref(MDEControlLines_Promoted; MDEControlLines)
                {
                }
            }
        }
    }

    trigger OnInit()
    begin
        ShowWhseShpts_G := true;
    end;

    trigger OnOpenPage()
    begin
        LocationCode_G := WMSManagement_GC.GetDefaultLocation();

        InitSubPages();
    end;

    var
        WhseEmployee_GT: Record "Warehouse Employee";
        WMSManagement_GC: Codeunit "WMS Management";
        LocationCode_G: Code[10];
        xLocationCode_G: Code[10];
        AllocationDocNo_G: Code[20];
        ShowWhseShpts_G: Boolean;
        ShowWhseMove_G: Boolean;
        ShowWhseIncoming_G: Boolean;
        SelectLocation_Msg: Label 'You must select a location.';

    local procedure InitSubPages()
    begin
        CurrPage.Statistics_Ctrl.Page.SetLocation(LocationCode_G);
        CurrPage.WhseShptStatistic_Ctrl.Page.DisableCalcButton();

        UpdateSubPages();
    end;

    local procedure UpdateSubPages()
    begin
        if ShowWhseShpts_G then
            CurrPage.WhseShpts_Ctrl.Page.UpdateFilters(LocationCode_G, AllocationDocNo_G);

        if ShowWhseMove_G then begin
            CurrPage.BinList_Ctrl.Page.UpdateFilters(LocationCode_G);
            CurrPage.BinContentList_Ctrl.Page.UpdateFilters(LocationCode_G);
            CurrPage.WhseEntries_Ctrl.Page.UpdateFilters(LocationCode_G);
        end;

        if ShowWhseIncoming_G then begin
            CurrPage.QualityCheckList_Ctrl.Page.UpdateFilters(LocationCode_G);
            CurrPage.WhseRcpts_Ctrl.Page.UpdateFilters(LocationCode_G);
            CurrPage.OrderList_Ctrl.Page.UpdateFilters(LocationCode_G);
            CurrPage.Advices_Ctrl.Page.UpdateFilters(LocationCode_G);
        end;
    end;

    local procedure TestLocation(): Boolean
    begin
        if LocationCode_G = '' then begin
            Message(SelectLocation_Msg);
            exit(false);
        end;

        exit(true);
    end;

    local procedure UpdateWhseShptStatistics()
    var
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
    begin
        CurrPage.WhseShpts_Ctrl.Page.GetFilteredRecord(WarehouseShipmentHeader_LT);
        CurrPage.WhseShptStatistic_Ctrl.Page.SetWhseShptTable(WarehouseShipmentHeader_LT);
    end;

    local procedure LocationCodeGOnAfterValidate()
    begin
        if not TestLocation() then begin
            LocationCode_G := xLocationCode_G;
            exit;
        end;

        CurrPage.Statistics_Ctrl.Page.SetLocation(LocationCode_G);
        UpdateSubPages();
    end;

    local procedure AllocDocNoGOnAfterValidate()
    begin
        UpdateWhseShptStatistics();

        CurrPage.WhseShpts_Ctrl.Page.UpdateFilters(LocationCode_G, AllocationDocNo_G);
    end;

    local procedure CallExpectedReceipts()
    var
        BETFNAdviceImportInfoMgt_LC: Codeunit "BET FN Advice Import Info Mgt";
    begin
        BETFNAdviceImportInfoMgt_LC.Run();
    end;
}

