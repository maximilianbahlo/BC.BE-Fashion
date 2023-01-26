/// <summary>
/// [sales-orders-to-ship]
/// Modules: 
/// </summary>
page 5232549 "BET FN Sales Ords Shp StatsDtl"
{
    // BEDAV USC 04.11.15 Anpassung an neues Farbdatenmodell

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'SalesOrdersToShipStatiDetail';
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Worksheet;
    SourceTable = "BET FN Sales Ord Shp Stats Dtl";

    layout
    {
        area(content)
        {
            group(Control50000)
            {
                ShowCaption = false;
                field("Order No."; OrderNo_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Order No.';
                    Caption = 'Sales Order No.';
                    Editable = false;
                }
                field("Sell To"; SellTo_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sell To.';
                    Caption = 'Sell-to Customer No.';
                    Editable = false;
                }
                field("Sell To Name"; SellToName_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sell To Name.';
                    Caption = 'Sell-to Customer Name';
                    Editable = false;
                }
            }
            repeater(Control1117300000)
            {
                Editable = false;
                ShowCaption = false;
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Item Description"; Rec."Item Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Description.';
                    DrillDown = false;
                    Lookup = false;
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                    Visible = false;
                }
                field(Size; Rec.Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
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
                    DrillDown = false;
                    Lookup = false;
                }
                field("Shipment Date"; Rec."Shipment Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment Date.';
                }
                field("Order Quantity Total"; Rec."Order Quantity Total")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Quantity Total.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                }
                field("Order Quantity Outstanding"; Rec."Order Quantity Outstanding")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Quantity Outstanding.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                }
                field("Order Quantity not allocated"; Rec."Order Quantity not allocated")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Quantity not allocated.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                }
                field("Quantity in Whs.Shipm."; Rec."Quantity in Whs.Shipm.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity in Whs.Shipm.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                }
                field("Quantity in Whs.Shipm. Packed"; Rec."Quantity in Whs.Shipm. Packed")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity in Whs.Shipm. Packed.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                }
                field("Quantity in Whs.Shipm. To Pack"; Rec."Quantity in Whs.Shipm. To Pack")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity in Whs.Shipm. To Pack.';
                    BlankZero = true;
                    DecimalPlaces = 0 : 2;
                }
            }
            group(Control50001)
            {
                ShowCaption = false;
                field("Order Qty."; OrderQty_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Qty.';
                    BlankZero = true;
                    Caption = 'Order Qty.';
                    DecimalPlaces = 0 : 2;
                    Editable = false;
                }
                field("Not Allocated Order Qty."; NotAllocatedOrderQty_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Not Allocated Order Qty.';
                    BlankZero = true;
                    Caption = 'Not allocated Qty.';
                    DecimalPlaces = 0 : 2;
                    Editable = false;
                }
                field("Qty. In Whse. Ship To Pack"; QtyInWhsShipToPack_G)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity In Whse. Ship To Pack.';
                    BlankZero = true;
                    Caption = 'Qty. to pack in Whs. Shipment';
                    DecimalPlaces = 0 : 2;
                    Editable = false;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1908000107; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
            systempart(Control1908000207; Notes)
            {
                ApplicationArea = All;
                Visible = true;
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("Inventory Matri&x")
                {
                    ApplicationArea = All;
                    Caption = 'Inventory Matri&x';
                    Tooltip = 'Inventory Matri&x';
                    Image = ItemTrackingLines;

                    trigger OnAction()
                    var
                        InventoryMatrix_LP: Page "BET FN Inventory Matrix";
                    begin
                        Clear(InventoryMatrix_LP);
                        InventoryMatrix_LP.SetItemNoFilter(Rec."Item No.");
                        InventoryMatrix_LP.SetColourFilter(Rec.Colour);
                        InventoryMatrix_LP.SetSizeRunFilter(Rec."Size Run");
                        InventoryMatrix_LP.RunModal();
                    end;
                }
                action("&Availability")
                {
                    ApplicationArea = All;
                    Caption = '&Availability';
                    Tooltip = '&Availability';
                    Image = CalculateLines;

                    trigger OnAction()
                    var
                        ItemAvailabilityMatrix_LP: Page "BET FN Item Availability Mtx";
                    begin
                        Clear(ItemAvailabilityMatrix_LP);
                        ItemAvailabilityMatrix_LP.SetItemNoFilter(Rec."Item No.");
                        ItemAvailabilityMatrix_LP.SetColourFilter(Rec.Colour);
                        ItemAvailabilityMatrix_LP.RunModal();
                    end;
                }
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Inventory Matri&x_Promoted"; "Inventory Matri&x")
                {
                }
                actionref("&Availability_Promoted"; "&Availability")
                {
                }
            }
        }
    }

    trigger OnFindRecord(Which: Text): Boolean
    var
        Found_L: Boolean;
    begin
        TempSOToShipStatDet_GTT.Copy(Rec);
        Found_L := TempSOToShipStatDet_GTT.Find(Which);
        Rec := TempSOToShipStatDet_GTT;
        exit(Found_L);
    end;

    trigger OnNextRecord(Steps: Integer): Integer
    var
        ResultSteps_L: Integer;
    begin
        TempSOToShipStatDet_GTT.Copy(Rec);
        ResultSteps_L := TempSOToShipStatDet_GTT.Next(Steps);
        Rec := TempSOToShipStatDet_GTT;
        exit(ResultSteps_L);
    end;

    trigger OnOpenPage()
    var
        SalesHeader_LT: Record "Sales Header";
    begin
        if TempSOToShipStatDet_GTT.FindFirst() then begin
            repeat
                OrderQty_G := OrderQty_G + TempSOToShipStatDet_GTT."Order Quantity Total";
                NotAllocatedOrderQty_G := NotAllocatedOrderQty_G + TempSOToShipStatDet_GTT."Order Quantity not allocated";
                QtyInWhsShipToPack_G := QtyInWhsShipToPack_G + TempSOToShipStatDet_GTT."Quantity in Whs.Shipm. To Pack";
            until TempSOToShipStatDet_GTT.Next() = 0;

            SalesHeader_LT.Get(TempSOToShipStatDet_GTT."Document Type", TempSOToShipStatDet_GTT."Document No.");
            OrderNo_G := SalesHeader_LT."No.";
            SellTo_G := SalesHeader_LT."Sell-to Customer No.";
            SellToName_G := SalesHeader_LT."Sell-to Customer Name";
        end;
    end;

    var
        TempSOToShipStatDet_GTT: Record "BET FN Sales Ord Shp Stats Dtl" temporary;
        OrderQty_G: Decimal;
        NotAllocatedOrderQty_G: Decimal;
        QtyInWhsShipToPack_G: Decimal;
        OrderNo_G: Code[20];
        SellTo_G: Code[20];
        SellToName_G: Text[30];
        CallFromItemStatitsic_G: Boolean;
        ItemFilter_G: Code[10];
        ColourFilter_G: Code[35];

    procedure CreateLines(var SOToShipStat_PT: Record "BET FN Sales Ords Shp Stats")
    var
        SalesLine_LT: Record "Sales Line";
        WhsShipLine_LT: Record "Warehouse Shipment Line";
        PackageLine_LT: Record "BET FN Package Line";
    begin
        SalesLine_LT.Reset();

        if not CallFromItemStatitsic_G then begin
            SalesLine_LT.SetRange("Document Type", SOToShipStat_PT."Document Type");
            SalesLine_LT.SetRange("Document No.", SOToShipStat_PT."Document No.");
            SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
            SalesLine_LT.SetFilter(Quantity, '<>%1', 0);
            SalesLine_LT.SetFilter("No.", '<>%1', '');
        end else begin
            SalesLine_LT.SetFilter("Document Type", SOToShipStat_PT.GetFilter("Document Type"));
            SalesLine_LT.SetFilter("Document No.", SOToShipStat_PT.GetFilter("Document No."));
            SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
            SalesLine_LT.SetRange("No.", ItemFilter_G);
            SalesLine_LT.SetRange("BET FN Colour", ColourFilter_G);
        end;
        if SalesLine_LT.Find('-') then
            repeat
                if not TempSOToShipStatDet_GTT.Get(SalesLine_LT."Document Type",
                                                 SalesLine_LT."Document No.",
                                                 SalesLine_LT."No.",
                                                 SalesLine_LT."BET FN Size Run",
                                                 SalesLine_LT."BET FN Size",
                                                 SalesLine_LT."BET FN Colour",
                                                 SalesLine_LT."Shipment Date")
                then begin
                    TempSOToShipStatDet_GTT.Init();
                    TempSOToShipStatDet_GTT."Document Type" := SalesLine_LT."Document Type";
                    TempSOToShipStatDet_GTT."Document No." := SalesLine_LT."Document No.";
                    TempSOToShipStatDet_GTT."Item No." := SalesLine_LT."No.";
                    TempSOToShipStatDet_GTT."Size Run" := SalesLine_LT."BET FN Size Run";
                    TempSOToShipStatDet_GTT.Size := SalesLine_LT."BET FN Size";
                    TempSOToShipStatDet_GTT.Colour := SalesLine_LT."BET FN Colour";
                    TempSOToShipStatDet_GTT."Shipment Date" := SalesLine_LT."Shipment Date";
                    TempSOToShipStatDet_GTT.Insert();
                end;

                TempSOToShipStatDet_GTT."Order Quantity Total" := TempSOToShipStatDet_GTT."Order Quantity Total" + SalesLine_LT.Quantity;
                TempSOToShipStatDet_GTT."Order Quantity Outstanding" := TempSOToShipStatDet_GTT."Order Quantity Outstanding" +
                                                                      SalesLine_LT."Outstanding Quantity";

                WhsShipLine_LT.Reset();
                WhsShipLine_LT.SetCurrentKey("Source Type", "Source Subtype", "Source No.", "Source Line No.");
                WhsShipLine_LT.SetRange("Source Type", 37);
                WhsShipLine_LT.SetRange("Source Subtype", 1);
                WhsShipLine_LT.SetRange("Source No.", SalesLine_LT."Document No.");
                WhsShipLine_LT.SetRange("Source Line No.", SalesLine_LT."Line No.");
                WhsShipLine_LT.CalcSums("Qty. Outstanding");

                TempSOToShipStatDet_GTT."Quantity in Whs.Shipm." := TempSOToShipStatDet_GTT."Quantity in Whs.Shipm." +
                                                                  WhsShipLine_LT."Qty. Outstanding";

                PackageLine_LT.Reset();
                PackageLine_LT.SetCurrentKey("Source Type", "Source Subtype", "Source No.");
                PackageLine_LT.SetRange("Source Type", 37);
                PackageLine_LT.SetRange("Source Subtype", 1);
                PackageLine_LT.SetRange("Source No.", SalesLine_LT."Document No.");
                PackageLine_LT.SetRange("Source Line No.", SalesLine_LT."Line No.");
                PackageLine_LT.CalcSums(Quantity);
                TempSOToShipStatDet_GTT."Quantity in Whs.Shipm. Packed" := TempSOToShipStatDet_GTT."Quantity in Whs.Shipm. Packed" +
                                                                          PackageLine_LT.Quantity;
                TempSOToShipStatDet_GTT."Quantity in Whs.Shipm. To Pack" := TempSOToShipStatDet_GTT."Quantity in Whs.Shipm." -
                                                                          TempSOToShipStatDet_GTT."Quantity in Whs.Shipm. Packed";

                TempSOToShipStatDet_GTT."Order Quantity not allocated" := TempSOToShipStatDet_GTT."Order Quantity Outstanding" -
                                                                      TempSOToShipStatDet_GTT."Quantity in Whs.Shipm.";
                TempSOToShipStatDet_GTT.Modify();
            until SalesLine_LT.Next() = 0;
    end;

    procedure CallFromItemStatistic(ItemFilter_P: Code[10]; ColourFilter_P: Code[35])
    begin
        CallFromItemStatitsic_G := true;
        ItemFilter_G := ItemFilter_P;
        ColourFilter_G := ColourFilter_P;
    end;
}

