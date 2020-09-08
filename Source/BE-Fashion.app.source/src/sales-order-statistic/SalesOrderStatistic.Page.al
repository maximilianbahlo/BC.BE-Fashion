page 5232541 "Sales Order Statistic"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Order Statistic';
    Editable = false;
    PageType = Worksheet;
    SourceTable = "Sales Order Statistic";
    SourceTableView = SORTING("Document No.", "Sell-to Customer No.");

    layout
    {
        area(content)
        {
            repeater(Control1140000)
            {
                ShowCaption = false;
                field("Document No."; "Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                }
                field("Sell-to Customer No."; "Sell-to Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sell-to Customer No.';
                }
                field("Sell-to Customer Name"; "Sell-to Customer Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sell-to Customer Name.';
                }
                field("Bill-to Customer No."; "Bill-to Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bill-to Customer No.';
                    Visible = false;
                }
                field("Ship-to Code"; "Ship-to Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Code.';
                }
                field("Ship-to Country/Region Code"; "Ship-to Country/Region Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ship-to Country/Region Code.';
                }
                field("Agent No."; "Agent No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Agent No.';
                }
                field("Order Season"; "Order Season")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Season.';
                }
                field("Order Type (variable)"; "Order Type (variable)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Type (variable).';
                }
                field("Shipment Date"; "Shipment Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment Date.';
                }
                field("Latest Shipment Date"; "Latest Shipment Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Latest Shipment Date.';
                }
                field("Cancel Reason Code"; "Cancel Reason Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cancel Reason Code.';
                }
                field("Item Category Code"; "Item Category Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Code.';
                }
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field("No. 2"; "No. 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No. 2.';
                    Visible = false;
                }
                field("Item Description"; "Item Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Description.';
                }
                field(Brand; Brand)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Brand.';
                }
                field(Colour; Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                }
                field("Colour Description"; "Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                }
                field("Size Run"; "Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                }
                field("Location Code"; "Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                }
                field("Amount (LCY)"; "Amount (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount (LCY).';
                    BlankZero = true;
                }
                field("Quantity Outst. Order"; "Quantity Outst. Order")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity Outst. Order.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                }
                field("Amount (LCY) Outst. Order"; "Amount (LCY) Outst. Order")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount (LCY) Outst. Order.';
                    BlankZero = true;
                }
                field("Quantity Canceled Col"; "Quantity Canceled")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity Canceled Col.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                }
                field("Amount (LCY) Canceled"; "Amount (LCY) Canceled")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the canceled Amount (LCY).';
                    BlankZero = true;
                }
                field("Quantity Shipped Col"; "Quantity Shipped")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity Shipped Col.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                }
                field("Amount (LCY) Shipped"; "Amount (LCY) Shipped")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the shipped Amount (LCY).';
                    BlankZero = true;
                }
                field("Quantity Invoiced"; "Quantity Invoiced")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the quantity that is already invoiced.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                }
                field("Amount (LCY) Invoiced"; "Amount (LCY) Invoiced")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the invoiced Amount (LCY).';
                    BlankZero = true;
                }
                field("Quantity in Whs. Shipment"; "Quantity in Whs. Shipment")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity in Warehouse Shipment.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                }
                field("Amount (LCY)  in Whs. Shipm."; "Amount (LCY)  in Whs. Shipm.")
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
                        }
                        field("Amount LCY Shipped"; AmountLCYShipped_G)
                        {
                            Caption = 'Amount LCY Shipped';
                         
                            Tooltip = 'Specifies the shipped Amount (LCY).';
                            BlankZero = true;
                            Editable = false;
                        }
                    }
                    group(Invoiced)
                    {
                        Caption = 'Invoiced';
                        field("Quantity Invoiced Col"; QuantityInvoiced_G)
                        {
                            Caption = 'Quantity Invoiced Col';
                         
                            Tooltip = 'Specifies the Quantity Invoiced Col.';
                            BlankZero = true;
                            DecimalPlaces = 0 : 2;
                            Editable = false;
                        }
                        field("Amount LCY Invoiced"; AmountLCYInvoiced_G)
                        {
                            Caption = 'Amount LCY Invoiced';
                         
                            Tooltip = 'Specifies the invoiced Amount (LCY).';
                            BlankZero = true;
                            Editable = false;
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
                        }
                        field("Amount LCY In Whse. Shipm."; AmountLCYInWhsShipm_G)
                        {
                            Caption = 'Amount LCY In Whse. Shipm.';
                         
                            Tooltip = 'Specifies the Amount (LCY) in Warehouse Shipments.';
                            BlankZero = true;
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
            group("&Order Statistic")
            {
                Caption = '&Order Statistic';
                action("Show Order")
                {
                    ApplicationArea = All;
                    Caption = 'Show Order';
                    Tooltip = 'Show Order';
                    Image = View;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;
                    ShortCutKey = 'Shift+F7';

                    trigger OnAction()
                    var
                        SalesHeader_LT: Record "Sales Header";
                    begin
                        SalesHeader_LT.Reset();
                        SalesHeader_LT.SetRange("Document Type", "Document Type");
                        SalesHeader_LT.SetRange("No.", "Document No.");
                        Page.RunModal(Page::"Sales Order", SalesHeader_LT);
                    end;
                }
                action("Show Order Lines")
                {
                    ApplicationArea = All;
                    Caption = 'Show Order Lines';
                    Tooltip = 'Show Order Lines';
                    Image = SourceDocLine;
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

                    trigger OnAction()
                    var
                        SalesLine_LT: Record "Sales Line";
                    begin
                        SalesLine_LT.Reset();
                        SalesLine_LT.SetCurrentKey("No.", "Variant Code", "Location Code", "Shipment Date", Type, "Latest Shipment Date");
                        SalesLine_LT.SetRange("Document Type", "Document Type");
                        SalesLine_LT.SetRange("Document No.", "Document No.");
                        SalesLine_LT.SetRange("Sell-to Customer No.", "Sell-to Customer No.");
                        SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
                        SalesLine_LT.SetRange("No.", "No.");
                        SalesLine_LT.SetRange(Colour, Colour);
                        SalesLine_LT.SetRange("Size Run", "Size Run");
                        Page.RunModal(Page::"Sales Orders", SalesLine_LT);
                    end;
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
        SOStatTmp_GT.Copy(Rec);
        Found_L := SOStatTmp_GT.Find(Which);
        Rec := SOStatTmp_GT;
        exit(Found_L);
    end;

    trigger OnNextRecord(Steps: Integer): Integer
    var
        ResultSteps_L: Integer;
    begin
        SOStatTmp_GT.Copy(Rec);
        ResultSteps_L := SOStatTmp_GT.Next(Steps);
        Rec := SOStatTmp_GT;

        if ResultSteps_L = 0 then
            CalcValues();

        exit(ResultSteps_L);
    end;

    var
        SOStatTmp_GT: Record "Sales Order Statistic" temporary;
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

    [Scope('OnPrem')]
    procedure CreateLines(var SOStatTmp_PT: Record "Sales Order Statistic")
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

        //         SOStatTmp_GT.Reset();
        //         SOStatTmp_GT.SetRange("Document Type", SalesLine_LT."Document Type");
        //         SOStatTmp_GT.SetRange("Document No.", SalesLine_LT."Document No.");
        //         SOStatTmp_GT.SetRange("No.", SalesLine_LT."No.");
        //         SOStatTmp_GT.SetRange(Colour, SalesLine_LT.Colour);
        //         SOStatTmp_GT.SetRange("Size Run", SalesLine_LT."Size Run");
        //         SOStatTmp_GT.SetRange("Shipment Date", SalesLine_LT."Shipment Date");
        //         SOStatTmp_GT.SetRange("Latest Shipment Date", SalesLine_LT."Latest Shipment Date");
        //         SOStatTmp_GT.SetRange("Cancel Reason Code", SalesLine_LT."Cancel Reason Code");
        //         SOStatTmp_GT.SetRange("Order Season", SalesLine_LT."Order Season");
        //         SOStatTmp_GT.SetRange("Bill-to Customer No.", SalesLine_LT."Bill-to Customer No.");

        //         if not SOStatTmp_GT.FindFirst() then begin
        //             EntryNo_L := EntryNo_L + 1;
        //             SOStatTmp_GT.Init();
        //             SOStatTmp_GT."Entry No." := EntryNo_L;
        //             SOStatTmp_GT."Document Type" := SalesLine_LT."Document Type";
        //             SOStatTmp_GT."Document No." := SalesLine_LT."Document No.";
        //             SOStatTmp_GT."No." := SalesLine_LT."No.";
        //             SOStatTmp_GT.Colour := SalesLine_LT.Colour;
        //             SOStatTmp_GT."Size Run" := SalesLine_LT."Size Run";
        //             SOStatTmp_GT."Shipment Date" := SalesLine_LT."Shipment Date";
        //             SOStatTmp_GT."Latest Shipment Date" := SalesLine_LT."Latest Shipment Date";
        //             SOStatTmp_GT."Cancel Reason Code" := SalesLine_LT."Cancel Reason Code";
        //             SOStatTmp_GT."Order Season" := SalesLine_LT."Order Season";
        //             SOStatTmp_GT."Bill-to Customer No." := SalesLine_LT."Bill-to Customer No.";

        //             Customer_LT.Reset();
        //             Customer_LT.Get(SalesLine_LT."Sell-to Customer No.");
        //             SOStatTmp_GT."Sell-to Customer Name" := Customer_LT.Name;
        //             SOStatTmp_GT."Sell-to Customer No." := SalesLine_LT."Sell-to Customer No.";
        //             SOStatTmp_GT."Location Code" := SalesLine_LT."Location Code";
        //             SOStatTmp_GT.Brand := SalesLine_LT.Brand;
        //             SOStatTmp_GT."Item Description" := SalesLine_LT.Description;
        //             SOStatTmp_GT."Colour Description" := SalesLine_LT."Colour Description";

        //             Item_LT.Reset();
        //             Item_LT.Get(SalesLine_LT."No.");
        //             SOStatTmp_GT."No. 2" := Item_LT."No. 2";

        //             OrderType_LT.Reset();
        //             if SalesLine_LT."Order Type (variable)" <> '' then
        //                 OrderType_LT.Get(OrderType_LT.Type::Sale, SalesLine_LT."Order Type (variable)");

        //             SOStatTmp_GT."Order Type Description" := OrderType_LT.Description;
        //             SOStatTmp_GT."Order Type (variable)" := SalesLine_LT."Order Type (variable)";
        //             SOStatTmp_GT."Agent No." := SalesLine_LT."Agent No.";
        //             SOStatTmp_GT."Item Category Code" := SalesLine_LT."Item Category Code";
        //             SOStatTmp_GT."Ship-to Country/Region Code" := SalesLine_LT."Ship-to Country/Region Code";
        //             SOStatTmp_GT."Ship-to Code" := SalesLine_LT."Ship-to Code";

        //             SOStatTmp_GT.Insert();
        //         end;

        //         DecimalBuffer_L := 0;
        //         if SalesLine_LT.Quantity <> 0 then
        //             DecimalBuffer_L := SalesLine_LT."Amount (LCY)" / SalesLine_LT.Quantity;

        //         SOStatTmp_GT.Quantity := SOStatTmp_GT.Quantity + SalesLine_LT.Quantity;
        //         SOStatTmp_GT."Amount (LCY)" := SOStatTmp_GT."Amount (LCY)" + SalesLine_LT."Amount (LCY)";

        //         SOStatTmp_GT."Quantity Canceled" := SOStatTmp_GT."Quantity Canceled" + SalesLine_LT."Canceled Quantity";
        //         SOStatTmp_GT."Amount (LCY) Canceled" := SOStatTmp_GT."Amount (LCY) Canceled" + SalesLine_LT."Canceled Amount (LCY)";

        //         SOStatTmp_GT."Quantity Shipped" := SOStatTmp_GT."Quantity Shipped" + SalesLine_LT."Quantity Shipped";
        //         SOStatTmp_GT."Amount (LCY) Shipped" := SOStatTmp_GT."Amount (LCY) Shipped" + DecimalBuffer_L * SalesLine_LT."Quantity Shipped"
        //     ;

        //         SOStatTmp_GT."Quantity Invoiced" := SOStatTmp_GT."Quantity Invoiced" + SalesLine_LT."Quantity Invoiced";
        //         SOStatTmp_GT."Amount (LCY) Invoiced" := SOStatTmp_GT."Amount (LCY) Invoiced" +
        //                                                 DecimalBuffer_L * SalesLine_LT."Quantity Invoiced";

        //         SalesLine_LT.CalcFields("Outst. Qty. in Warehouse");
        //         SOStatTmp_GT."Quantity in Whs. Shipment" := SOStatTmp_GT."Quantity in Whs. Shipment" + SalesLine_LT."Outst. Qty. in Warehouse"
        //     ;
        //         SOStatTmp_GT."Amount (LCY)  in Whs. Shipm." := SOStatTmp_GT."Amount (LCY)  in Whs. Shipm." +
        //                                                        DecimalBuffer_L * SalesLine_LT."Outst. Qty. in Warehouse";

        //         SOStatTmp_GT."Quantity Outst. Order" := SOStatTmp_GT."Quantity Outst. Order" + SalesLine_LT."Outstanding Quantity";
        //         SOStatTmp_GT."Amount (LCY) Outst. Order" := SOStatTmp_GT."Amount (LCY) Outst. Order" +
        //                                                     DecimalBuffer_L * SalesLine_LT."Outstanding Quantity";
        //         SOStatTmp_GT.Modify();
        //     until SalesLine_LT.Next() = 0;
        //     Window_L.Close();
        // end;
        // SOStatTmp_GT.Reset();
    end;

    [Scope('OnPrem')]
    procedure CreateLinesFromPrecalculation(var SOStatTmp_PT: Record "Sales Order Statistic")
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
        //                 SOStatTmp_GT.Init();
        //                 SOStatTmp_GT.TransferFields(SalesOrderStatistic_LT);

        //                 DecimalBuffer_L := 0;
        //                 if SalesOrderStatistic_LT.Quantity <> 0 then
        //                     DecimalBuffer_L := SalesOrderStatistic_LT."Amount (LCY)" / SalesOrderStatistic_LT.Quantity;

        //                 SOStatTmp_GT."Amount (LCY) Shipped" := DecimalBuffer_L * SalesOrderStatistic_LT."Quantity Shipped";
        //                 SOStatTmp_GT."Amount (LCY) Invoiced" := DecimalBuffer_L * SalesOrderStatistic_LT."Quantity Invoiced";
        //                 SOStatTmp_GT."Amount (LCY)  in Whs. Shipm." := DecimalBuffer_L * SalesOrderStatistic_LT."Quantity in Whs. Shipment";
        //                 SOStatTmp_GT."Amount (LCY) Outst. Order" := DecimalBuffer_L * SalesOrderStatistic_LT."Quantity Outst. Order";
        //                 SOStatTmp_GT.Insert();

        //                 Index_L := Index_L + 1;
        //                 if (Index_L / 100) = Round(Index_L / 100) then
        //                     Window_L.Update(1, Round(Index_L / Count_L * 10000, 1));
        //             until SalesOrderStatistic_LT.Next() = 0;
        //             Window_L.Close();
        //         end;
    end;

    [Scope('OnPrem')]
    procedure CalcValues()
    begin
        SOStatTmp_GT.CalcSums(Quantity, "Quantity Canceled", "Quantity Shipped", "Quantity Invoiced", "Quantity in Whs. Shipment",
                             "Quantity Outst. Order", "Amount (LCY)", "Amount (LCY) Canceled", "Amount (LCY) Shipped",
                             "Amount (LCY) Invoiced", "Amount (LCY)  in Whs. Shipm.", "Amount (LCY) Outst. Order");
        QuantityTotal_G := SOStatTmp_GT.Quantity;
        QuantityCanceled_G := SOStatTmp_GT."Quantity Canceled";
        QuantityShipped_G := SOStatTmp_GT."Quantity Shipped";
        QuantityInvoiced_G := SOStatTmp_GT."Quantity Invoiced";
        QuantityInWhsShipm_G := SOStatTmp_GT."Quantity in Whs. Shipment";
        OutstQuantityOrder_G := SOStatTmp_GT."Quantity Outst. Order";

        AmountLCYTotal_G := SOStatTmp_GT."Amount (LCY)";
        AmountLCYCanceled_G := SOStatTmp_GT."Amount (LCY) Canceled";
        AmountLCYShipped_G := SOStatTmp_GT."Amount (LCY) Shipped";
        AmountLCYInvoiced_G := SOStatTmp_GT."Amount (LCY) Invoiced";
        AmountLCYInWhsShipm_G := SOStatTmp_GT."Amount (LCY)  in Whs. Shipm.";
        AmountLCYOutstOrder_G := SOStatTmp_GT."Amount (LCY) Outst. Order";
    end;

    [Scope('OnPrem')]
    procedure CopyTempRec(var SalesOrderStatistic_PT: Record "Sales Order Statistic")
    begin
        SOStatTmp_GT.Copy(SalesOrderStatistic_PT, true);
    end;
}

