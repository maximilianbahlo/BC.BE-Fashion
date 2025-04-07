/// <summary>
/// [restacking]
/// </summary>
page 5594111 "BET FN Restacking"
{
    // Status:
    // 0 = Open
    // 1 = Prepared     (Farben + Lagerorte)
    // 2 = Distr. Qty. calc.
    // 3 = Transfer Qyt. calc.
    // 4 = Released
    // 5 = Finished

    Caption = 'Restacking';
    PageType = Card;
    SourceTable = "BET FN Restacking Header";
    ApplicationArea = All;
    UsageCategory = None;
    Extensible = true;

    layout
    {
        area(Content)
        {
            group(Allgemein)
            {
                field(No; Rec."No.")
                {
                    Importance = Promoted;
                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field(Description; Rec.Description)
                {
                    Importance = Promoted;
                }
                field(Status; Rec.Status)
                {
                    Editable = false;
                    Importance = Promoted;
                }
                field(CentralWarehouse; Rec."Central Warehouse")
                {
                    Visible = false;
                }
                field(KeepInStockQtyDate; Rec."Keep in Stock Qty. Date")
                {
                    Visible = false;
                }
                field(PurchaserCode; Rec."Purchaser Code")
                {
                    Editable = false;
                }
                field("No Item and Quantity Check"; Rec."No Item and Quantity Check")
                {
                    Editable = Rec.Status < Rec.Status::Released;
                }
                field("Allow partly posting"; Rec."Allow partly posting")
                {
                    Editable = not (Rec.Status = Rec.Status::Released) or not (Rec.Status = Rec.Status::Finished);
                }
            }
            group(CalculationFilter)
            {
                Caption = 'Calculation Filter';
                Editable = Rec.Status <= 1;
                group(FromLocationCalculation)
                {
                    Caption = 'From-Location Calculation';
                    field(ReceiptBeforeDate; Rec."Receipt before Date")
                    {
                    }
                    field(MinimumSalesRateLowerThen; Rec."Minimum Sales Rate lower then")
                    {
                        ShowMandatory = true;
                    }
                    field(StartingDateSalesRate; Rec."Starting Date Sales Rate")
                    {
                    }
                    field(EndingDateSalesRate; Rec."Ending Date Sales Rate")
                    {
                    }
                    field(ItemColourInvLowerThen; Rec."Item Colour Inv. lower then")
                    {
                    }
                    field(ItemColourInvGreaterThen; Rec."Item Colour Inv. greater then")
                    {
                    }
                }
                group(ToLocationCalculation)
                {
                    Caption = 'To-Location Calculation';
                    field(MiniSalesRateGreaterThen; Rec."Mini. Sales Rate greater then")
                    {
                        ShowMandatory = true;
                    }
                }
            }
            part("Item Colours"; "BET FN Restacking Item Colour")
            {
                Caption = 'Item Colours';
                Editable = ItemColourEditable_G;
                SubPageLink = "Document No." = field("No.");
                SubPageView = sorting("Document No.");
            }
            group(BaseData)
            {
                Caption = 'Locations';
                Editable = LocationsEditable_G;
                part(TransferFromLocations; "BET FN Restacking From-Locas")
                {
                    Caption = 'Transfer from Locations';
                    SubPageLink = "Document No." = field("No.");
                    SubPageView = sorting("Document No.");
                }
                part(TransferToLocations; "BET FN Restacking To-Locations")
                {
                    Caption = 'Transfer to Locations';
                    SubPageLink = "Document No." = field("No.");
                    SubPageView = sorting("Document No.", "To-Location Code");
                }
            }
            part("SKU per Location"; "BET FN Restacking Outbound")
            {
                Caption = 'Outbound Quantity';
                Editable = OutboundEditable_G;
                SubPageLink = "Document No." = field("No.");
                SubPageView = sorting("Sorting of Sequence");
            }
            part("Transfer Details"; "BET FN Restacking Inbound Sub")
            {
                Caption = 'Inbound Quantity';
                Editable = InboundEditable_G;
                SubPageLink = "Document No." = field("No.");
                SubPageView = sorting("Document No.");
            }
            part("Scan Request"; "BET FN Restacking Scan Request")
            {
                Caption = 'Scan Request';
                Editable = false;
                SubPageLink = "Document No." = field("No.");
                SubPageView = sorting("Document No.");
            }
            group(Information)
            {
                Editable = false;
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
                field(FromLocationgroupFilter; Rec."From-Locationgroup Filter")
                {
                    Editable = false;
                }
                field(ToLocationgroupFilter; Rec."To-Locationgroup Filter")
                {
                    Editable = false;
                }
                field(ItemColourFiltertext; Rec."Item Colour Filtertext")
                {
                    Enabled = false;
                }
                field(FromLocationFiltertext; Rec."From-Location Filtertext")
                {
                    Editable = false;
                }
                field(ToLocationFiltertext; Rec."To-Location Filtertext")
                {
                    Editable = false;
                }
                field(UpdateOutboundQtyDate; Rec."Update outbound Qty. Date")
                {
                    Editable = false;
                }
                field(UpdateOutboundQtyTime; Rec."Update outbound Qty. Time")
                {
                    Editable = false;
                }
                field(UpdateOutboundByUser; Rec."Update outbound by user")
                {
                }
                field(UpdateInboundQtyDate; Rec."Update inbound Qty. Date")
                {
                    Editable = false;
                }
                field(UpdateInboundByUser; Rec."Update inbound by user")
                {
                }
                field(UpdateInboundQtyTime; Rec."Update inbound Qty. Time")
                {
                    Editable = false;
                }
                field(ReleasedDate; Rec."Released Date")
                {
                }
                field(ReleasedTime; Rec."Released Time")
                {
                }
                field(ReleasedByUser; Rec."Released by user")
                {
                }
                field(FinishedDate; Rec."Finished Date")
                {
                }
                field(FinishedTime; Rec."Finished Time")
                {
                }
                field(FinishedByUser; Rec."Finished by user")
                {
                }
            }
        }
        area(FactBoxes)
        {
            part(Control5079203; "BET FN Restacking Statistic")
            {
                SubPageLink = "No." = field("No.");
            }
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
            action(OutboundQty)
            {
                Caption = 'Outbound Quantity';
                Image = Open;
                ToolTip = 'Outbound Quantity.';

                trigger OnAction()
                var
                    RestackingQtyStatistics_LP: Page "BET FN Restacking Qty. Stat.";
                begin
                    //RestackingQtyStatistics_LP.Calculate("No.",true);
                    RestackingQtyStatistics_LP.SetParameter(Rec."No.", true);
                    RestackingQtyStatistics_LP.Run();
                end;
            }
            action(InboundQty)
            {
                Caption = 'Inbound Quantity';
                Image = Closed;
                ToolTip = 'Inbound Quantity.';

                trigger OnAction()
                var
                    RestackingQtyStatistics_LP: Page "BET FN Restacking Qty. Stat.";
                begin
                    //RestackingQtyStatistics_LP.Calculate("No.",false);
                    RestackingQtyStatistics_LP.SetParameter(Rec."No.", false);
                    RestackingQtyStatistics_LP.Run();
                end;
            }
            action(ColToLocData)
            {
                Caption = 'Colours To-Location';
                Image = ViewDetails;
                ToolTip = 'Show Restacking Colours To-Location.';
                RunPageMode = View;
                RunObject = page "BET FN Restacking Col. To-Loca";
                RunPageLink = "Document No." = field("No.");
            }
        }
        area(Processing)
        {
            action("Get Item Colours")
            {
                Caption = '01 Get Item Colours';
                Enabled = Rec.Status <= 1;
                Image = Item;
                ToolTip = '01 Get Item Colours.';

                trigger OnAction()
                var
                    RestackingMgt_LC: Codeunit "BET FN Restacking Mgt.";
                begin
                    Clear(RestackingMgt_LC);
                    RestackingMgt_LC.GetItemColours(Rec);
                end;
            }
            action("02GetFromLocations")
            {
                Caption = '02 Get From-Locations';
                Enabled = Rec.Status <= 1;
                Image = MachineCenter;
                ToolTip = '02 Get From-Locations.';

                trigger OnAction()
                var
                    RestackingMgt_LC: Codeunit "BET FN Restacking Mgt.";
                begin
                    Clear(RestackingMgt_LC);
                    RestackingMgt_LC.GetFromLocations(Rec, false);
                end;
            }
            action("03GetToLocations")
            {
                Caption = '03 Get To-Locations';
                Enabled = Rec.Status <= 1;
                Image = MachineCenter;
                ToolTip = '03 Get To-Locations.';

                trigger OnAction()
                var
                    RestackingMgt_LC: Codeunit "BET FN Restacking Mgt.";
                begin
                    Clear(RestackingMgt_LC);
                    RestackingMgt_LC.GetToLocations(Rec, false);
                end;
            }
            action("Calculate SKU per Location")
            {
                Caption = '04 Calculate Item Colour per Location';
                Enabled = Rec.Status = 1;
                Image = Calculate;
                ToolTip = '04 Calculate Item Colour per Location.';

                trigger OnAction()
                var
                    RestackingMgt_LC: Codeunit "BET FN Restacking Mgt.";
                begin
                    Clear(RestackingMgt_LC);
                    RestackingMgt_LC.WriteColourFromLocation(Rec);
                    CurrPage."SKU per Location".Page.SetOnlyRelevant();
                end;
            }
            action("05CreateTransferRequests")
            {
                Caption = '05 Create Transfer Requests';
                Enabled = Rec.Status = 2;
                Image = TransferOrder;
                ToolTip = '05 Create Transfer Requests.';

                trigger OnAction()
                var
                    RestackingMgt_LC: Codeunit "BET FN Restacking Mgt.";
                begin
                    Clear(RestackingMgt_LC);
                    RestackingMgt_LC.CalcInboundQty(Rec);
                end;
            }
            action("Release for Scan")
            {
                Caption = '06 Release for Scan';
                Enabled = Rec.Status = 3;
                Image = BarCode;
                ToolTip = '06 Release for Scan.';

                trigger OnAction()
                var
                    RestackingMgt_LC: Codeunit "BET FN Restacking Mgt.";
                begin
                    Clear(RestackingMgt_LC);
                    RestackingMgt_LC.ReleaseForScan(Rec);
                end;
            }
            action(Finish)
            {
                Caption = '07 Finish';
                Enabled = Rec.Status = 4;
                Image = ReleaseDoc;
                ToolTip = '07 Finish.';

                trigger OnAction()
                var
                    RestackingMgt_LC: Codeunit "BET FN Restacking Mgt.";
                begin
                    Clear(RestackingMgt_LC);
                    RestackingMgt_LC.FinishDocument(Rec);
                end;
            }
            action("Reset Status")
            {
                Caption = 'Reset Status';
                Enabled = Rec.Status > 0;
                Image = ReOpen;
                ToolTip = 'Reset Status.';

                trigger OnAction()
                var
                    RestackingMgt_LC: Codeunit "BET FN Restacking Mgt.";
                begin
                    Clear(RestackingMgt_LC);
                    RestackingMgt_LC.ResetStatus(Rec);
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
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Get Item Colours_Promoted"; "Get Item Colours")
                {
                }
                actionref("02GetFromLocations_Promoted"; "02GetFromLocations")
                {
                }
                actionref("03GetToLocations_Promoted"; "03GetToLocations")
                {
                }
                actionref("Calculate SKU per Location_Promoted"; "Calculate SKU per Location")
                {
                }
                actionref("05CreateTransferRequests_Promoted"; "05CreateTransferRequests")
                {
                }
                actionref("Release for Scan_Promoted"; "Release for Scan")
                {
                }
                actionref(Finish_Promoted; Finish)
                {
                }
                actionref("Reset Status_Promoted"; "Reset Status")
                {
                }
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
                actionref(InboundQty_Promoted; InboundQty)
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        SetupPageEditable();
    end;

    var
        InboundEditable_G: Boolean;
        ItemColourEditable_G: Boolean;
        LocationsEditable_G: Boolean;
        OutboundEditable_G: Boolean;

    local procedure SetupPageEditable()
    begin
        Clear(ItemColourEditable_G);
        Clear(LocationsEditable_G);
        Clear(OutboundEditable_G);
        Clear(InboundEditable_G);

        case Rec.Status of
            Rec.Status::Open,
            Rec.Status::Prepared:
                begin
                    ItemColourEditable_G := true;
                    LocationsEditable_G := true;
                end;
            Rec.Status::"Outbound Qty. calc.":
                OutboundEditable_G := true;
            Rec.Status::"Inbound Qty. calc.":
                InboundEditable_G := true;
        // Rec.Status::Finished:
        //     begin
        //         // nicht editierbar
        //     end;
        end;
    end;
}

