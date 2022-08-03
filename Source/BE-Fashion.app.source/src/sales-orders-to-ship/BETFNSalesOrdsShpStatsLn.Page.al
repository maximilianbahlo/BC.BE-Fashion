/// <summary>
/// [sales-orders-to-ship]
/// Modules: 
/// </summary>
page 5232548 "BET FN Sales Ords Shp Stats Ln"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Sales Orders To Ship';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Worksheet;
    SourceTable = "BET FN Sales Ords Shp Stats";
    SourceTableView = SORTING("Sell-to Customer No.");

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                    Editable = false;
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
                }
                field("Sell-to Customer No."; Rec."Sell-to Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sell-to Customer No.';
                    Editable = false;
                }
                field("Sell-to Customer Name"; Rec."Sell-to Customer Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sell-to Customer Name.';
                    Editable = false;
                }
                field("Bill-to Customer No."; Rec."Bill-to Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bill-to Customer No.';
                    Editable = false;
                    Visible = false;
                }
                field("Bill-to Customer Name"; Rec."Bill-to Customer Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bill-to Customer Name.';
                    Editable = false;
                    Visible = false;
                }
                field("Agent No."; Rec."Agent No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Agent No.';
                    Editable = false;
                }
                field("Agent Name"; Rec."Agent Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Agent Name.';
                    Editable = false;
                }
                field("Shipment Date"; Rec."Shipment Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment Date.';
                    Editable = false;
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code.';
                    Editable = false;
                }
                field("Order Amount Total"; Rec."Order Amount Total")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Order Amount.';
                    BlankZero = true;
                    Editable = false;
                }
                field("Order Quantity Total"; Rec."Order Quantity Total")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Total Order Quantity.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                    Editable = false;
                }
                field("Order Quantity Outstanding"; Rec."Order Quantity Outstanding")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Outstanding Order Quantity.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                    Editable = false;
                }
                field("Order Quantity shipped"; Rec."Order Quantity shipped")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the shipped Order Quantity.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                    Editable = false;
                }
                field("Order Quantity invoiced"; Rec."Order Quantity invoiced")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the invoiced Order Quantity.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                    Editable = false;
                }
                field("Order Quantity not allocated"; Rec."Order Quantity not allocated")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the not allocated Order Quantity.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                    Editable = false;
                }
                field("Quantity in Whs.Shipm."; Rec."Quantity in Whs.Shipm.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity in Warehouse Shipments.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                    Editable = false;
                }
                field("Quantity in Whs.Shipm. Packed"; Rec."Quantity in Whs.Shipm. Packed")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Packed Quantity in Warehouse Shipments.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                    Editable = false;
                }
                field("Quantity in Whs.Shipm. To Pack"; Rec."Quantity in Whs.Shipm. To Pack")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity in Warehouse Shipments To Pack.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                    Editable = false;
                }
            }
            group(Total)
            {
                Caption = 'Total';
                fixed(Control1907432901)
                {
                    ShowCaption = false;
                    group(Control1906726501)
                    {
                        Caption = 'Total';
                        field(Quantity; Qty_G)
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Quantity.';
                            Caption = 'Quantity';
                            DecimalPlaces = 0 : 0;
                            Editable = false;
                        }
                    }
                    group("Outstanding Qty.")
                    {
                        Caption = 'Outst. Qty.';
                        field("Outst. Qty."; OutstQty_G)
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Outstanding Quantity.';
                            Caption = 'Outst. Qty.';
                            DecimalPlaces = 0 : 0;
                            Editable = false;
                        }
                    }
                    group("Allocated Qty.")
                    {
                        Caption = 'Allocated Qty.';
                        field("Qty. Ass."; QtyAss_G)
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Allocated Quantity.';
                            Caption = 'Allocation';
                            DecimalPlaces = 0 : 0;
                            Editable = false;
                        }
                    }
                    group("Not packed Qty.")
                    {
                        Caption = 'Not packed Qty.';
                        field("Not Packed Qty. Col"; NotPackedQty_G)
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Not packed Quantity.';
                            Caption = 'Not packed';
                            DecimalPlaces = 0 : 0;
                            Editable = false;
                        }
                    }
                    group("Packed Qty.")
                    {
                        Caption = 'Packed Qty.';
                        field("Packed Qty. Col"; PackedQty_G)
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Packed Quantity.';
                            Caption = 'Packed';
                            DecimalPlaces = 0 : 0;
                            Editable = false;
                        }
                    }
                    group("Invoiced Qty.")
                    {
                        Caption = 'Invoiced Qty.';
                        field("Qty. Invoiced"; QtyInv_G)
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Invoiced Quantity.';
                            Caption = 'Invoiced';
                            DecimalPlaces = 0 : 0;
                            Editable = false;
                        }
                    }
                    group("Selected Documents")
                    {
                        Caption = 'Selected Documents';
                        field("TempSOToShipStat_GTT.COUNT"; TempSOToShipStat_GTT.Count())
                        {
                            ApplicationArea = All;
                            Caption = 'Selected Documents';
                            Tooltip = 'Specifies the number of selected documents.';
                            Editable = false;
                        }
                    }
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("Sales Order")
            {
                Caption = 'Sales Order';
                action("Show Order")
                {
                    ApplicationArea = All;
                    Caption = 'Show Order';
                    Tooltip = 'Show Order';
                    Image = View;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        SalesHeader_LT: Record "Sales Header";
                    begin
                        SalesHeader_LT.Reset();
                        SalesHeader_LT.SetRange("Document Type", Rec."Document Type");
                        SalesHeader_LT.SetRange("No.", Rec."Document No.");
                        Page.RunModal(Page::"Sales Order", SalesHeader_LT);
                    end;
                }
                action(Details)
                {
                    ApplicationArea = All;
                    Caption = 'Details';
                    Tooltip = 'Details';
                    Image = ViewPage;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        SOToShipStatDetail_LP: Page "BET FN Sales Ords Shp StatsDtl";
                    begin
                        Clear(SOToShipStatDetail_LP);
                        SOToShipStatDetail_LP.CreateLines(Rec);
                        SOToShipStatDetail_LP.RunModal();
                    end;
                }
            }
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action(Print)
                {
                    ApplicationArea = All;
                    Caption = 'Print';
                    Tooltip = 'Print';
                    Image = Print;
                    Promoted = true;
                    PromotedOnly = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        PrintSOToShip_LR: Report "BET FN Sales Ords Shp Stats";
                    begin
                        Clear(PrintSOToShip_LR);
                        PrintSOToShip_LR.GetLinesToPrint(TempSOToShipStat_GTT);
                        PrintSOToShip_LR.RunModal();
                    end;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    var
        SalesHeader_LT: Record "Sales Header";
    begin
        if SalesHeader_LT.Get(Rec."Document Type", Rec."Document No.") then;
    end;

    trigger OnFindRecord(Which: Text): Boolean
    var
        Found_L: Boolean;
    begin
        TempSOToShipStat_GTT.Copy(Rec);
        Found_L := TempSOToShipStat_GTT.Find(Which);
        Rec := TempSOToShipStat_GTT;
        exit(Found_L);
    end;

    trigger OnModifyRecord(): Boolean
    begin
        ModifyTempRecord();
        exit(false);
    end;

    trigger OnNextRecord(Steps: Integer): Integer
    var
        ResultSteps_L: Integer;
    begin
        TempSOToShipStat_GTT.Copy(Rec);
        ResultSteps_L := TempSOToShipStat_GTT.Next(Steps);
        Rec := TempSOToShipStat_GTT;
        exit(ResultSteps_L);
    end;

    var
        TempSOToShipStat_GTT: Record "BET FN Sales Ords Shp Stats" temporary;
        f: Dialog;
        i: Integer;
        ges: Integer;
        Qty_G: Decimal;
        QtyAss_G: Decimal;
        PackedQty_G: Decimal;
        NotPackedQty_G: Decimal;
        OutstQty_G: Decimal;
        QtyInv_G: Decimal;

    procedure CreateLines(var SOToShipStat_PT: Record "BET FN Sales Ords Shp Stats")
    var
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        WhsShipLine_LT: Record "Warehouse Shipment Line";
        PackageLine_LT: Record "BET FN Package Line";
    begin
        SalesHeader_LT.Reset();
        SalesHeader_LT.SetRange("Document Type", SalesHeader_LT."Document Type"::Order);
        SalesHeader_LT.SetFilter("No.", SOToShipStat_PT.GetFilter("Document No. Filter"));
        SalesHeader_LT.SetFilter("Sell-to Customer No.", SOToShipStat_PT.GetFilter("Sell-to Customer No. Filter"));
        SalesHeader_LT.SetFilter("Bill-to Customer No.", SOToShipStat_PT.GetFilter("Bill-to Customer No. Filter"));
        SalesHeader_LT.SetFilter("Shipment Date", SOToShipStat_PT.GetFilter("Shipment Date Filter"));
        SalesHeader_LT.SetFilter("BET FN Order Season", SOToShipStat_PT.GetFilter("Order Season Filter"));
        SalesHeader_LT.SetFilter("BET FN Order Type Variable", SOToShipStat_PT.GetFilter("Order Type (variable) Filter"));
        SalesHeader_LT.SetFilter("BET FN Agent No", SOToShipStat_PT.GetFilter("Agent No. Filter"));
        SalesHeader_LT.SetRange(Status, SalesHeader_LT.Status::Released);
        OnAfterSetSalesHeaderFilters(SOToShipStat_PT, SalesHeader_LT, SalesLine_LT);
        if SalesHeader_LT.Find('-') then begin
            f.Open('@1@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@');
            ges := SalesHeader_LT.Count();
            repeat
                i := i + 1;
                f.Update(1, Round(i / ges * 10000, 1));

                TempSOToShipStat_GTT.Init();
                TempSOToShipStat_GTT."Document Type" := SalesHeader_LT."Document Type";
                TempSOToShipStat_GTT."Document No." := SalesHeader_LT."No.";
                TempSOToShipStat_GTT."Sell-to Customer No." := SalesHeader_LT."Sell-to Customer No.";
                TempSOToShipStat_GTT."Bill-to Customer No." := SalesHeader_LT."Bill-to Customer No.";
                TempSOToShipStat_GTT."Currency Code" := SalesHeader_LT."Currency Code";
                TempSOToShipStat_GTT."Shipment Date" := SalesHeader_LT."Shipment Date";
                TempSOToShipStat_GTT."Order Type (variable)" := SalesHeader_LT."BET FN Order Type Variable";

                SalesHeader_LT.CalcFields("BET FN Order Quantity", "BET FN Order Amount", "BET FN Outstanding Order Qty");
                TempSOToShipStat_GTT."Order Quantity Total" := SalesHeader_LT."BET FN Order Quantity";
                TempSOToShipStat_GTT."Order Amount Total" := SalesHeader_LT."BET FN Order Amount";
                TempSOToShipStat_GTT."Order Quantity Outstanding" := SalesHeader_LT."BET FN Outstanding Order Qty";

                SalesLine_LT.Reset();
                SalesLine_LT.SetRange("Document Type", SalesHeader_LT."Document Type");
                SalesLine_LT.SetRange("Document No.", SalesHeader_LT."No.");
                SalesLine_LT.CalcSums("Quantity Shipped", "Quantity Invoiced");

                TempSOToShipStat_GTT."Order Quantity shipped" := SalesLine_LT."Quantity Shipped";
                TempSOToShipStat_GTT."Order Quantity invoiced" := SalesLine_LT."Quantity Invoiced";

                WhsShipLine_LT.Reset();
                WhsShipLine_LT.SetCurrentKey("Source Type", "Source Subtype", "Source No.", "Source Line No.");
                WhsShipLine_LT.SetRange("Source Type", 37);
                WhsShipLine_LT.SetRange("Source Subtype", 1);
                WhsShipLine_LT.SetRange("Source No.", SalesHeader_LT."No.");
                WhsShipLine_LT.CalcSums("Qty. Outstanding");
                TempSOToShipStat_GTT."Quantity in Whs.Shipm." := WhsShipLine_LT."Qty. Outstanding";

                TempSOToShipStat_GTT."Order Quantity not allocated" := TempSOToShipStat_GTT."Order Quantity Outstanding" -
                                                                   TempSOToShipStat_GTT."Quantity in Whs.Shipm.";

                PackageLine_LT.Reset();
                PackageLine_LT.SetCurrentKey("Source Type", "Source Subtype", "Source No.");
                PackageLine_LT.SetRange("Source Type", 37);
                PackageLine_LT.SetRange("Source Subtype", 1);
                PackageLine_LT.SetRange("Source No.", SalesHeader_LT."No.");
                PackageLine_LT.CalcSums(Quantity);
                TempSOToShipStat_GTT."Quantity in Whs.Shipm. Packed" := PackageLine_LT.Quantity;

                TempSOToShipStat_GTT."Quantity in Whs.Shipm. To Pack" := TempSOToShipStat_GTT."Quantity in Whs.Shipm." -
                                                                       TempSOToShipStat_GTT."Quantity in Whs.Shipm. Packed";

                TempSOToShipStat_GTT."Agent No." := SalesHeader_LT."BET FN Agent No";
                TempSOToShipStat_GTT.Status := SalesHeader_LT.Status;
                OnBeforeInsertTempSOToShipStat(SalesHeader_LT, SalesLine_LT, TempSOToShipStat_GTT, WhsShipLine_LT, PackageLine_LT);
                TempSOToShipStat_GTT.Insert();

            until SalesHeader_LT.Next() = 0;
            f.Close();
        end;
    end;

    local procedure ModifyTempRecord()
    begin
        TempSOToShipStat_GTT := Rec;
        TempSOToShipStat_GTT.Modify();
    end;

    procedure CalcValues()
    begin
        TempSOToShipStat_GTT.CalcSums("Order Quantity Total",
                                  "Order Quantity invoiced",
                                  "Quantity in Whs.Shipm.",
                                  "Order Quantity Outstanding",
                                  "Quantity in Whs.Shipm. Packed",
                                  "Quantity in Whs.Shipm. To Pack");
        Qty_G := TempSOToShipStat_GTT."Order Quantity Total";
        QtyAss_G := TempSOToShipStat_GTT."Quantity in Whs.Shipm.";
        PackedQty_G := TempSOToShipStat_GTT."Quantity in Whs.Shipm. Packed";
        NotPackedQty_G := TempSOToShipStat_GTT."Quantity in Whs.Shipm. To Pack";
        QtyInv_G := TempSOToShipStat_GTT."Order Quantity invoiced";
        OutstQty_G := TempSOToShipStat_GTT."Order Quantity Outstanding";
    end;

    #region IntegrationEvents
    [IntegrationEvent(false, false)]
    local procedure OnAfterSetSalesHeaderFilters(var SOToShipStat_PT: Record "BET FN Sales Ords Shp Stats"; var SalesHeader_LT: Record "Sales Header"; var SalesLine_LT: Record "Sales Line")
    begin

    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertTempSOToShipStat(var SalesHeader_LT: Record "Sales Header"; var SalesLine_LT: Record "Sales Line"; var TempSOToShipStat_GTT: Record "BET FN Sales Ords Shp Stats"; var WhsShipLine_LT: Record "Warehouse Shipment Line"; var PackageLine_LT: Record "BET FN Package Line")
    begin

    end;

    #endregion
}

