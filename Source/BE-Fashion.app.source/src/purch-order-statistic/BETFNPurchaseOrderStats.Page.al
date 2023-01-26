/// <summary>
/// [purch-order-statistic]
/// Modules: 
/// </summary>
page 5232539 "BET FN Purchase Order Stats"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Purchase Order Statistic';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Worksheet;
    SourceTable = "BET FN Purchase Order Stats";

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
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Status.';
                }
                field("Order Season"; Rec."Order Season")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Season.';
                }
                field("Buy-from Vendor No."; Rec."Buy-from Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Buy-from Vendor No.';
                }
                field("Buy-from Vendor Name"; Rec."Buy-from Vendor Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Buy-from Vendor Name.';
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
                field("Order Date"; Rec."Order Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Date.';
                }
                field("Shipping Agent Code"; Rec."Shipping Agent Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Agent Code.';
                }
                field("Shipping Agent Service Code"; Rec."Shipping Agent Service Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Agent Service Code.';
                }
                field("Shipping Time"; Rec."Shipping Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipping Time.';
                }
                field("Expected Receipt Date"; Rec."Expected Receipt Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Expected Receipt Date.';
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
                    Tooltip = 'Specifies the Outstanding Quantity.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                }
                field("Amount (LCY) Outst. Order"; Rec."Amount (LCY) Outst. Order")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount (LCY).';
                    BlankZero = true;
                }
                field("Quantity Canceled"; Rec."Quantity Canceled")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the canceled quantity.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                }
                field("Amount (LCY) Canceled"; Rec."Amount (LCY) Canceled")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the canceled Amount (LCY).';
                    BlankZero = true;
                }
                field("Quantity Shipped"; Rec."Quantity Shipped")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipped Quantity.';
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
                field("Quantity in Whs. Receipt"; Rec."Quantity in Whs. Receipt")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity in Warehouse Receipts.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 0;
                }
                field("Amount (LCY) in Whs. Receipt"; Rec."Amount (LCY) in Whs. Receipt")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount (LCY) in Warehouse Receipts.';
                    BlankZero = true;
                }
            }
            group(Total)
            {
                Caption = 'Total';
                fixed(Control1900075601)
                {
                    ShowCaption = false;
                    group(Control1904173601)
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
                            Tooltip = 'Specifies the Outstanding Quantity in Purchase Orders.';
                            BlankZero = true;
                            Caption = 'Quantity';
                            DecimalPlaces = 0 : 2;
                            Editable = false;
                        }
                        field("Outst. Amount LCY Order"; OutstAmountLCYOrder_G)
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Outstanding Amount (LCY) in Purchase Orders.';
                            BlankZero = true;
                            Caption = 'Amount (LCY)';
                            Editable = false;
                        }
                    }
                    group(Canceled)
                    {
                        Caption = 'Canceled';
                        field("Quantity Canceled Col"; QuantityCanceled_G)
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies if the Quantity is canceled.';
                            BlankZero = true;
                            Caption = 'Quantity';
                            DecimalPlaces = 0 : 2;
                            Editable = false;
                        }
                        field("Amount LCY Canceled"; AmountLCYCanceled_G)
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the canceled Amount (LCY).';
                            BlankZero = true;
                            Caption = 'Amount (LCY)';
                            Editable = false;
                        }
                    }
                    group(Invoiced)
                    {
                        Caption = 'Invoiced';
                        field("Quantity Invoiced Col"; QuantityInvoiced_G)
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Invoiced Quantity.';
                            BlankZero = true;
                            Caption = 'Quantity';
                            DecimalPlaces = 0 : 2;
                            Editable = false;
                        }
                        field("Amount LCY Invoiced"; AmountLCYInvoiced_G)
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Invoiced Amount (LCY).';
                            BlankZero = true;
                            Caption = 'Amount (LCY)';
                            Editable = false;
                        }
                    }
                    group(Received)
                    {
                        Caption = 'Received';
                        field("Quantity Received"; QuantityReceived_G)
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Received Quantity.';
                            BlankZero = true;
                            Caption = 'Quantity';
                            DecimalPlaces = 0 : 2;
                            Editable = false;
                        }
                        field("Amount LCY Received"; AmountLCYReceived_G)
                        {
                            ApplicationArea = All;
                            Tooltip = 'Specifies the Received Amount (LCY) .';
                            BlankZero = true;
                            Caption = 'Amount (LCY)';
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
            group("&Purchase Order Statistic")
            {
                Caption = '&Purchase Order Statistic';
                action("Purchase Order")
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Order';
                    Tooltip = 'Purchase Order';
                    Image = Document;
                    ShortCutKey = 'Shift+F7';

                    trigger OnAction()
                    var
                        PurchaseHeader_LT: Record "Purchase Header";
                    begin
                        PurchaseHeader_LT.Reset();
                        PurchaseHeader_LT.SetRange("Document Type", Rec."Document Type");
                        PurchaseHeader_LT.SetRange("No.", Rec."Document No.");
                        Page.RunModal(Page::"Purchase Order", PurchaseHeader_LT);
                    end;
                }
                action("Purchase Order Lines")
                {
                    ApplicationArea = All;
                    Caption = 'Purchase Order Lines';
                    Tooltip = 'Purchase Order Lines';
                    Image = SourceDocLine;

                    trigger OnAction()
                    var
                        PurchaseLine_LT: Record "Purchase Line";
                    begin
                        PurchaseLine_LT.Reset();
                        PurchaseLine_LT.SetCurrentKey("Document Type", "Document No.", Type, "No.", "BET FN Size Run",
                                                      "BET FN Size", "BET FN Colour", "BET FN Lot Code", "Location Code", "Expected Receipt Date");
                        PurchaseLine_LT.SetRange("Document Type", Rec."Document Type");
                        PurchaseLine_LT.SetRange("Document No.", Rec."Document No.");
                        PurchaseLine_LT.SetRange("Buy-from Vendor No.", Rec."Buy-from Vendor No.");
                        PurchaseLine_LT.SetRange(Type, PurchaseLine_LT.Type::Item);
                        PurchaseLine_LT.SetRange("No.", Rec."No.");
                        PurchaseLine_LT.SetRange("BET FN Colour", Rec.Colour);
                        PurchaseLine_LT.SetRange("BET FN Size Run", Rec."Size Run");
                        Page.RunModal(Page::"Purchase Orders", PurchaseLine_LT);
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Purchase Order_Promoted"; "Purchase Order")
                {
                }
                actionref("Purchase Order Lines_Promoted"; "Purchase Order Lines")
                {
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        CalcValues();
    end;

    trigger OnDeleteRecord(): Boolean
    begin
        TempPurchOrderStatistic_GTT := Rec;
        TempPurchOrderStatistic_GTT.Delete();
        exit(false);
    end;

    trigger OnFindRecord(Which: Text): Boolean
    var
        Found_L: Boolean;
    begin
        TempPurchOrderStatistic_GTT.Copy(Rec);
        Found_L := TempPurchOrderStatistic_GTT.Find(Which);
        Rec := TempPurchOrderStatistic_GTT;
        exit(Found_L);
    end;

    trigger OnNextRecord(Steps: Integer): Integer
    var
        ResultSteps_L: Integer;
    begin
        TempPurchOrderStatistic_GTT.Copy(Rec);
        ResultSteps_L := TempPurchOrderStatistic_GTT.Next(Steps);
        Rec := TempPurchOrderStatistic_GTT;

        if ResultSteps_L = 0 then
            CalcValues();

        exit(ResultSteps_L);
    end;

    trigger OnOpenPage()
    begin
        Rec.Reset();
    end;

    var
        TempPurchOrderStatistic_GTT: Record "BET FN Purchase Order Stats" temporary;
        QuantityTotal_G: Decimal;
        QuantityCanceled_G: Decimal;
        QuantityShipped_G: Decimal;
        QuantityInvoiced_G: Decimal;
        QuantityInWhsRec_G: Decimal;
        OutstQuantityOrder_G: Decimal;
        QuantityReceived_G: Decimal;
        AmountLCYTotal_G: Decimal;
        AmountLCYCanceled_G: Decimal;
        AmountLCYShipped_G: Decimal;
        AmountLCYInvoiced_G: Decimal;
        AmountLCYInWhsRec_G: Decimal;
        OutstAmountLCYOrder_G: Decimal;
        AmountLCYReceived_G: Decimal;
        OriginalQuantity_G: Decimal;

    procedure CreateLines(var POStatTmp_PT: Record "BET FN Purchase Order Stats")
    var
        // PurchOrderStatisticBuffer_LT: Record "Purchase Order Statistic";
        // PurchaseLine_LT: Record "Purchase Line";
        // Vendor_LT: Record Vendor;
        // PurchHeader_LT: Record "Purchase Header";
        // Item_LT: Record Item;
        // Window_L: Dialog;
        // EntryNo_L: Integer;
        // Index_L: Integer;
        // Count_L: Integer;
        // DecimalBuffer_L: Decimal;
        // CalcOrderStatLbl: Label 'Calculating Order statistic @1@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@';
        ProcedureNotUsedErr: Label 'This procedutre is currently no longer used.';
    begin
        Error(ProcedureNotUsedErr);
        // PurchaseLine_LT.Reset();
        // PurchaseLine_LT.SetRange("Document Type", PurchaseLine_LT."Document Type"::Order);
        // PurchaseLine_LT.SetRange(Type, PurchaseLine_LT.Type::Item);

        // PurchaseLine_LT.SetFilter("Document No.", POStatTmp_PT.GetFilter("Document No. Filter"));
        // PurchaseLine_LT.SetFilter("No.", POStatTmp_PT.GetFilter("Item No. Filter"));

        // if POStatTmp_PT.GetFilter("Item No. Filter") = '' then
        //     PurchaseLine_LT.SetFilter("No.", '<>%1', '');

        // PurchaseLine_LT.SetFilter("Buy-from Vendor No.", POStatTmp_PT.GetFilter("Buy-from Vendor No. Filter"));
        // PurchaseLine_LT.SetFilter("Location Code", POStatTmp_PT.GetFilter("Location Code Filter"));
        // PurchaseLine_LT.SetFilter("Order Type (variable)", POStatTmp_PT.GetFilter("Order Type (var.) Filter"));
        // PurchaseLine_LT.SetFilter("Expected Receipt Date", POStatTmp_PT.GetFilter("Exp. Whs. Receipt Date Filter"));
        // PurchaseLine_LT.SetFilter("Order Season", POStatTmp_PT.GetFilter("Order Season Filter"));
        // PurchaseLine_LT.SetFilter(Brand, POStatTmp_PT.GetFilter("Brand Filter"));
        // PurchaseLine_LT.SetFilter(Colour, POStatTmp_PT.GetFilter("Colour Filter"));
        // PurchaseLine_LT.SetFilter("Size Run", POStatTmp_PT.GetFilter("Size Run Filter"));

        // if Evaluate(PurchOrderStatisticBuffer_LT."Status Filter", POStatTmp_PT.GetFilter("Status Filter")) then begin
        //     case PurchOrderStatisticBuffer_LT."Status Filter" of
        //         PurchOrderStatisticBuffer_LT."Status Filter"::Open:
        //             PurchaseLine_LT.SetRange(Status, PurchaseLine_LT.Status::Open);
        //         PurchOrderStatisticBuffer_LT."Status Filter"::Released:
        //             PurchaseLine_LT.SetRange(Status, PurchaseLine_LT.Status::Released);
        //     end;
        // end;

        // if POStatTmp_PT.GetFilter("Location Code Filter") <> '' then
        //     // PurchaseLine_LT.SetCurrentKey("Document Type",Type,"Expected Receipt Date","Location Code","Item Category Code",Season);
        //     PurchaseLine_LT.SetCurrentKey("Document Type", Type, "No.", "Expected Receipt Date", Colour, "Size Run", Size, "Location Code");

        // // if POStatTmp_PT.GetFilter("Order Type Filter") <> '' then
        // //   PurchaseLine_LT.SetCurrentKey("No.","Order Type (variable)",Colour,"Document Type",Type,
        // //    "Expected Receipt Date","Order Season");

        // if POStatTmp_PT.GetFilter("Exp. Whs. Receipt Date Filter") <> '' then
        //     // PurchaseLine_LT.SetCurrentKey("Document Type",Type,"No.","Variant Code","Drop Shipment","Location Code",
        //     //  "Expected Receipt Date");
        //     PurchaseLine_LT.SetCurrentKey("Document Type", Type, "No.", "Expected Receipt Date", Colour, "Size Run", Size, "Location Code");

        // if POStatTmp_PT.GetFilter("Item No. Filter") <> '' then
        //     PurchaseLine_LT.SetCurrentKey("Document Type", Type, "No.", "Expected Receipt Date");

        // if POStatTmp_PT.GetFilter("Buy-from Vendor No. Filter") <> '' then
        //     PurchaseLine_LT.SetCurrentKey("Document Type", Type, "Buy-from Vendor No.", "No.", "Variant Code",
        //                                   "Location Code", "Item Category Code");

        // if POStatTmp_PT.GetFilter("Document No. Filter") <> '' then
        //     PurchaseLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");

        // if PurchaseLine_LT.Find('-') then begin
        //     Window_L.Open(CalcOrderStatLbl);
        //     Count_L := PurchaseLine_LT.Count();
        //     repeat
        //         Index_L := Index_L + 1;
        //         if (Index_L / 100) = Round(Index_L / 100) then
        //             Window_L.Update(1, Round(Index_L / Count_L * 10000, 1));

        //         PurchOrderStatistic_GTT.Reset();
        //         POStatTmp_PT.SetCurrentKey("Document No.");

        //         PurchOrderStatistic_GTT.SetRange("Document Type", PurchaseLine_LT."Document Type");
        //         PurchOrderStatistic_GTT.SetRange("Document No.", PurchaseLine_LT."Document No.");
        //         PurchOrderStatistic_GTT.SetRange("No.", PurchaseLine_LT."No.");
        //         PurchOrderStatistic_GTT.SetRange(Colour, PurchaseLine_LT.Colour);
        //         PurchOrderStatistic_GTT.SetRange("Size Run", PurchaseLine_LT."Size Run");
        //         PurchOrderStatistic_GTT.SetRange("Location Code", PurchaseLine_LT."Location Code");

        //         PurchHeader_LT.Get(PurchaseLine_LT."Document Type", PurchaseLine_LT."Document No.");

        //         PurchOrderStatistic_GTT.SetRange("Expected Receipt Date", PurchaseLine_LT."Expected Receipt Date");
        //         PurchOrderStatistic_GTT.SetRange("Shipping Agent Code", PurchHeader_LT."Shipping Agent Code");
        //         PurchOrderStatistic_GTT.SetRange("Shipping Agent Service Code", PurchHeader_LT."Shipping Agent Service Code");
        //         PurchOrderStatistic_GTT.SetRange("Order Season", PurchaseLine_LT."Order Season");
        //         PurchOrderStatistic_GTT.SetRange("Order Date", PurchaseLine_LT."Order Date");

        //         if not PurchOrderStatistic_GTT.FindFirst() then begin
        //             EntryNo_L := EntryNo_L + 1;
        //             PurchOrderStatistic_GTT.Init();
        //             PurchOrderStatistic_GTT."Entry No." := EntryNo_L;
        //             PurchOrderStatistic_GTT."Document Type" := PurchaseLine_LT."Document Type";
        //             PurchOrderStatistic_GTT."Document No." := PurchaseLine_LT."Document No.";
        //             PurchOrderStatistic_GTT."No." := PurchaseLine_LT."No.";
        //             PurchOrderStatistic_GTT.Colour := PurchaseLine_LT.Colour;
        //             PurchOrderStatistic_GTT."Size Run" := PurchaseLine_LT."Size Run";

        //             Vendor_LT.Reset();
        //             Vendor_LT.Get(PurchaseLine_LT."Buy-from Vendor No.");
        //             PurchOrderStatistic_GTT."Buy-from Vendor Name" := Vendor_LT.Name;
        //             PurchOrderStatistic_GTT."Buy-from Vendor No." := PurchaseLine_LT."Buy-from Vendor No.";

        //             PurchOrderStatistic_GTT."Expected Receipt Date" := PurchaseLine_LT."Expected Receipt Date";
        //             PurchOrderStatistic_GTT."Shipping Agent Code" := PurchHeader_LT."Shipping Agent Code";
        //             PurchOrderStatistic_GTT."Shipping Agent Service Code" := PurchHeader_LT."Shipping Agent Service Code";

        //             PurchOrderStatistic_GTT."Location Code" := PurchaseLine_LT."Location Code";
        //             PurchOrderStatistic_GTT.Brand := PurchaseLine_LT.Brand;
        //             PurchOrderStatistic_GTT."Item Description" := PurchaseLine_LT.Description;
        //             PurchOrderStatistic_GTT."Colour Description" := PurchaseLine_LT."Colour Description";

        //             Item_LT.Reset();
        //             Item_LT.Get(PurchaseLine_LT."No.");
        //             PurchOrderStatistic_GTT."No. 2" := Item_LT."No. 2";

        //             PurchOrderStatistic_GTT."Order Season" := PurchaseLine_LT."Order Season";
        //             PurchOrderStatistic_GTT."Order Date" := PurchaseLine_LT."Order Date";
        //             PurchOrderStatistic_GTT.Status := PurchaseLine_LT.Status;
        //             PurchOrderStatistic_GTT.Insert();
        //         end;

        //         DecimalBuffer_L := 0;
        //         if PurchaseLine_LT.Quantity <> 0 then
        //             DecimalBuffer_L := PurchaseLine_LT."Amount (LCY)" / PurchaseLine_LT.Quantity;

        //         PurchOrderStatistic_GTT.Quantity := PurchOrderStatistic_GTT.Quantity + PurchaseLine_LT.Quantity;

        //         PurchOrderStatistic_GTT."Original Quantity" := PurchOrderStatistic_GTT."Original Quantity" + (PurchaseLine_LT.Quantity -
        //                                             PurchaseLine_LT."Qty. overshipped");

        //         PurchOrderStatistic_GTT."Amount (LCY)" := PurchOrderStatistic_GTT."Amount (LCY)" + PurchaseLine_LT."Amount (LCY)";

        //         PurchOrderStatistic_GTT."Quantity Canceled" := PurchOrderStatistic_GTT."Quantity Canceled" + PurchaseLine_LT."Canceled Quantity";
        //         PurchOrderStatistic_GTT."Amount (LCY) Canceled" := PurchOrderStatistic_GTT."Amount (LCY) Canceled" +
        //                                                 PurchaseLine_LT."Canceled Quantity" * DecimalBuffer_L;

        //         PurchOrderStatistic_GTT."Quantity Shipped" := PurchOrderStatistic_GTT."Quantity Shipped" + PurchaseLine_LT."Quantity Received";
        //         PurchOrderStatistic_GTT."Amount (LCY) Shipped" := PurchOrderStatistic_GTT."Amount (LCY) Shipped" +
        //                                                PurchaseLine_LT."Quantity Received" * DecimalBuffer_L;

        //         PurchOrderStatistic_GTT."Quantity Invoiced" := PurchOrderStatistic_GTT."Quantity Invoiced" + PurchaseLine_LT."Quantity Invoiced";
        //         PurchOrderStatistic_GTT."Amount (LCY) Invoiced" := PurchOrderStatistic_GTT."Amount (LCY) Invoiced" +
        //                                                 PurchaseLine_LT."Quantity Invoiced" * DecimalBuffer_L;

        //         PurchaseLine_LT.CalcFields("Advertised Quantity");
        //         PurchOrderStatistic_GTT."Quantity in Whs. Receipt" := PurchOrderStatistic_GTT."Quantity in Whs. Receipt" + PurchaseLine_LT."Advertised Quantity";
        //         PurchOrderStatistic_GTT."Amount (LCY) in Whs. Receipt" := PurchOrderStatistic_GTT."Amount (LCY) in Whs. Receipt" +
        //                                                        PurchaseLine_LT."Advertised Quantity" * DecimalBuffer_L;

        //         PurchOrderStatistic_GTT."Quantity Outst. Order" := PurchOrderStatistic_GTT."Quantity Outst. Order" + PurchaseLine_LT."Outstanding Quantity";
        //         PurchOrderStatistic_GTT."Amount (LCY) Outst. Order" := PurchOrderStatistic_GTT."Amount (LCY) Outst. Order" +
        //                                                     PurchaseLine_LT."Outstanding Quantity" * DecimalBuffer_L;

        //         PurchOrderStatistic_GTT."Quantity received" := PurchOrderStatistic_GTT."Quantity received" + PurchaseLine_LT."Quantity Received";
        //         PurchOrderStatistic_GTT."Amount (LCY) received" := PurchOrderStatistic_GTT."Amount (LCY) received" +
        //                                                 PurchaseLine_LT."Quantity Received" * DecimalBuffer_L;
        //         PurchOrderStatistic_GTT.Modify();
        //     until PurchaseLine_LT.Next() = 0;
        //     Window_L.Close();
        // end;
    end;

    procedure CalcValues()
    begin
        TempPurchOrderStatistic_GTT.CalcSums(Quantity, "Quantity Canceled", "Quantity Shipped", "Quantity Invoiced", "Quantity in Whs. Receipt",
                             "Quantity Outst. Order", "Quantity received",
                             "Amount (LCY)", "Amount (LCY) Canceled", "Amount (LCY) Shipped", "Amount (LCY) Invoiced",
                             "Amount (LCY) in Whs. Receipt", "Amount (LCY) Outst. Order", "Amount (LCY) received",
                             "Original Quantity");

        QuantityTotal_G := TempPurchOrderStatistic_GTT.Quantity;
        QuantityCanceled_G := TempPurchOrderStatistic_GTT."Quantity Canceled";
        QuantityShipped_G := TempPurchOrderStatistic_GTT."Quantity Shipped";
        QuantityInvoiced_G := TempPurchOrderStatistic_GTT."Quantity Invoiced";
        QuantityInWhsRec_G := TempPurchOrderStatistic_GTT."Quantity in Whs. Receipt";
        OutstQuantityOrder_G := TempPurchOrderStatistic_GTT."Quantity Outst. Order";
        QuantityReceived_G := TempPurchOrderStatistic_GTT."Quantity received";

        OriginalQuantity_G := TempPurchOrderStatistic_GTT."Original Quantity";

        AmountLCYTotal_G := TempPurchOrderStatistic_GTT."Amount (LCY)";
        AmountLCYCanceled_G := TempPurchOrderStatistic_GTT."Amount (LCY) Canceled";
        AmountLCYShipped_G := TempPurchOrderStatistic_GTT."Amount (LCY) Shipped";
        AmountLCYInvoiced_G := TempPurchOrderStatistic_GTT."Amount (LCY) Invoiced";
        AmountLCYInWhsRec_G := TempPurchOrderStatistic_GTT."Amount (LCY) in Whs. Receipt";
        OutstAmountLCYOrder_G := TempPurchOrderStatistic_GTT."Amount (LCY) Outst. Order";
        AmountLCYReceived_G := TempPurchOrderStatistic_GTT."Amount (LCY) received";
    end;

    procedure CopyTempRec_FN(var PurchOrderStatistic_PT: Record "BET FN Purchase Order Stats")
    begin
        TempPurchOrderStatistic_GTT.Copy(PurchOrderStatistic_PT, true);
    end;
}

