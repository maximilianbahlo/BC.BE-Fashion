/// <summary>
/// [sales-order-statistic]
/// Modules: 
/// </summary>
page 5232541 "BET FN Sales Order Statistic"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Sales Order Statistic';
    Editable = false;
    PageType = Worksheet;
    SourceTable = "BET FN Sales Order Statistic";
    SourceTableView = SORTING("Document No.", "Sell-to Customer No.");

    layout
    {
        area(content)
        {
            repeater(Control1140000)
            {
                ShowCaption = false;
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                }
                field("Sell-to Customer No."; Rec."Sell-to Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sell-to Customer No.';
                }
                field("Sell-to Customer Name"; Rec."Sell-to Customer Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sell-to Customer Name.';
                }
                field("Bill-to Customer No."; Rec."Bill-to Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bill-to Customer No.';
                    Visible = false;
                }
                field("Ship-to Code"; Rec."Ship-to Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Code.';
                }
                field("Ship-to Country/Region Code"; Rec."Ship-to Country/Region Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Country/Region Code.';
                }
                field("Agent No."; Rec."Agent No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Agent No.';
                }
                field("Order Season"; Rec."Order Season")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Season.';
                }
                field("Order Type (variable)"; Rec."Order Type (variable)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Type (variable).';
                }
                field("Shipment Date"; Rec."Shipment Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment Date.';
                }
                field("Latest Shipment Date"; Rec."Latest Shipment Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Latest Shipment Date.';
                }
                field("Cancel Reason Code"; Rec."Cancel Reason Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cancel Reason Code.';
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Code.';
                }
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field("No. 2"; Rec."No. 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No. 2.';
                    Visible = false;
                }
                field("Item Description"; Rec."Item Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Description.';
                }
                field(Brand; Rec.Brand)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Brand.';
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                }
                field("Amount (LCY)"; Rec."Amount (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount (LCY).';
                    BlankZero = true;
                }
                field("Quantity Outst. Order"; Rec."Quantity Outst. Order")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity Outst. Order.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                }
                field("Amount (LCY) Outst. Order"; Rec."Amount (LCY) Outst. Order")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount (LCY) Outst. Order.';
                    BlankZero = true;
                }
                field("Quantity Canceled Col"; Rec."Quantity Canceled")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity Canceled Col.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                }
                field("Amount (LCY) Canceled"; Rec."Amount (LCY) Canceled")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the canceled Amount (LCY).';
                    BlankZero = true;
                }
                field("Quantity Shipped Col"; Rec."Quantity Shipped")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity Shipped Col.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                }
                field("Amount (LCY) Shipped"; Rec."Amount (LCY) Shipped")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the shipped Amount (LCY).';
                    BlankZero = true;
                }
                field("Quantity Invoiced"; Rec."Quantity Invoiced")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the quantity that is already invoiced.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                }
                field("Amount (LCY) Invoiced"; Rec."Amount (LCY) Invoiced")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the invoiced Amount (LCY).';
                    BlankZero = true;
                }
                field("Quantity in Whs. Shipment"; Rec."Quantity in Whs. Shipment")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity in Warehouse Shipment.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                }
                field("Amount (LCY)  in Whs. Shipm."; Rec."Amount (LCY)  in Whs. Shipm.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount (LCY) in Warehouse Shipment.';
                    BlankZero = true;
                }
            }
            group(Total)
            {
                Caption = 'Total';
                fixed(Control1900075601)
                {
                    ShowCaption = false;
                    group(Control1902933701)
                    {
                        Caption = 'Total';
                        field("Quantity Total"; QuantityTotal_G)
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the total quantity.';
                            BlankZero = true;
                            Caption = 'Quantity';
                            DecimalPlaces = 0 : 2;
                            Editable = false;
                        }
                        field("Amount LCY Total"; AmountLCYTotal_G)
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the total Amount (LCY).';
                            BlankZero = true;
                            Caption = 'Amount (LCY)';
                            Editable = false;
                        }
                    }
                    group("Outst. Order")
                    {
                        Caption = 'Outst. Order';
                        field("Outst. Quantity Order"; OutstQuantityOrder_G)
                        {
                            ApplicationArea = All;
                            Caption = 'Outst. Quantity Order';
                            Tooltip = 'Specifies the quantity of outstanding orders.';
                            BlankZero = true;
                            DecimalPlaces = 0 : 2;
                            Editable = false;
                        }
                        field("Amount LCY Outst. Order"; AmountLCYOutstOrder_G)
                        {
                            ApplicationArea = All;
                            Caption = 'Amount LCY Outst. Order';
                            Tooltip = 'Specifies the Amount (LCY) of outstanding orders.';
                            BlankZero = true;
                            Editable = false;
                        }
                    }
                    group(Canceled)
                    {
                        Caption = 'Canceled';
                        field("Quantity Canceled"; QuantityCanceled_G)
                        {
                            ApplicationArea = All;
                            Caption = 'Quantity Canceled';
                            Tooltip = 'Specifies the canceled quantity.';
                            BlankZero = true;
                            DecimalPlaces = 0 : 2;
                            Editable = false;
                        }
                        field("Amount LCY Canceled"; AmountLCYCanceled_G)
                        {
                            ApplicationArea = All;
                            Caption = 'Amount LCY Canceled';
                            Tooltip = 'Specifies the canceled Amount (LCY).';
                            BlankZero = true;
                            Editable = false;
                        }
                    }
                    group(Shipped)
                    {
                        Caption = 'Shipped';
                        field("Quantity Shipped"; QuantityShipped_G)
                        {
                            Caption = 'Quantity Shipped';

                            Tooltip = 'Specifies the shipped Quantity.';
                            BlankZero = true;
                            DecimalPlaces = 0 : 2;
                            Editable = false;
                            ApplicationArea = All;
                        }
                        field("Amount LCY Shipped"; AmountLCYShipped_G)
                        {
                            Caption = 'Amount LCY Shipped';

                            Tooltip = 'Specifies the shipped Amount (LCY).';
                            BlankZero = true;
                            Editable = false;
                            ApplicationArea = All;
                        }
                    }
                    group(Invoiced)
                    {
                        Caption = 'Invoiced';
                        field("Quantity Invoiced Col"; QuantityInvoiced_G)
                        {
                            Caption = 'Quantity';

                            Tooltip = 'Specifies the invoiced quantity.';
                            BlankZero = true;
                            DecimalPlaces = 0 : 2;
                            Editable = false;
                            ApplicationArea = All;
                        }
                        field("Amount LCY Invoiced"; AmountLCYInvoiced_G)
                        {
                            Caption = 'Amount LCY Invoiced';

                            Tooltip = 'Specifies the invoiced Amount (LCY).';
                            BlankZero = true;
                            Editable = false;
                            ApplicationArea = All;
                        }
                    }
                    group("Whs. Ship.")
                    {
                        Caption = 'Whs. Ship.';
                        field("Quantity In Whse. Shipm."; QuantityInWhsShipm_G)
                        {
                            Caption = 'Quantity In Whse. Shipm.';

                            Tooltip = 'Specifies the Quantity in Warehouse Shipments.';
                            BlankZero = true;
                            DecimalPlaces = 0 : 2;
                            Editable = false;
                            ApplicationArea = All;
                        }
                        field("Amount LCY In Whse. Shipm."; AmountLCYInWhsShipm_G)
                        {
                            Caption = 'Amount LCY In Whse. Shipm.';

                            Tooltip = 'Specifies the Amount (LCY) in Warehouse Shipments.';
                            BlankZero = true;
                            Editable = false;
                            ApplicationArea = All;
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
            group("&Order Statistic")
            {
                Caption = '&Order Statistic';
                action("Show Order")
                {
                    ApplicationArea = All;
                    Caption = 'Show Order';
                    Tooltip = 'Show Order';
                    Image = View;
                    ShortCutKey = 'Shift+F7';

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
                action("Show Order Lines")
                {
                    ApplicationArea = All;
                    Caption = 'Show Order Lines';
                    Tooltip = 'Show Order Lines';
                    Image = SourceDocLine;

                    trigger OnAction()
                    var
                        SalesLine_LT: Record "Sales Line";
                    begin
                        SalesLine_LT.Reset();
                        SalesLine_LT.SetCurrentKey("No.", "Variant Code", "Location Code", "Shipment Date", Type, "BET FN Latest Shipment Date");
                        SalesLine_LT.SetRange("Document Type", Rec."Document Type");
                        SalesLine_LT.SetRange("Document No.", Rec."Document No.");
                        SalesLine_LT.SetRange("Sell-to Customer No.", Rec."Sell-to Customer No.");
                        SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
                        SalesLine_LT.SetRange("No.", Rec."No.");
                        SalesLine_LT.SetRange("BET FN Colour", Rec.Colour);
                        SalesLine_LT.SetRange("BET FN Size Run", Rec."Size Run");
                        Page.RunModal(Page::"Sales Orders", SalesLine_LT);
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Show Order_Promoted"; "Show Order")
                {
                }
                actionref("Show Order Lines_Promoted"; "Show Order Lines")
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        CalcValues();
    end;

    trigger OnFindRecord(Which: Text): Boolean
    var
        Found_L: Boolean;
    begin
        TempSOStat_GTT.Copy(Rec);
        Found_L := TempSOStat_GTT.Find(Which);
        Rec := TempSOStat_GTT;
        exit(Found_L);
    end;

    trigger OnNextRecord(Steps: Integer): Integer
    var
        ResultSteps_L: Integer;
    begin
        TempSOStat_GTT.Copy(Rec);
        ResultSteps_L := TempSOStat_GTT.Next(Steps);
        Rec := TempSOStat_GTT;

        if ResultSteps_L = 0 then
            CalcValues();

        exit(ResultSteps_L);
    end;

    var
        TempSOStat_GTT: Record "BET FN Sales Order Statistic" temporary;
        QuantityTotal_G: Decimal;
        QuantityCanceled_G: Decimal;
        QuantityShipped_G: Decimal;
        QuantityInvoiced_G: Decimal;
        QuantityInWhsShipm_G: Decimal;
        OutstQuantityOrder_G: Decimal;
        AmountLCYTotal_G: Decimal;
        AmountLCYCanceled_G: Decimal;
        AmountLCYShipped_G: Decimal;
        AmountLCYInvoiced_G: Decimal;
        AmountLCYInWhsShipm_G: Decimal;
        AmountLCYOutstOrder_G: Decimal;

    procedure CreateLines(var SOStatTmp_PT: Record "BET FN Sales Order Statistic")
    var
    // SalesLine_LT: Record "Sales Line";
    // Customer_LT: Record Customer;
    // Item_LT: Record Item;
    // OrderType_LT: Record "Order Type";
    // SalesOrderStatisticBuffer_LT: Record "Sales Order Statistic";
    // Window_L: Dialog;
    // EntryNo_L: Integer;
    // Index_L: Integer;
    // Count_L: Integer;
    // DecimalBuffer_L: Decimal;
    // CalcOrderStatLbl: Label 'Calculate Orderstatistic @1@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@';
    // InsertFilterErr: Label 'Please insert a filter.';
    begin
        Error('Procedure currently not used');
        // if SOStatTmp_PT.GetFilters() = '' then
        //     Error(InsertFilterErr);

        // SalesLine_LT.Reset();
        // SalesLine_LT.SetRange("Document Type", SalesLine_LT."Document Type"::Order);
        // SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);

        // SalesLine_LT.SetFilter("Document No.", SOStatTmp_PT.GetFilter("Document No. Filter"));
        // SalesLine_LT.SetFilter("No.", SOStatTmp_PT.GetFilter("Item No. Filter"));
        // SalesLine_LT.SetFilter("Sell-to Customer No.", SOStatTmp_PT.GetFilter("Sell-to Customer No. Filter"));
        // SalesLine_LT.SetFilter("Location Code", SOStatTmp_PT.GetFilter("Location Code Filter"));
        // SalesLine_LT.SetFilter("Order Type (variable)", SOStatTmp_PT.GetFilter("Order Type (var.) Filter"));
        // SalesLine_LT.SetFilter("Shipment Date", SOStatTmp_PT.GetFilter("Whs. Shipment Date Filter"));
        // SalesLine_LT.SetFilter("Agent No.", SOStatTmp_PT.GetFilter("Agent Filter"));
        // SalesLine_LT.SetFilter("Order Season", SOStatTmp_PT.GetFilter("Order Season Filter"));
        // SalesLine_LT.SetFilter(Brand, SOStatTmp_PT.GetFilter("Brand Filter"));
        // SalesLine_LT.SetFilter("Latest Shipment Date", SOStatTmp_PT.GetFilter("LatestWhs. Shipment DateFilter"));
        // SalesLine_LT.SetFilter("Cancel Reason Code", SOStatTmp_PT.GetFilter("Cancel Reason Filter"));

        // if Evaluate(SalesOrderStatisticBuffer_LT."Status Filter", SOStatTmp_PT.GetFilter("Status Filter")) then begin
        //     case SalesOrderStatisticBuffer_LT."Status Filter" of
        //         SalesOrderStatisticBuffer_LT."Status Filter"::Open:
        //             SalesLine_LT.SetRange(Status, SalesLine_LT.Status::Open);
        //         SalesOrderStatisticBuffer_LT."Status Filter"::Released:
        //             SalesLine_LT.SetRange(Status, SalesLine_LT.Status::Released);
        //     end;
        // end;

        // // Sortierung
        // if SOStatTmp_PT.GetFilter("Location Code Filter") <> '' then
        //     // SalesLine_LT.SetCurrentKey("Location Code","Shipment Date",Type);
        //     SalesLine_LT.SetCurrentKey("Document Type", "Document No.", "Location Code");

        // if SOStatTmp_PT.GetFilter("Agent Filter") <> '' then
        //     // SalesLine_LT.SetCurrentKey("Agent No.","Sell-to Customer No.");

        //     if SOStatTmp_PT.GetFilter("Order Type (var.) Filter") <> '' then
        //         SalesLine_LT.SetCurrentKey("No.", "Order Type (variable)");

        // if SOStatTmp_PT.GetFilter("Whs. Shipment Date Filter") <> '' then
        //     SalesLine_LT.SetCurrentKey("Location Code", "Shipment Date", Type);

        // if SOStatTmp_PT.GetFilter("Item No. Filter") <> '' then
        //     SalesLine_LT.SetCurrentKey(Type, "No.", "Variant Code", "Drop Shipment", "Location Code", "Document Type", "Shipment Date");

        // if SOStatTmp_PT.GetFilter("Sell-to Customer No. Filter") <> '' then
        //     // SalesLine_LT.SetCurrentKey("Sell-to Customer No.","Document Type",Type);
        //     SalesLine_LT.SetCurrentKey("Document Type", "Sell-to Customer No.");

        // if SOStatTmp_PT.GetFilter("Document No. Filter") <> '' then
        //     SalesLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");

        // if SalesLine_LT.Find('-') then begin
        //     Window_L.Open(CalcOrderStatLbl);
        //     Count_L := SalesLine_LT.Count();
        //     repeat
        //         Index_L := Index_L + 1;
        //         if (Index_L / 100) = Round(Index_L / 100) then
        //             Window_L.Update(1, Round(Index_L / Count_L * 10000, 1));

        //         TempSOStat_GTT.Reset();
        //         TempSOStat_GTT.SetRange("Document Type", SalesLine_LT."Document Type");
        //         TempSOStat_GTT.SetRange("Document No.", SalesLine_LT."Document No.");
        //         TempSOStat_GTT.SetRange("No.", SalesLine_LT."No.");
        //         TempSOStat_GTT.SetRange(Colour, SalesLine_LT.Colour);
        //         TempSOStat_GTT.SetRange("Size Run", SalesLine_LT."Size Run");
        //         TempSOStat_GTT.SetRange("Shipment Date", SalesLine_LT."Shipment Date");
        //         TempSOStat_GTT.SetRange("Latest Shipment Date", SalesLine_LT."Latest Shipment Date");
        //         TempSOStat_GTT.SetRange("Cancel Reason Code", SalesLine_LT."Cancel Reason Code");
        //         TempSOStat_GTT.SetRange("Order Season", SalesLine_LT."Order Season");
        //         TempSOStat_GTT.SetRange("Bill-to Customer No.", SalesLine_LT."Bill-to Customer No.");

        //         if not TempSOStat_GTT.FindFirst() then begin
        //             EntryNo_L := EntryNo_L + 1;
        //             TempSOStat_GTT.Init();
        //             TempSOStat_GTT."Entry No." := EntryNo_L;
        //             TempSOStat_GTT."Document Type" := SalesLine_LT."Document Type";
        //             TempSOStat_GTT."Document No." := SalesLine_LT."Document No.";
        //             TempSOStat_GTT."No." := SalesLine_LT."No.";
        //             TempSOStat_GTT.Colour := SalesLine_LT.Colour;
        //             TempSOStat_GTT."Size Run" := SalesLine_LT."Size Run";
        //             TempSOStat_GTT."Shipment Date" := SalesLine_LT."Shipment Date";
        //             TempSOStat_GTT."Latest Shipment Date" := SalesLine_LT."Latest Shipment Date";
        //             TempSOStat_GTT."Cancel Reason Code" := SalesLine_LT."Cancel Reason Code";
        //             TempSOStat_GTT."Order Season" := SalesLine_LT."Order Season";
        //             TempSOStat_GTT."Bill-to Customer No." := SalesLine_LT."Bill-to Customer No.";

        //             Customer_LT.Reset();
        //             Customer_LT.Get(SalesLine_LT."Sell-to Customer No.");
        //             TempSOStat_GTT."Sell-to Customer Name" := Customer_LT.Name;
        //             TempSOStat_GTT."Sell-to Customer No." := SalesLine_LT."Sell-to Customer No.";
        //             TempSOStat_GTT."Location Code" := SalesLine_LT."Location Code";
        //             TempSOStat_GTT.Brand := SalesLine_LT.Brand;
        //             TempSOStat_GTT."Item Description" := SalesLine_LT.Description;
        //             TempSOStat_GTT."Colour Description" := SalesLine_LT."Colour Description";

        //             Item_LT.Reset();
        //             Item_LT.Get(SalesLine_LT."No.");
        //             TempSOStat_GTT."No. 2" := Item_LT."No. 2";

        //             OrderType_LT.Reset();
        //             if SalesLine_LT."Order Type (variable)" <> '' then
        //                 OrderType_LT.Get(OrderType_LT.Type::Sale, SalesLine_LT."Order Type (variable)");

        //             TempSOStat_GTT."Order Type Description" := OrderType_LT.Description;
        //             TempSOStat_GTT."Order Type (variable)" := SalesLine_LT."Order Type (variable)";
        //             TempSOStat_GTT."Agent No." := SalesLine_LT."Agent No.";
        //             TempSOStat_GTT."Item Category Code" := SalesLine_LT."Item Category Code";
        //             TempSOStat_GTT."Ship-to Country/Region Code" := SalesLine_LT."Ship-to Country/Region Code";
        //             TempSOStat_GTT."Ship-to Code" := SalesLine_LT."Ship-to Code";

        //             TempSOStat_GTT.Insert();
        //         end;

        //         DecimalBuffer_L := 0;
        //         if SalesLine_LT.Quantity <> 0 then
        //             DecimalBuffer_L := SalesLine_LT."Amount (LCY)" / SalesLine_LT.Quantity;

        //         TempSOStat_GTT.Quantity := TempSOStat_GTT.Quantity + SalesLine_LT.Quantity;
        //         TempSOStat_GTT."Amount (LCY)" := TempSOStat_GTT."Amount (LCY)" + SalesLine_LT."Amount (LCY)";

        //         TempSOStat_GTT."Quantity Canceled" := TempSOStat_GTT."Quantity Canceled" + SalesLine_LT."Canceled Quantity";
        //         TempSOStat_GTT."Amount (LCY) Canceled" := TempSOStat_GTT."Amount (LCY) Canceled" + SalesLine_LT."Canceled Amount (LCY)";

        //         TempSOStat_GTT."Quantity Shipped" := TempSOStat_GTT."Quantity Shipped" + SalesLine_LT."Quantity Shipped";
        //         TempSOStat_GTT."Amount (LCY) Shipped" := TempSOStat_GTT."Amount (LCY) Shipped" + DecimalBuffer_L * SalesLine_LT."Quantity Shipped"
        //     ;

        //         TempSOStat_GTT."Quantity Invoiced" := TempSOStat_GTT."Quantity Invoiced" + SalesLine_LT."Quantity Invoiced";
        //         TempSOStat_GTT."Amount (LCY) Invoiced" := TempSOStat_GTT."Amount (LCY) Invoiced" +
        //                                                 DecimalBuffer_L * SalesLine_LT."Quantity Invoiced";

        //         SalesLine_LT.CalcFields("Outst. Qty. in Warehouse");
        //         TempSOStat_GTT."Quantity in Whs. Shipment" := TempSOStat_GTT."Quantity in Whs. Shipment" + SalesLine_LT."Outst. Qty. in Warehouse"
        //     ;
        //         TempSOStat_GTT."Amount (LCY)  in Whs. Shipm." := TempSOStat_GTT."Amount (LCY)  in Whs. Shipm." +
        //                                                        DecimalBuffer_L * SalesLine_LT."Outst. Qty. in Warehouse";

        //         TempSOStat_GTT."Quantity Outst. Order" := TempSOStat_GTT."Quantity Outst. Order" + SalesLine_LT."Outstanding Quantity";
        //         TempSOStat_GTT."Amount (LCY) Outst. Order" := TempSOStat_GTT."Amount (LCY) Outst. Order" +
        //                                                     DecimalBuffer_L * SalesLine_LT."Outstanding Quantity";
        //         TempSOStat_GTT.Modify();
        //     until SalesLine_LT.Next() = 0;
        //     Window_L.Close();
        // end;
        // TempSOStat_GTT.Reset();
    end;

    procedure CreateLinesFromPrecalculation(var SOStatTmp_PT: Record "BET FN Sales Order Statistic")
    var
    // SalesOrderStatistic_LT: Record "Sales Order Statistic";
    // SalesOrderStatisticBuffer_LT: Record "Sales Order Statistic";
    // Window_L: Dialog;
    // Index_L: Integer;
    // Count_L: Integer;
    // DecimalBuffer_L: Decimal;
    // BooleanBuffer_L: Boolean;
    // CalcOrderStatLbl: Label 'Calculate Orderstatistic @1@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@';
    begin
        Error('Procedure currently not used');
        //         SalesOrderStatistic_LT.Reset();
        //         SalesOrderStatistic_LT.LockTable();
        //         BooleanBuffer_L := SalesOrderStatistic_LT.FindFirst();

        //         Commit();

        //         SalesOrderStatistic_LT.Reset();

        //         SalesOrderStatistic_LT.SetFilter("Document No.", SOStatTmp_PT.GetFilter("Document No. Filter"));
        //         SalesOrderStatistic_LT.SetFilter("No.", SOStatTmp_PT.GetFilter("Item No. Filter"));
        //         SalesOrderStatistic_LT.SetFilter("Sell-to Customer No.", SOStatTmp_PT.GetFilter("Sell-to Customer No. Filter"));
        //         SalesOrderStatistic_LT.SetFilter("Location Code", SOStatTmp_PT.GetFilter("Location Code Filter"));
        //         SalesOrderStatistic_LT.SetFilter("Order Type (variable)", SOStatTmp_PT.GetFilter("Order Type (var.) Filter"));
        //         SalesOrderStatistic_LT.SetFilter("Shipment Date", SOStatTmp_PT.GetFilter("Whs. Shipment Date Filter"));
        //         SalesOrderStatistic_LT.SetFilter("Agent No.", SOStatTmp_PT.GetFilter("Agent Filter"));
        //         SalesOrderStatistic_LT.SetFilter("Order Season", SOStatTmp_PT.GetFilter("Order Season Filter"));
        //         SalesOrderStatistic_LT.SetFilter(Brand, SOStatTmp_PT.GetFilter("Brand Filter"));
        //         SalesOrderStatistic_LT.SetFilter("Latest Shipment Date", SOStatTmp_PT.GetFilter("LatestWhs. Shipment DateFilter"));
        //         SalesOrderStatistic_LT.SetFilter("Cancel Reason Code", SOStatTmp_PT.GetFilter("Cancel Reason Filter"));

        //         if Evaluate(SalesOrderStatisticBuffer_LT."Status Filter", SOStatTmp_PT.GetFilter("Status Filter")) then begin
        //             case SalesOrderStatisticBuffer_LT."Status Filter" of
        //                 SalesOrderStatisticBuffer_LT."Status Filter"::Open:
        //                     SalesOrderStatistic_LT.SetRange(Status,
        // SalesOrderStatistic_LT.Status::Open);
        //                 SalesOrderStatisticBuffer_LT."Status Filter"::Released:
        //                     SalesOrderStatistic_LT.SetRange(Status,
        // SalesOrderStatistic_LT.Status::Released);
        //             end;
        //         end;

        //         if SOStatTmp_PT.GetFilter("Agent Filter") <> '' then
        //             SalesOrderStatistic_LT.SetCurrentKey("Agent No.");

        //         if SOStatTmp_PT.GetFilter("Item No. Filter") <> '' then
        //             SalesOrderStatistic_LT.SetCurrentKey("No.");

        //         if SOStatTmp_PT.GetFilter("Sell-to Customer No. Filter") <> '' then
        //             SalesOrderStatistic_LT.SetCurrentKey("Sell-to Customer No.");

        //         if SOStatTmp_PT.GetFilter("Document No. Filter") <> '' then
        //             SalesOrderStatistic_LT.SetCurrentKey("Document No.");

        //         if SalesOrderStatistic_LT.Find('-') then begin
        //             Window_L.Open(CalcOrderStatLbl);
        //             Count_L := SalesOrderStatistic_LT.Count();
        //             repeat
        //                 TempSOStat_GTT.Init();
        //                 TempSOStat_GTT.TransferFields(SalesOrderStatistic_LT);

        //                 DecimalBuffer_L := 0;
        //                 if SalesOrderStatistic_LT.Quantity <> 0 then
        //                     DecimalBuffer_L := SalesOrderStatistic_LT."Amount (LCY)" / SalesOrderStatistic_LT.Quantity;

        //                 TempSOStat_GTT."Amount (LCY) Shipped" := DecimalBuffer_L * SalesOrderStatistic_LT."Quantity Shipped";
        //                 TempSOStat_GTT."Amount (LCY) Invoiced" := DecimalBuffer_L * SalesOrderStatistic_LT."Quantity Invoiced";
        //                 TempSOStat_GTT."Amount (LCY)  in Whs. Shipm." := DecimalBuffer_L * SalesOrderStatistic_LT."Quantity in Whs. Shipment";
        //                 TempSOStat_GTT."Amount (LCY) Outst. Order" := DecimalBuffer_L * SalesOrderStatistic_LT."Quantity Outst. Order";
        //                 TempSOStat_GTT.Insert();

        //                 Index_L := Index_L + 1;
        //                 if (Index_L / 100) = Round(Index_L / 100) then
        //                     Window_L.Update(1, Round(Index_L / Count_L * 10000, 1));
        //             until SalesOrderStatistic_LT.Next() = 0;
        //             Window_L.Close();
        //         end;
    end;

    procedure CalcValues()
    begin
        TempSOStat_GTT.CalcSums(Quantity, "Quantity Canceled", "Quantity Shipped", "Quantity Invoiced", "Quantity in Whs. Shipment",
                             "Quantity Outst. Order", "Amount (LCY)", "Amount (LCY) Canceled", "Amount (LCY) Shipped",
                             "Amount (LCY) Invoiced", "Amount (LCY)  in Whs. Shipm.", "Amount (LCY) Outst. Order");
        QuantityTotal_G := TempSOStat_GTT.Quantity;
        QuantityCanceled_G := TempSOStat_GTT."Quantity Canceled";
        QuantityShipped_G := TempSOStat_GTT."Quantity Shipped";
        QuantityInvoiced_G := TempSOStat_GTT."Quantity Invoiced";
        QuantityInWhsShipm_G := TempSOStat_GTT."Quantity in Whs. Shipment";
        OutstQuantityOrder_G := TempSOStat_GTT."Quantity Outst. Order";

        AmountLCYTotal_G := TempSOStat_GTT."Amount (LCY)";
        AmountLCYCanceled_G := TempSOStat_GTT."Amount (LCY) Canceled";
        AmountLCYShipped_G := TempSOStat_GTT."Amount (LCY) Shipped";
        AmountLCYInvoiced_G := TempSOStat_GTT."Amount (LCY) Invoiced";
        AmountLCYInWhsShipm_G := TempSOStat_GTT."Amount (LCY)  in Whs. Shipm.";
        AmountLCYOutstOrder_G := TempSOStat_GTT."Amount (LCY) Outst. Order";
    end;

    procedure CopyTempRec(var SalesOrderStatistic_PT: Record "BET FN Sales Order Statistic")
    begin
        TempSOStat_GTT.Copy(SalesOrderStatistic_PT, true);
    end;
}

