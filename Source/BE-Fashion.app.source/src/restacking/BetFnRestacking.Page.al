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

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                field(No; Rec."No.")
                {
                    Importance = Promoted;
                    ToolTip = 'Specifies the No..';
                    ApplicationArea = All;

                    trigger OnAssistEdit()
                    begin
                        if Rec.AssistEdit(xRec) then
                            CurrPage.Update();
                    end;
                }
                field(Description; Rec.Description)
                {
                    Importance = Promoted;
                    ToolTip = 'Specifies the Description.';
                    ApplicationArea = All;
                }
                field(Status; Rec.Status)
                {
                    Editable = false;
                    Importance = Promoted;
                    ToolTip = 'Specifies the Status.';
                    ApplicationArea = All;
                }
                field(CentralWarehouse; Rec."Central Warehouse")
                {
                    Visible = false;
                    ToolTip = 'Specifies the Central Warehouse.';
                    ApplicationArea = All;
                }
                field(KeepInStockQtyDate; Rec."Keep in Stock Qty. Date")
                {
                    Visible = false;
                    ToolTip = 'Specifies the Keep in Stock Qty. Date.';
                    ApplicationArea = All;
                }
                field(PurchaserCode; Rec."Purchaser Code")
                {
                    Editable = false;
                    ToolTip = 'Specifies the Purchaser Code.';
                    ApplicationArea = All;
                }
                field("No Item and Quantity Check"; Rec."No Item and Quantity Check")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the No Item and Quantity Check field.';
                    Editable = Rec.Status < Rec.Status::Released;
                }
                field("Allow partly posting"; Rec."Allow partly posting")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies if the scan is allowed to post the document multiple times.';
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
                        ToolTip = 'Specifies the Receipt before Date.';
                        ApplicationArea = All;
                    }
                    field(MinimumSalesRateLowerThen; Rec."Minimum Sales Rate lower then")
                    {
                        ShowMandatory = true;
                        ToolTip = 'Specifies the Minimum Sales Rate lower then.';
                        ApplicationArea = All;
                    }
                    field(StartingDateSalesRate; Rec."Starting Date Sales Rate")
                    {
                        ToolTip = 'Specifies the Starting Date Sales Rate.';
                        ApplicationArea = All;
                    }
                    field(EndingDateSalesRate; Rec."Ending Date Sales Rate")
                    {
                        ToolTip = 'Specifies the Ending Date Sales Rate.';
                        ApplicationArea = All;
                    }
                    field(ItemColourInvLowerThen; Rec."Item Colour Inv. lower then")
                    {
                        ToolTip = 'Specifies the Item Colour Inv. lower then.';
                        ApplicationArea = All;
                    }
                    field(ItemColourInvGreaterThen; Rec."Item Colour Inv. greater then")
                    {
                        ToolTip = 'Specifies the Item Colour Inv. greater then.';
                        ApplicationArea = All;
                    }
                }
                group(ToLocationCalculation)
                {
                    Caption = 'To-Location Calculation';
                    field(MiniSalesRateGreaterThen; Rec."Mini. Sales Rate greater then")
                    {
                        ShowMandatory = true;
                        ToolTip = 'Specifies the Mini. Sales Rate greater then.';
                        ApplicationArea = All;
                    }
                }
            }
            part("Item Colours"; "BET FN Restacking Item Colour")
            {
                Caption = 'Item Colours';
                Editable = ItemColourEditable_G;
                SubPageLink = "Document No." = field("No.");
                SubPageView = sorting("Document No.");
                ApplicationArea = All;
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
                    ApplicationArea = All;
                }
                part(TransferToLocations; "BET FN Restacking To-Locations")
                {
                    Caption = 'Transfer to Locations';
                    SubPageLink = "Document No." = field("No.");
                    SubPageView = sorting("Document No.", "To-Location Code");
                    ApplicationArea = All;
                }
            }
            part("SKU per Location"; "BET FN Restacking Outbound")
            {
                Caption = 'Outbound Quantity';
                Editable = OutboundEditable_G;
                SubPageLink = "Document No." = field("No.");
                SubPageView = sorting("Sorting of Sequence");
                ApplicationArea = All;
            }
            part("Transfer Details"; "BET FN Restacking Inbound Sub")
            {
                Caption = 'Inbound Quantity';
                Editable = InboundEditable_G;
                SubPageLink = "Document No." = field("No.");
                SubPageView = sorting("Document No.");
                ApplicationArea = All;
            }
            part("Scan Request"; "BET FN Restacking Scan Request")
            {
                Caption = 'Scan Request';
                Editable = false;
                SubPageLink = "Document No." = field("No.");
                SubPageView = sorting("Document No.");
                ApplicationArea = All;
            }
            group(Information)
            {
                Editable = false;
                field(CreatedDate; Rec."Created Date")
                {
                    ToolTip = 'Specifies the Created Date.';
                    ApplicationArea = All;
                }
                field(CreatedTime; Rec."Created Time")
                {
                    ToolTip = 'Specifies the Created Time.';
                    ApplicationArea = All;
                }
                field(CreatedByUser; Rec."Created by user")
                {
                    ToolTip = 'Specifies the Created by user.';
                    ApplicationArea = All;
                }
                field(FromLocationgroupFilter; Rec."From-Locationgroup Filter")
                {
                    Editable = false;
                    ToolTip = 'Specifies the From-Locationgroup Filter.';
                    ApplicationArea = All;
                }
                field(ToLocationgroupFilter; Rec."To-Locationgroup Filter")
                {
                    Editable = false;
                    ToolTip = 'Specifies the To-Locationgroup Filter.';
                    ApplicationArea = All;
                }
                field(ItemColourFiltertext; Rec."Item Colour Filtertext")
                {
                    Enabled = false;
                    ToolTip = 'Specifies the Item Colour Filtertext.';
                    ApplicationArea = All;
                }
                field(FromLocationFiltertext; Rec."From-Location Filtertext")
                {
                    Editable = false;
                    ToolTip = 'Specifies the From-Location Filtertext.';
                    ApplicationArea = All;
                }
                field(ToLocationFiltertext; Rec."To-Location Filtertext")
                {
                    Editable = false;
                    ToolTip = 'Specifies the To-Location Filtertext.';
                    ApplicationArea = All;
                }
                field(UpdateOutboundQtyDate; Rec."Update outbound Qty. Date")
                {
                    Editable = false;
                    ToolTip = 'Specifies the Update outbound Qty. Date.';
                    ApplicationArea = All;
                }
                field(UpdateOutboundQtyTime; Rec."Update outbound Qty. Time")
                {
                    Editable = false;
                    ToolTip = 'Specifies the Update outbound Qty. Time.';
                    ApplicationArea = All;
                }
                field(UpdateOutboundByUser; Rec."Update outbound by user")
                {
                    ToolTip = 'Specifies the Update outbound by user.';
                    ApplicationArea = All;
                }
                field(UpdateInboundQtyDate; Rec."Update inbound Qty. Date")
                {
                    Editable = false;
                    ToolTip = 'Specifies the Update inbound Qty. Date.';
                    ApplicationArea = All;
                }
                field(UpdateInboundByUser; Rec."Update inbound by user")
                {
                    ToolTip = 'Specifies the Update inbound by user.';
                    ApplicationArea = All;
                }
                field(UpdateInboundQtyTime; Rec."Update inbound Qty. Time")
                {
                    Editable = false;
                    ToolTip = 'Specifies the Update inbound Qty. Time.';
                    ApplicationArea = All;
                }
                field(ReleasedDate; Rec."Released Date")
                {
                    ToolTip = 'Specifies the Released Date.';
                    ApplicationArea = All;
                }
                field(ReleasedTime; Rec."Released Time")
                {
                    ToolTip = 'Specifies the Released Time.';
                    ApplicationArea = All;
                }
                field(ReleasedByUser; Rec."Released by user")
                {
                    ToolTip = 'Specifies the Released by user.';
                    ApplicationArea = All;
                }
                field(FinishedDate; Rec."Finished Date")
                {
                    ToolTip = 'Specifies the Finished Date.';
                    ApplicationArea = All;
                }
                field(FinishedTime; Rec."Finished Time")
                {
                    ToolTip = 'Specifies the Finished Time.';
                    ApplicationArea = All;
                }
                field(FinishedByUser; Rec."Finished by user")
                {
                    ToolTip = 'Specifies the Finished by user.';
                    ApplicationArea = All;
                }
            }
        }
        area(factboxes)
        {
            part(Control5079203; "BET FN Restacking Statistic")
            {
                SubPageLink = "No." = field("No.");
                ApplicationArea = All;
            }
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
            action(OutboundQty)
            {
                Caption = 'Outbound Quantity';
                Image = Open;
                ApplicationArea = All;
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
                ApplicationArea = All;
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
                ApplicationArea = All;
                Caption = 'Colours To-Location';
                Image = ViewDetails;
                ToolTip = 'Show Restacking Colours To-Location.';
                RunPageMode = View;
                RunObject = Page "BET FN Restacking Col. To-Loca";
                RunPageLink = "Document No." = field("No.");
            }
        }
        area(processing)
        {
            action("Get Item Colours")
            {
                Caption = '01 Get Item Colours';
                Enabled = Rec.Status <= 1;
                Image = Item;
                ApplicationArea = All;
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
                ApplicationArea = All;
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
                ApplicationArea = All;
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
                ApplicationArea = All;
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
                ApplicationArea = All;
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
                ApplicationArea = All;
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
                ApplicationArea = All;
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
                ApplicationArea = All;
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
                    RestackingScanRequest_LT: Record "BET FN Restacking Scan Request";
                    RestackingPrintScanRequest_LR: Report "BET FN Restacking Scan Req.";
                begin
                    Rec.TestField(Status, Rec.Status::Released);
                    Clear(RestackingScanRequest_LT);
                    Clear(RestackingPrintScanRequest_LR);
                    RestackingScanRequest_LT.SetRange("Document No.", Rec."No.");
                    RestackingPrintScanRequest_LR.SetTableView(RestackingScanRequest_LT);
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
        ItemColourEditable_G: Boolean;
        LocationsEditable_G: Boolean;
        OutboundEditable_G: Boolean;
        InboundEditable_G: Boolean;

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

