/// <summary>
/// [picking-proposal]
/// Modules: 
/// </summary>
codeunit 5232714 "BET FN Picking Proposal Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN Customer Block Reason" = r,
        tabledata "BET FN Pickg Prpsl Item Presel" = rid,
        tabledata "BET FN Pickg Prpsl Presel Dtl" = rmid,
        tabledata "BET FN Picking Prop Qty Buf" = ri,
        tabledata "BET FN Picking Proposal Agg" = rmid,
        tabledata "BET FN Picking Proposal Header" = rmid,
        tabledata "BET FN Picking Proposal Line" = rmid,
        tabledata "BET FN Picking Proposal Presel" = rmid,
        tabledata "Customer" = r,
        tabledata "Item" = r,
        tabledata "Location" = r,
        tabledata "Posted Whse. Receipt Header" = r,
        tabledata "Posted Whse. Receipt Line" = r,
        tabledata "Sales Header" = r,
        tabledata "Sales Line" = r,
        tabledata "Shipping Agent" = r,
        tabledata "Warehouse Shipment Header" = rim,
        tabledata "Warehouse Shipment Line" = rm;

    var
        SkipAskConfirm_G: Boolean;
        PercentValueToCreateWhseShipment_G: Decimal;
        CoveredByWhseShipmentsMsg: Label 'No warehouse shipment was created because all eligible quantities are already covered by warehouse shipments.';
        NoFreeAvailabilityMsg: Label 'No warehouse shipment was created because no free quantity could be allocated.';
        ThresholdMsg: Label 'No warehouse shipment was created because no allocated line meets the shipment threshold.';
        QuantityChangedMsg: Label 'No warehouse shipment was created because the sales order quantity changed during processing.';
        NoEligiblePreselectionMsg: Label 'No warehouse shipment was created because no eligible picking proposal lines were found.';
        NoWhseShipmentCreatedMsg: Label 'No warehouse shipment was created.';
        NoEligibleSalesItemLinesMsg: Label 'No warehouse shipment was created because the sales order has no open item lines.';
        FutureSalesItemLinesMsg: Label 'No warehouse shipment was created because all open item lines have shipment dates after work date %1.', Comment = '%1 = Work Date';

    procedure GetQuantityToAllocate(var SalesLine_PT: Record "Sales Line"): Decimal
    var
        PickingProposalLine_LT: Record "BET FN Picking Proposal Line";
        ZoneGroup_LT: Record "BET FN Zone Group";
        Location_LT: Record Location;
        ValueEntry_LT: Record "Value Entry";
        WhseShpmtLine_LT: Record "Warehouse Shipment Line";
        InventoryQuantity_L: Decimal;
        QuantityAvailable_L: Decimal;
        QuantityRequired_L: Decimal;
        ZoneFilter_L: Text[250];
        IsHandled: Boolean;
        ResultQuantity: Decimal;
    begin
        WhseShpmtLine_LT.Reset();
        WhseShpmtLine_LT.SetCurrentKey("Source No.");

        WhseShpmtLine_LT.SetRange("Source Type", Database::"Sales Line");
        WhseShpmtLine_LT.SetRange("Source Subtype", SalesLine_PT."Document Type");
        WhseShpmtLine_LT.SetRange("Source No.", SalesLine_PT."Document No.");
        WhseShpmtLine_LT.SetRange("Source Line No.", SalesLine_PT."Line No.");
        OnAfterFilterWhseShpmtLineSource(SalesLine_PT, WhseShpmtLine_LT);
        WhseShpmtLine_LT.CalcSums("Qty. Outstanding (Base)");

        //Bedarf
        QuantityRequired_L := SalesLine_PT."Outstanding Quantity" - WhseShpmtLine_LT."Qty. Outstanding (Base)";

        OnAfterQuantityRequired(SalesLine_PT, QuantityRequired_L);
        if QuantityRequired_L <= 0 then
            exit(0);

        Clear(IsHandled);
        OnBeforeCalcAvailability(SalesLine_PT, WhseShpmtLine_LT, QuantityRequired_L, IsHandled, ResultQuantity);
        if IsHandled then
            exit(ResultQuantity);

        //Lagerbestand
        Location_LT.Get(SalesLine_PT."Location Code");
        InventoryQuantity_L := 0;
        // Fashion WHS...
        /*
        Location_LT.TestField("Directed Put-away and Pick",false);
        
        // Fashion WHS...
        */
        if not Location_LT."Bin Mandatory" then begin

            ValueEntry_LT.Reset();
            ValueEntry_LT.SetCurrentKey("Item No.", "Variant Code", "BET FN Colour", "BET FN Size Run", "BET FN Size", "Item Ledger Entry Type", "Location Code",
                                        "Entry Type", "BET FN Physical Inventory", "Drop Shipment", "BET FN Item Category Code", "Posting Date");
            ValueEntry_LT.SetRange("Location Code", SalesLine_PT."Location Code");
            ValueEntry_LT.SetRange("Item No.", SalesLine_PT."No.");
            ValueEntry_LT.SetRange("Variant Code", SalesLine_PT."Variant Code");
            OnAfterFilterValueEntry(SalesLine_PT, ValueEntry_LT);
            ValueEntry_LT.CalcSums("Item Ledger Entry Quantity");
            InventoryQuantity_L := ValueEntry_LT."Item Ledger Entry Quantity";
            // Fashion WHS...
        end else begin
            Location_LT.TestField("BET FN Allocation Zone Group");
            ZoneFilter_L := ZoneGroup_LT.GetZoneFilter(Location_LT."BET FN Allocation Zone Group", '');
            OnBeforeGetZoneInventory(SalesLine_PT, ZoneFilter_L, InventoryQuantity_L, IsHandled);
            if not IsHandled then
                InventoryQuantity_L := InventoryQtyWhsEntry(SalesLine_PT."No.",
                                                            ZoneFilter_L,
                                                            SalesLine_PT."Location Code",
                                                            SalesLine_PT."Variant Code");

        end;

        //bereits in WA
        WhseShpmtLine_LT.Reset();
        WhseShpmtLine_LT.SetCurrentKey("Item No.", "Variant Code", "Location Code");

        WhseShpmtLine_LT.SetRange("Location Code", SalesLine_PT."Location Code");
        WhseShpmtLine_LT.SetRange("Item No.", SalesLine_PT."No.");
        WhseShpmtLine_LT.SetRange("Variant Code", SalesLine_PT."Variant Code");
        OnAfterFilterWhseShpmtLineVariants(SalesLine_PT, WhseShpmtLine_LT);
        WhseShpmtLine_LT.CalcSums("Qty. Outstanding (Base)");

        //bereits zugeteilt
        PickingProposalLine_LT.Reset();
        PickingProposalLine_LT.SetCurrentKey("Item No.", "Variant Code", "Location Code", Finished, "To Delete");
        PickingProposalLine_LT.SetRange("Location Code", SalesLine_PT."Location Code");
        PickingProposalLine_LT.SetRange("Item No.", SalesLine_PT."No.");
        PickingProposalLine_LT.SetRange("Variant Code", SalesLine_PT."Variant Code");
        PickingProposalLine_LT.SetRange(Finished, false);
        PickingProposalLine_LT.SetRange("To Delete", false);
        OnAfterFilterPickingProposalLine(SalesLine_PT, PickingProposalLine_LT);
        PickingProposalLine_LT.CalcSums(Quantity);

        Clear(IsHandled);
        Clear(ResultQuantity);
        OnBeforeCalcGetQuantity(SalesLine_PT, WhseShpmtLine_LT, PickingProposalLine_LT, InventoryQuantity_L, QuantityRequired_L, IsHandled, ResultQuantity);
        if IsHandled then
            exit(ResultQuantity);

        //machbare Menge
        QuantityAvailable_L :=
          InventoryQuantity_L - WhseShpmtLine_LT."Qty. Outstanding (Base)" - PickingProposalLine_LT.Quantity;

        if QuantityAvailable_L <= 0 then
            exit(0);

        if QuantityAvailable_L > QuantityRequired_L then
            exit(QuantityRequired_L)
        else
            exit(QuantityAvailable_L);

    end;

    procedure GetMaxQuantityToAllocate(Location_P: Code[10]; Item_P: Code[20]; VariantCode_P: Code[10]): Decimal
    var
        PickingProposalLine_LT: Record "BET FN Picking Proposal Line";
        ZoneGroup_LT: Record "BET FN Zone Group";
        Location_LT: Record Location;
        ValueEntry_LT: Record "Value Entry";
        WhseShpmtLine_LT: Record "Warehouse Shipment Line";
        InventoryQuantity_L: Decimal;
        QuantityAvailable_L: Decimal;
        ZoneFilter_L: Text[250];
    begin
        //Menge die max. zuteilbar ist
        Location_LT.Get(Location_P);
        InventoryQuantity_L := 0;

        // Fashion WHS...
        /*
        //Prüfung auskommentiert, da Lagerorte mit Stellplätzen und Zonen verwendet werden sollen
        
        Location_LT.TestField("Directed Put-away and Pick",false);
        
        // Fashion WHS...
        */

        InventoryQuantity_L := 0;

        // Fashion WHS...
        if not Location_LT."Bin Mandatory" then begin

            ValueEntry_LT.Reset();
            ValueEntry_LT.SetCurrentKey("Item No.", "Variant Code", "BET FN Colour", "BET FN Size Run", "BET FN Size", "Item Ledger Entry Type", "Location Code",
                                        "Entry Type", "BET FN Physical Inventory", "Drop Shipment", "BET FN Item Category Code", "Posting Date");
            ValueEntry_LT.SetRange("Location Code", Location_P);
            ValueEntry_LT.SetRange("Item No.", Item_P);
            ValueEntry_LT.SetRange("Variant Code", VariantCode_P);
            ValueEntry_LT.CalcSums("Item Ledger Entry Quantity");
            InventoryQuantity_L := ValueEntry_LT."Item Ledger Entry Quantity";

            // Fashion WHS...
        end else begin
            Location_LT.TestField("BET FN Allocation Zone Group");
            ZoneFilter_L := ZoneGroup_LT.GetZoneFilter(Location_LT."BET FN Allocation Zone Group", '');
            InventoryQuantity_L := InventoryQtyWhsEntry(Item_P,
                                                        ZoneFilter_L,
                                                        Location_P,
                                                        VariantCode_P);
        end;

        WhseShpmtLine_LT.Reset();
        WhseShpmtLine_LT.SetCurrentKey("Item No.", "Variant Code", "Location Code");

        WhseShpmtLine_LT.SetRange("Location Code", Location_P);
        WhseShpmtLine_LT.SetRange("Item No.", Item_P);
        WhseShpmtLine_LT.SetRange("Variant Code", VariantCode_P);
        WhseShpmtLine_LT.CalcSums("Qty. Outstanding (Base)");

        PickingProposalLine_LT.Reset();
        PickingProposalLine_LT.SetCurrentKey("Item No.", "Variant Code", "Location Code", Finished, "To Delete");
        PickingProposalLine_LT.SetRange("Location Code", Location_P);
        PickingProposalLine_LT.SetRange("Item No.", Item_P);
        PickingProposalLine_LT.SetRange("Variant Code", VariantCode_P);
        PickingProposalLine_LT.SetRange(Finished, false);
        PickingProposalLine_LT.SetRange("To Delete", false);

        PickingProposalLine_LT.CalcSums(Quantity);

        QuantityAvailable_L :=
          InventoryQuantity_L - WhseShpmtLine_LT."Qty. Outstanding (Base)" - PickingProposalLine_LT.Quantity;

        if QuantityAvailable_L <= 0 then
            exit(0)
        else
            exit(QuantityAvailable_L);

    end;

    procedure AllocateSalesOrderLines(var SalesLine_PT: Record "Sales Line"; PickingProposalHeader_PT: Record "BET FN Picking Proposal Header"; var NextLineNo_P: Integer; CustomerBlockReasonCode_P: Code[10])
    var
        PickingProposalLine_LT: Record "BET FN Picking Proposal Line";
        Item_LT: Record Item;
        SalesHeader_LT: Record "Sales Header";
        BETFNICDSShipmentMgt: Codeunit "BET FN ICDS Shipment Mgt.";
        InsertLine_L: Boolean;
        ProcessLine_L: Boolean;
        DecimalBuffer_L: Decimal;
        QuantityToAllocate_L: Decimal;
        LineAlreadyExistsErr: Label 'Line already exists';
    begin
        if SalesLine_PT.FindSet() then
            repeat
                BETFNICDSShipmentMgt.TestStatusReleasedForICDS(SalesLine_PT);
                ProcessLine_L := true;

                if ProcessLine_L then begin
                    QuantityToAllocate_L := GetQuantityToAllocate(SalesLine_PT);

                    InsertLine_L := false;

                    PickingProposalLine_LT.Reset();
                    PickingProposalLine_LT.SetCurrentKey("Source No.", "Source Line No.", "Source Type", "Source Subtype");
                    PickingProposalLine_LT.SetRange("Source No.", SalesLine_PT."Document No.");
                    PickingProposalLine_LT.SetRange("Source Line No.", SalesLine_PT."Line No.");
                    PickingProposalLine_LT.SetRange("Source Type", Database::"Sales Line");
                    PickingProposalLine_LT.SetRange("Source Subtype", SalesLine_PT."Document Type");
                    PickingProposalLine_LT.SetRange("Document No.", PickingProposalHeader_PT."No.");
                    if not PickingProposalLine_LT.FindFirst() then begin
                        PickingProposalLine_LT.Init();
                        PickingProposalLine_LT."Document No." := PickingProposalHeader_PT."No.";
                        PickingProposalLine_LT."Line No." := NextLineNo_P;
                        NextLineNo_P := NextLineNo_P + 1;
                        PickingProposalLine_LT."Source Type" := Database::"Sales Line";
                        PickingProposalLine_LT."Source Subtype" := SalesLine_PT."Document Type";
                        PickingProposalLine_LT."Source No." := SalesLine_PT."Document No.";
                        PickingProposalLine_LT."Source Line No." := SalesLine_PT."Line No.";
                        PickingProposalLine_LT."Source Document" := PickingProposalLine_LT."Source Document"::"Sales Order";
                        PickingProposalLine_LT."Ship-to Code" := SalesLine_PT."BET FN Ship To Code";
                        InsertLine_L := true;
                    end else
                        Error(LineAlreadyExistsErr);

                    PickingProposalLine_LT."Item No." := SalesLine_PT."No.";
                    PickingProposalLine_LT."Variant Code" := SalesLine_PT."Variant Code";
                    PickingProposalLine_LT.Description := SalesLine_PT.Description;
                    PickingProposalLine_LT.Quantity := QuantityToAllocate_L;

                    if SalesLine_PT."Prepmt. Line Amount" <> 0 then
                        if SalesLine_PT."Currency Code" <> '' then
                            SalesHeader_LT.Get(SalesLine_PT."Document Type", SalesLine_PT."Document No.");

                    if SalesLine_PT.Quantity = 0 then
                        DecimalBuffer_L := 0
                    else
                        //DecimalBuffer_L := Round((SalesLine_PT."Amount (LCY)" + PrepaymentAmountLCY_L) / SalesLine_PT.Quantity);
                        DecimalBuffer_L := Round(SalesLine_PT."BET FN Amount LCY" / SalesLine_PT.Quantity);

                    PickingProposalLine_LT."Amount (LCY)" := PickingProposalLine_LT.Quantity * DecimalBuffer_L;

                    PickingProposalLine_LT."GTIN Code" := SalesLine_PT."BET FN GTIN Code";
                    PickingProposalLine_LT."Location Code" := SalesLine_PT."Location Code";
                    PickingProposalLine_LT."Colour Code" := SalesLine_PT."BET FN Colour";
                    PickingProposalLine_LT."Size Run Code" := SalesLine_PT."BET FN Size Run";
                    PickingProposalLine_LT.Size := SalesLine_PT."BET FN Size";
                    PickingProposalLine_LT."Source Quantity" := SalesLine_PT."Outstanding Quantity";

                    SalesLine_PT.CalcFields("Whse. Outstanding Qty.");
                    PickingProposalLine_LT."Outst. Qty. in Whse. Shipment" := SalesLine_PT."Whse. Outstanding Qty.";
                    PickingProposalLine_LT."Qty. not allocated" := SalesLine_PT."Outstanding Quantity" - SalesLine_PT."Whse. Outstanding Qty."
                                                                    - QuantityToAllocate_L;

                    PickingProposalLine_LT."Amount (LCY) not allocated" := PickingProposalLine_LT."Qty. not allocated" * DecimalBuffer_L;
                    PickingProposalLine_LT."Sell-to Customer No." := SalesLine_PT."Sell-to Customer No.";
                    SalesHeader_LT.Get(SalesLine_PT."Document Type", SalesLine_PT."Document No.");
                    PickingProposalLine_LT."Ship-to Country/Region Code" := SalesHeader_LT."Ship-to Country/Region Code";
                    PickingProposalLine_LT."Order Date" := SalesHeader_LT."Order Date";
                    PickingProposalLine_LT."Shipment Date" := SalesLine_PT."Shipment Date";
                    PickingProposalLine_LT."Order Type (variable)" := SalesHeader_LT."BET FN Order Type Variable";
                    PickingProposalLine_LT."Sell-to Customer Name" := CopyStr(SalesHeader_LT."Sell-to Customer Name", 1, 50);

                    PickingProposalLine_LT."To Show" := (PickingProposalLine_LT.Quantity <> 0) and
                      (PickingProposalLine_LT."Qty. not allocated" <> 0);

                    PickingProposalLine_LT."To Process" := true;
                    PickingProposalLine_LT."Colour Description" := SalesLine_PT."BET FN Colour Description";
                    Item_LT.Get(PickingProposalLine_LT."Item No.");
                    PickingProposalLine_LT."Item No. 2" := Item_LT."No. 2";
                    PickingProposalLine_LT."Item Category Code" := SalesLine_PT."Item Category Code";
                    PickingProposalLine_LT."Customer Block Reason Code" := CustomerBlockReasonCode_P;
                    OnBeforeInsertPickingProposalLine(PickingProposalLine_LT, PickingProposalHeader_PT, SalesLine_PT, SalesHeader_LT);
                    if InsertLine_L then
                        PickingProposalLine_LT.Insert()
                    else
                        PickingProposalLine_LT.Modify();
                end;
            until SalesLine_PT.Next() = 0;
    end;

    procedure CreateAggregations(DocumentNo_P: Code[20]; ItemNo_P: Code[20]; LocationCode_P: Code[10])
    var
        PickingProposalAggregation_LT: Record "BET FN Picking Proposal Agg";
        PickingProposalLine_LT: Record "BET FN Picking Proposal Line";
        PickingProposalHeader_LT: Record "BET FN Picking Proposal Header";
        Window_L: Dialog;
        Count_L: Integer;
        Index_L: Integer;
        LevelIndex_L: Integer;
        NextLineNo_L: Integer;
        CreatingAggregationsLbl: Label 'Creating aggregations';
    begin
        //1 = Artikel, Lagerort
        //2 = Artikel, Auftrag, Lagerort

        PickingProposalAggregation_LT.Reset();
        PickingProposalAggregation_LT.SetRange("Document No.", DocumentNo_P);
        PickingProposalHeader_LT.Get(DocumentNo_P);

        if ItemNo_P <> '' then
            PickingProposalAggregation_LT.SetRange("Item No.", ItemNo_P);

        if LocationCode_P <> '' then
            PickingProposalAggregation_LT.SetRange("Location Code", LocationCode_P);

        PickingProposalAggregation_LT.DeleteAll();

        PickingProposalAggregation_LT.Reset();
        PickingProposalAggregation_LT.SetRange("Document No.", DocumentNo_P);
        if PickingProposalAggregation_LT.FindLast() then
            NextLineNo_L := PickingProposalAggregation_LT."Line No." + 1
        else
            NextLineNo_L := 1;

        PickingProposalLine_LT.Reset();
        PickingProposalLine_LT.SetCurrentKey("Document No.", "To Process", "Item No.");
        PickingProposalLine_LT.SetRange("Document No.", DocumentNo_P);

        if ItemNo_P <> '' then
            PickingProposalLine_LT.SetRange("Item No.", ItemNo_P);

        if LocationCode_P <> '' then
            PickingProposalLine_LT.SetRange("Location Code", LocationCode_P);

        PickingProposalLine_LT.SetRange("To Process", true);
        if PickingProposalLine_LT.FindSet() then begin
            Window_L.Open(CreatingAggregationsLbl + '\@1@@@@@@@@@@@@@@@@@@@@');
            Count_L := PickingProposalLine_LT.Count();
            repeat

                for LevelIndex_L := 1 to 2 do begin
                    PickingProposalAggregation_LT.Reset();

                    PickingProposalAggregation_LT.SetCurrentKey("Document No.", "Item No.", "Source No.");
                    PickingProposalAggregation_LT.SetRange("Document No.", PickingProposalLine_LT."Document No.");
                    PickingProposalAggregation_LT.SetRange("Item No.", PickingProposalLine_LT."Item No.");
                    PickingProposalAggregation_LT.SetRange("Location Code", PickingProposalLine_LT."Location Code");
                    if PickingProposalHeader_LT."Split by Shipment Date" then
                        PickingProposalAggregation_LT.SetRange("Shipment Date", PickingProposalLine_LT."Shipment Date");

                    if LevelIndex_L = 2 then begin
                        PickingProposalAggregation_LT.SetRange("Source Type", PickingProposalLine_LT."Source Type");
                        PickingProposalAggregation_LT.SetRange("Source Subtype", PickingProposalLine_LT."Source Subtype");
                        PickingProposalAggregation_LT.SetRange("Source No.", PickingProposalLine_LT."Source No.");
                        PickingProposalAggregation_LT.SetRange("Source Document", PickingProposalLine_LT."Source Document");
                    end;

                    PickingProposalAggregation_LT.ReadIsolation(PickingProposalAggregation_LT.ReadIsolation::UpdLock);

                    if PickingProposalAggregation_LT.FindFirst() then begin
                        PickingProposalAggregation_LT.Quantity := PickingProposalAggregation_LT.Quantity + PickingProposalLine_LT.Quantity;
                        PickingProposalAggregation_LT."Source Quantity" := PickingProposalAggregation_LT."Source Quantity" +
                          PickingProposalLine_LT."Source Quantity";
                        PickingProposalAggregation_LT."Outst. Qty. in Whse. Shipment" :=
                          PickingProposalAggregation_LT."Outst. Qty. in Whse. Shipment" + PickingProposalLine_LT."Outst. Qty. in Whse. Shipment";
                        PickingProposalAggregation_LT."Qty. not allocated" := PickingProposalAggregation_LT."Qty. not allocated" +
                          PickingProposalLine_LT."Qty. not allocated";

                        PickingProposalAggregation_LT."To Show" := (PickingProposalAggregation_LT.Quantity <> 0) and
                          (PickingProposalAggregation_LT."Qty. not allocated" <> 0);
                        PickingProposalAggregation_LT.Modify();
                    end else begin
                        PickingProposalAggregation_LT.Init();
                        PickingProposalAggregation_LT."Document No." := DocumentNo_P;
                        PickingProposalAggregation_LT."Line No." := NextLineNo_L;
                        NextLineNo_L := NextLineNo_L + 1;
                        PickingProposalAggregation_LT."Item No." := PickingProposalLine_LT."Item No.";
                        PickingProposalAggregation_LT.Description := PickingProposalLine_LT.Description;
                        PickingProposalAggregation_LT."Location Code" := PickingProposalLine_LT."Location Code";

                        if LevelIndex_L = 2 then begin
                            PickingProposalAggregation_LT."Source Type" := PickingProposalLine_LT."Source Type";
                            PickingProposalAggregation_LT."Source Subtype" := PickingProposalLine_LT."Source Subtype";
                            PickingProposalAggregation_LT."Source No." := PickingProposalLine_LT."Source No.";
                            PickingProposalAggregation_LT."Source Document" := PickingProposalLine_LT."Source Document";
                        end;

                        PickingProposalAggregation_LT.Quantity := PickingProposalLine_LT.Quantity;
                        PickingProposalAggregation_LT."Source Quantity" := PickingProposalLine_LT."Source Quantity";

                        PickingProposalAggregation_LT."Aggregation Level" := LevelIndex_L;

                        PickingProposalAggregation_LT."Outst. Qty. in Whse. Shipment" := PickingProposalLine_LT."Outst. Qty. in Whse. Shipment";
                        PickingProposalAggregation_LT."Qty. not allocated" := PickingProposalLine_LT."Qty. not allocated";
                        PickingProposalAggregation_LT."Sell-to Customer No." := PickingProposalLine_LT."Sell-to Customer No.";
                        PickingProposalAggregation_LT."Ship-to Country/Region Code" := PickingProposalLine_LT."Ship-to Country/Region Code";

                        PickingProposalAggregation_LT."Order Date" := PickingProposalLine_LT."Order Date";
                        PickingProposalAggregation_LT."Shipment Date" := PickingProposalLine_LT."Shipment Date";
                        PickingProposalAggregation_LT."Order Type (variable)" := PickingProposalLine_LT."Order Type (variable)";

                        PickingProposalAggregation_LT."Sell-to Customer Name" := PickingProposalLine_LT."Sell-to Customer Name";
                        PickingProposalAggregation_LT."Item No. 2" := PickingProposalLine_LT."Item No. 2";
                        PickingProposalAggregation_LT."To Show" := (PickingProposalAggregation_LT.Quantity <> 0) and
                          (PickingProposalAggregation_LT."Qty. not allocated" <> 0);
                        PickingProposalAggregation_LT.Insert();
                    end;
                end;

                Index_L := Index_L + 1;
                if Index_L mod 100 = 0 then
                    Window_L.Update(1, Round(Index_L / Count_L * 10000, 1));
            until PickingProposalLine_LT.Next() = 0;
        end;
    end;

    procedure CreateWhseShipments(var PickingProposalHeader_PT: Record "BET FN Picking Proposal Header"; PickingProposalAggregation_PT: Record "BET FN Picking Proposal Agg"; FilteredByAggregation_P: Boolean; var CreatedWhseShpmtHeader_PT: Record "Warehouse Shipment Header"; var CheckedCustomer_PT: Record Customer; FilterAllocationDocNo_P: Boolean)
    var
        NoWhseShipmentCreatedMessage_L: Text;
    begin
        CreateWhseShipmentsInternal(PickingProposalHeader_PT, PickingProposalAggregation_PT, FilteredByAggregation_P, CreatedWhseShpmtHeader_PT, FilterAllocationDocNo_P, NoWhseShipmentCreatedMessage_L);
    end;

    local procedure CreateWhseShipmentsInternal(var PickingProposalHeader_PT: Record "BET FN Picking Proposal Header"; PickingProposalAggregation_PT: Record "BET FN Picking Proposal Agg"; FilteredByAggregation_P: Boolean; var CreatedWhseShpmtHeader_PT: Record "Warehouse Shipment Header"; FilterAllocationDocNo_P: Boolean; var NoWhseShipmentCreatedMessage_P: Text)
    var
        PickingProposalLine_LT: Record "BET FN Picking Proposal Line";
        PickingProposalLineFact_LT: Record "BET FN Picking Proposal Line";
        RelevantPickingProposalLineFact_LT: Record "BET FN Picking Proposal Line";
        RelevantNonZeroQuantityPickingProposalLineFact_LT: Record "BET FN Picking Proposal Line";
        Location_LT: Record Location;
        SalesLine_LT: Record "Sales Line";
        WhseShpmtHeader_LT: Record "Warehouse Shipment Header";
        WhseShpmtLine_LT: Record "Warehouse Shipment Line";
        BETFNICDSShipmentMgt: Codeunit "BET FN ICDS Shipment Mgt.";
        SalesWarehouseMgt: Codeunit "Sales Warehouse Mgt.";
        UoMMgt: Codeunit "Unit of Measure Management";
        AllocationDocumentNo_L: Code[20];
        DecimalBuffer_L: Decimal;
        QuantityToShip_L: Decimal;
        SalesLineCorrQty_L: Decimal;
        WhseShpmtLineCorrQty_L: Decimal;
        WhseShpmtLineOutstandingQty: Decimal;
        Window_L: Dialog;
        Count_L: Integer;
        Index_L: Integer;
        UpdateIterations_L: Integer;
        ProcessableProposalLineExists_L: Boolean;
        AllProcessableProposalLinesCoveredByWhseShipment_L: Boolean;
        AllProcessableProposalLineQuantitiesChanged_L: Boolean;
        CreatingWhseShipmentsLbl: Label 'Creating Whse. Shipments';
        OrderItemLocationLbl: Label 'Order %1, Item %2, Location %3', Comment = '%1 %2 %3';
        StatusMustBePresetErr: Label 'Status must be "Preselection created" or "Allocated".';
        WindowText_L: Text[80];
        IsHandled: Boolean;
    begin
        if not (PickingProposalHeader_PT.Status in [PickingProposalHeader_PT.Status::"Preselection created",
                                                    PickingProposalHeader_PT.Status::Allocated])
        then
            Error(StatusMustBePresetErr);

        AllocationDocumentNo_L := PickingProposalHeader_PT."No.";

        if not FilteredByAggregation_P then
            UpdateAndDeleteLines(PickingProposalHeader_PT."No.");

        PickingProposalLine_LT.Reset();
        PickingProposalLine_LT.SetCurrentKey("Document No.", "To Process", "Item No.");
        PickingProposalLine_LT.SetRange("Document No.", PickingProposalHeader_PT."No.");

        if FilteredByAggregation_P then begin
            PickingProposalLine_LT.SetFilter("Item No.", PickingProposalAggregation_PT."Item No.");
            PickingProposalLine_LT.SetFilter("Location Code", PickingProposalAggregation_PT."Location Code");
            PickingProposalLine_LT.SetRange("Source No.", PickingProposalAggregation_PT."Source No.");
            if PickingProposalHeader_PT."Split by Shipment Date" then
                PickingProposalLine_LT.SetRange("Shipment Date", PickingProposalAggregation_PT."Shipment Date");
            WindowText_L := StrSubstNo(OrderItemLocationLbl, PickingProposalAggregation_PT."Source No.", PickingProposalAggregation_PT."Item No.",
              PickingProposalAggregation_PT."Location Code");
            UpdateIterations_L := 10;
        end else
            UpdateIterations_L := 100;

        PickingProposalLine_LT.SetRange("To Process", true);
        OnCreateWhseShipmentsOnBeforeFindPickPropLines(PickingProposalLine_LT, PickingProposalHeader_PT, PickingProposalAggregation_PT);

        PickingProposalLineFact_LT.CopyFilters(PickingProposalLine_LT);
        RelevantPickingProposalLineFact_LT.CopyFilters(PickingProposalLineFact_LT);
        RelevantPickingProposalLineFact_LT.SetRange("To Process", true);
        RelevantNonZeroQuantityPickingProposalLineFact_LT.CopyFilters(RelevantPickingProposalLineFact_LT);
        RelevantNonZeroQuantityPickingProposalLineFact_LT.SetFilter(Quantity, '<>%1', 0);

        PickingProposalLine_LT.SetFilter(Quantity, '<>%1', 0);

        if PickingProposalHeader_PT."Use Threshold Value" then
            PickingProposalLine_LT.SetFilter("Delivery Accuracy Item/Colour", '>=%1', PickingProposalHeader_PT."Threshold Value");

        if PickingProposalLine_LT.FindSet(true) then begin
            Window_L.Open(CreatingWhseShipmentsLbl + ' ' + WindowText_L + '\@1@@@@@@@@@@@@@@@@@@@@');
            Count_L := PickingProposalLine_LT.Count();
            ProcessableProposalLineExists_L := true;
            AllProcessableProposalLinesCoveredByWhseShipment_L := true;
            AllProcessableProposalLineQuantitiesChanged_L := true;
            repeat
                SalesLine_LT.Get(PickingProposalLine_LT."Source Subtype", PickingProposalLine_LT."Source No.",
                  PickingProposalLine_LT."Source Line No.");
                SalesLine_LT.TestField("Qty. per Unit of Measure");
                SalesLine_LT.TestField("BET FN Block Order", false);
                BETFNICDSShipmentMgt.TestStatusReleasedForICDS(SalesLine_LT);
                if Location_LT.Get(SalesLine_LT."Location Code") then
                    Location_LT.TestField("Require Shipment");

                WhseShpmtLine_LT.Reset();
                WhseShpmtLine_LT.SetCurrentKey("Source Type", "Source Subtype", "Source No.", "Source Line No.");
                WhseShpmtLine_LT.SetRange("Source Type", Database::"Sales Line");
                WhseShpmtLine_LT.SetRange("Source Subtype", SalesLine_LT."Document Type");
                WhseShpmtLine_LT.SetRange("Source No.", SalesLine_LT."Document No.");
                WhseShpmtLine_LT.SetRange("Source Line No.", SalesLine_LT."Line No.");
                OnAfterFilterWhseShpmtLineSource(SalesLine_LT, WhseShpmtLine_LT);
                WhseShpmtLine_LT.CalcSums("Qty. Outstanding (Base)");
                WhseShpmtLineOutstandingQty := Round(
                    WhseShpmtLine_LT."Qty. Outstanding (Base)" / SalesLine_LT."Qty. per Unit of Measure",
                    UoMMgt.QtyRndPrecision());

                QuantityToShip_L := PickingProposalLine_LT.Quantity;

                // Prüfen, ob unterdessen mehr zuteilbar ist wegen Umlagerungen...
                if PickingProposalLine_LT."Qty. not allocated" > 0 then begin
                    OnBeforeReQtyToAllocate(SalesLine_LT, QuantityToShip_L, DecimalBuffer_L, IsHandled);
                    if not IsHandled then begin
                        DecimalBuffer_L := GetQuantityToAllocate(SalesLine_LT);

                        if DecimalBuffer_L > PickingProposalLine_LT."Qty. not allocated" then
                            QuantityToShip_L := QuantityToShip_L + PickingProposalLine_LT."Qty. not allocated"
                        else
                            QuantityToShip_L := QuantityToShip_L + DecimalBuffer_L;
                    end;
                end;

                SalesLineCorrQty_L := PickingProposalLine_LT."Source Quantity" - SalesLine_LT."Outstanding Quantity";
                WhseShpmtLineCorrQty_L := WhseShpmtLineOutstandingQty - PickingProposalLine_LT."Outst. Qty. in Whse. Shipment";

                if SalesLineCorrQty_L > 0 then
                    QuantityToShip_L := QuantityToShip_L - SalesLineCorrQty_L;

                if WhseShpmtLineCorrQty_L > 0 then
                    QuantityToShip_L := QuantityToShip_L - WhseShpmtLineCorrQty_L;

                if WhseShpmtLineOutstandingQty < PickingProposalLine_LT.Quantity then
                    AllProcessableProposalLinesCoveredByWhseShipment_L := false;
                if SalesLine_LT."Outstanding Quantity" = PickingProposalLine_LT."Source Quantity" then
                    AllProcessableProposalLineQuantitiesChanged_L := false;

                if QuantityToShip_L <> 0 then begin
                    OnBeforeFindWhseShipmentHeader(PickingProposalLine_LT, PickingProposalHeader_PT);
                    if not FindWhseShpmtHeader(WhseShpmtHeader_LT, SalesLine_LT, AllocationDocumentNo_L, FilterAllocationDocNo_P, PickingProposalLine_LT."Customer Block Reason Code") then begin
                        InsertWhseShpmtHeader(WhseShpmtHeader_LT, SalesLine_LT, CopyStr(PickingProposalHeader_PT."Whs. Shipments for User", 1, 20));
                        WhseShpmtHeader_LT."BET FN Allocation Document No" := PickingProposalLine_LT."Document No.";
                        WhseShpmtHeader_LT."BET FN Customer Block Rsn Code" := PickingProposalLine_LT."Customer Block Reason Code";
                        OnBeforeModifyCreatedWhseShpmtHeader(WhseShpmtHeader_LT, PickingProposalHeader_PT, PickingProposalLine_LT);
                        WhseShpmtHeader_LT.Modify();

                        CreatedWhseShpmtHeader_PT.Init();
                        CreatedWhseShpmtHeader_PT.TransferFields(WhseShpmtHeader_LT);
                        CreatedWhseShpmtHeader_PT.Insert();
                    end;

                    //prüfen ob für Auftragszeile schon im konkreten WA eine Zeile existiert
                    //wenn nein dann wie bisher
                    if ExistShpmtLineForSalesline(WhseShpmtHeader_LT, SalesLine_LT, WhseShpmtLine_LT) then begin
                        //erhöhe Menge in WA Zeile
                        WhseShpmtLine_LT.Validate(Quantity, WhseShpmtLine_LT.Quantity + QuantityToShip_L);
                        WhseShpmtLine_LT."BET FN Allocation Document No" := PickingProposalLine_LT."Document No.";
                        OnBeforeModifyWhseShpmtLine(WhseShpmtLine_LT, WhseShpmtHeader_LT, SalesLine_LT, PickingProposalLine_LT);
                        WhseShpmtLine_LT.Modify();
                    end else begin
                        // WhseCreateSourceDoc_LC.SetOutstandingQuantity_FN(QuantityToShip_L);  //Menge setzen
                        // WhseCreateSourceDoc_LC.FromSalesLine2ShptLine(WhseShpmtHeader_LT, SalesLine_LT);
                        // WhseCreateSourceDoc_LC.GetWhseShpmtLine_FN(WhseShpmtLine_LT);
                        // WhseShpmtLine_LT.SetRecFilter();
                        // WhseShpmtLine_LT.FindSet(true);
                        // create shipment line
                        SalesWarehouseMgt.FromSalesLine2ShptLine(WhseShpmtHeader_LT, SalesLine_LT);
                        // find created shipment line
                        WhseShpmtLine_LT.Reset();
                        WhseShpmtLine_LT.SetCurrentKey("No.", "Line No."); // sort by PK
                        WhseShpmtLine_LT.SetRange("No.", WhseShpmtHeader_LT."No.");
                        WhseShpmtLine_LT.SetRange("Source Type", Database::"Sales Line");
                        WhseShpmtLine_LT.SetRange("Source Subtype", SalesLine_LT."Document Type");
                        WhseShpmtLine_LT.SetRange("Source No.", SalesLine_LT."Document No.");
                        WhseShpmtLine_LT.SetRange("Source Line No.", SalesLine_LT."Line No.");

                        WhseShpmtLine_LT.ReadIsolation(WhseShpmtLine_LT.ReadIsolation::UpdLock);
                        WhseShpmtLine_LT.FindLast();
                        WhseShpmtLine_LT.Validate(Quantity, QuantityToShip_L);

                        WhseShpmtLine_LT."BET FN Allocation Document No" := PickingProposalLine_LT."Document No.";
                        OnBeforeModifyWhseShpmtLine(WhseShpmtLine_LT, WhseShpmtHeader_LT, SalesLine_LT, PickingProposalLine_LT);
                        WhseShpmtLine_LT.Modify();
                    end;

                    PickingProposalLine_LT."Whs. Shipment No." := WhseShpmtLine_LT."No.";
                    PickingProposalLine_LT."Whs. Shipment Line No." := WhseShpmtLine_LT."Line No.";

                    PickingProposalLine_LT."To Delete" := true;
                    PickingProposalLine_LT.Modify();
                end;

                Index_L := Index_L + 1;
                if Index_L mod UpdateIterations_L = 0 then
                    Window_L.Update(1, Round(Index_L / Count_L * 10000, 1));
            until PickingProposalLine_LT.Next() = 0;
        end;

        if not FilteredByAggregation_P then begin
            PickingProposalHeader_PT.Status := PickingProposalHeader_PT.Status::Allocated;
            PickingProposalHeader_PT.Modify();

            PickingProposalLine_LT.Reset();
            PickingProposalLine_LT.SetRange("Document No.", PickingProposalHeader_PT."No.");
            PickingProposalLine_LT.ModifyAll(Finished, true);
        end;

        if CreatedWhseShpmtHeader_PT.IsEmpty() and (NoWhseShipmentCreatedMessage_P = '') then
            if ProcessableProposalLineExists_L then begin
                if AllProcessableProposalLinesCoveredByWhseShipment_L then
                    NoWhseShipmentCreatedMessage_P := CoveredByWhseShipmentsMsg
                else
                    if AllProcessableProposalLineQuantitiesChanged_L then
                        NoWhseShipmentCreatedMessage_P := QuantityChangedMsg
                    else
                        NoWhseShipmentCreatedMessage_P := NoWhseShipmentCreatedMsg;
            end else
                if not RelevantPickingProposalLineFact_LT.IsEmpty() and RelevantNonZeroQuantityPickingProposalLineFact_LT.IsEmpty() then
                    NoWhseShipmentCreatedMessage_P := NoFreeAvailabilityMsg
                else
                    if PickingProposalHeader_PT."Use Threshold Value" and not RelevantNonZeroQuantityPickingProposalLineFact_LT.IsEmpty() then
                        NoWhseShipmentCreatedMessage_P := ThresholdMsg
                    else
                        if PickingProposalLineFact_LT.IsEmpty() then
                            NoWhseShipmentCreatedMessage_P := NoEligiblePreselectionMsg
                        else
                            NoWhseShipmentCreatedMessage_P := NoWhseShipmentCreatedMsg;

        OnAfterCreateWhseShipments(PickingProposalHeader_PT, CreatedWhseShpmtHeader_PT);
    end;

    procedure MarkLinesForDeleteFromAggr(PickingProposalAggregation_PT: Record "BET FN Picking Proposal Agg")
    var
        PickingProposalHeader_LT: Record "BET FN Picking Proposal Header";
        PickingProposalLine_LT: Record "BET FN Picking Proposal Line";
    begin
        PickingProposalLine_LT.Reset();
        PickingProposalLine_LT.SetRange("Document No.", PickingProposalAggregation_PT."Document No.");
        PickingProposalLine_LT.SetRange("Location Code", PickingProposalAggregation_PT."Location Code");

        case PickingProposalAggregation_PT."Aggregation Level" of
            1:
                PickingProposalLine_LT.SetRange("Item No.", PickingProposalAggregation_PT."Item No.");
            2:
                begin
                    PickingProposalLine_LT.SetRange("Item No.", PickingProposalAggregation_PT."Item No.");
                    PickingProposalLine_LT.SetRange("Source Type", PickingProposalAggregation_PT."Source Type");
                    PickingProposalLine_LT.SetRange("Source Subtype", PickingProposalAggregation_PT."Source Subtype");
                    PickingProposalLine_LT.SetRange("Source No.", PickingProposalAggregation_PT."Source No.");
                    PickingProposalLine_LT.SetRange("Source Document", PickingProposalAggregation_PT."Source Document");
                end;
        end;

        PickingProposalHeader_LT.Get(PickingProposalAggregation_PT."Document No.");
        if PickingProposalHeader_LT."Split by Shipment Date" then
            PickingProposalLine_LT.SetRange("Shipment Date", PickingProposalAggregation_PT."Shipment Date");

        PickingProposalLine_LT.ModifyAll("To Delete", true);
    end;

    procedure UpdateAndDeleteLines(DocumentNo_P: Code[20])
    var
        PickingProposalLine_LT: Record "BET FN Picking Proposal Line";
        TempPickingProposalLine1_LTT: Record "BET FN Picking Proposal Line" temporary;
        TempPickingProposalLine2_LTT: Record "BET FN Picking Proposal Line" temporary;
        Window_L: Dialog;
        Count_L: Integer;
        Index_L: Integer;
        NextLineNo_L: Integer;
    begin
        NextLineNo_L := 1;

        PickingProposalLine_LT.Reset();
        PickingProposalLine_LT.SetCurrentKey("Document No.", "To Delete");

        PickingProposalLine_LT.SetRange("Document No.", DocumentNo_P);
        PickingProposalLine_LT.SetRange("To Delete", true);
        if PickingProposalLine_LT.Find('-') then begin
            Window_L.Open('@1@@@@@@@@@@@@@@@@@@@@');
            Count_L := PickingProposalLine_LT.Count();
            repeat
                TempPickingProposalLine1_LTT.Reset();
                TempPickingProposalLine1_LTT.SetCurrentKey("Item No.");
                TempPickingProposalLine1_LTT.SetRange("Item No.", PickingProposalLine_LT."Item No.");
                TempPickingProposalLine1_LTT.SetRange("Location Code", PickingProposalLine_LT."Location Code");
                if TempPickingProposalLine1_LTT.IsEmpty() then begin
                    TempPickingProposalLine1_LTT.Init();
                    TempPickingProposalLine1_LTT."Item No." := PickingProposalLine_LT."Item No.";
                    TempPickingProposalLine1_LTT."Location Code" := PickingProposalLine_LT."Location Code";
                    TempPickingProposalLine1_LTT."Line No." := NextLineNo_L;
                    NextLineNo_L := NextLineNo_L + 1;
                    TempPickingProposalLine1_LTT.Insert();
                end;

                TempPickingProposalLine2_LTT.Reset();
                TempPickingProposalLine2_LTT.SetCurrentKey("Source No.");
                TempPickingProposalLine2_LTT.SetRange("Item No.", PickingProposalLine_LT."Item No.");
                TempPickingProposalLine2_LTT.SetRange("Location Code", PickingProposalLine_LT."Location Code");
                TempPickingProposalLine2_LTT.SetRange("Colour Code", PickingProposalLine_LT."Colour Code");
                TempPickingProposalLine2_LTT.SetRange("Size Run Code", PickingProposalLine_LT."Size Run Code");
                TempPickingProposalLine2_LTT.SetRange("Source Type", PickingProposalLine_LT."Source Type");
                TempPickingProposalLine2_LTT.SetRange("Source Subtype", PickingProposalLine_LT."Source Subtype");
                TempPickingProposalLine2_LTT.SetRange("Source No.", PickingProposalLine_LT."Source No.");
                TempPickingProposalLine2_LTT.SetRange("Source Document", PickingProposalLine_LT."Source Document");
                if TempPickingProposalLine2_LTT.IsEmpty() then begin

                    TempPickingProposalLine2_LTT.Init();
                    TempPickingProposalLine2_LTT."Item No." := PickingProposalLine_LT."Item No.";
                    TempPickingProposalLine2_LTT."Location Code" := PickingProposalLine_LT."Location Code";
                    TempPickingProposalLine2_LTT."Colour Code" := PickingProposalLine_LT."Colour Code";
                    TempPickingProposalLine2_LTT."Size Run Code" := PickingProposalLine_LT."Size Run Code";
                    TempPickingProposalLine2_LTT."Source Type" := PickingProposalLine_LT."Source Type";
                    TempPickingProposalLine2_LTT."Source Subtype" := PickingProposalLine_LT."Source Subtype";
                    TempPickingProposalLine2_LTT."Source No." := PickingProposalLine_LT."Source No.";
                    TempPickingProposalLine2_LTT."Source Document" := PickingProposalLine_LT."Source Document";
                    TempPickingProposalLine2_LTT."Line No." := NextLineNo_L;
                    NextLineNo_L := NextLineNo_L + 1;
                    TempPickingProposalLine2_LTT.Insert();
                end;

                Index_L := Index_L + 1;
                if Index_L mod 10 = 0 then
                    Window_L.Update(1, Round(Index_L / Count_L * 10000, 1));
            until PickingProposalLine_LT.Next() = 0;
        end;

        PickingProposalLine_LT.Reset();

        PickingProposalLine_LT.SetCurrentKey("Document No.", "To Delete");
        PickingProposalLine_LT.SetRange("Document No.", DocumentNo_P);
        PickingProposalLine_LT.SetRange("To Delete", true);

        if not PickingProposalLine_LT.IsEmpty() then
            PickingProposalLine_LT.DeleteAll();

        TempPickingProposalLine1_LTT.Reset();
        if TempPickingProposalLine1_LTT.Find('-') then
            repeat
                CreateAggregations(DocumentNo_P, TempPickingProposalLine1_LTT."Item No.", TempPickingProposalLine1_LTT."Location Code");
            until TempPickingProposalLine1_LTT.Next() = 0;
    end;

    procedure ReopenPickingProposal(var PickingProposalHeader_PT: Record "BET FN Picking Proposal Header"; IsCalledFromDelete_P: Boolean)
    var
        PickingProposalItemPresel_LT: Record "BET FN Pickg Prpsl Item Presel";
        PickingProposalPreselDet_LT: Record "BET FN Pickg Prpsl Presel Dtl";
        PickingProposalAggregation_LT: Record "BET FN Picking Proposal Agg";
        PickingProposalLine_LT: Record "BET FN Picking Proposal Line";
        PickingProposalPreselection_LT: Record "BET FN Picking Proposal Presel";
        ConfirmManagement: Codeunit "Confirm Management";
        ReopeningQst: Label 'Reopening %1 %2. Continue?', Comment = '%1 %2';
    begin
        if not IsCalledFromDelete_P then begin
            if not ConfirmManagement.GetResponse(StrSubstNo(ReopeningQst, PickingProposalHeader_PT.TableCaption(), PickingProposalHeader_PT."No."), false) then
                exit;

            PickingProposalHeader_PT.Status := PickingProposalHeader_PT.Status::Open;
            PickingProposalHeader_PT.Modify();
        end;

        PickingProposalLine_LT.Reset();
        PickingProposalLine_LT.SetRange("Document No.", PickingProposalHeader_PT."No.");
        PickingProposalLine_LT.DeleteAll();

        PickingProposalAggregation_LT.Reset();
        PickingProposalAggregation_LT.SetRange("Document No.", PickingProposalHeader_PT."No.");
        PickingProposalAggregation_LT.DeleteAll();

        PickingProposalPreselection_LT.Reset();
        PickingProposalPreselection_LT.SetRange("Document No.", PickingProposalHeader_PT."No.");
        PickingProposalPreselection_LT.DeleteAll();

        PickingProposalPreselDet_LT.Reset();
        PickingProposalPreselDet_LT.SetRange("Document No.", PickingProposalHeader_PT."No.");
        PickingProposalPreselDet_LT.DeleteAll();

        PickingProposalItemPresel_LT.Reset();
        PickingProposalItemPresel_LT.SetRange("Picking Proposal No.", PickingProposalHeader_PT."No.");
        PickingProposalItemPresel_LT.DeleteAll();
    end;

    procedure FinishAllocation(var PickingProposalHeader_PT: Record "BET FN Picking Proposal Header")
    var
        PickingProposalLine_LT: Record "BET FN Picking Proposal Line";
    begin
        CreateAggregations(PickingProposalHeader_PT."No.", '', '');

        PickingProposalLine_LT.Reset();
        PickingProposalLine_LT.SetRange("Document No.", PickingProposalHeader_PT."No.");
        PickingProposalLine_LT.SetRange("To Process", true);
        if not PickingProposalLine_LT.IsEmpty() then begin
            PickingProposalHeader_PT.Status := PickingProposalHeader_PT.Status::Finished;
            PickingProposalHeader_PT.Modify();
        end else
            ReopenPickingProposal(PickingProposalHeader_PT, true);
    end;

    procedure InsertWhseShpmtHeader(var WhseShpmtHeader_PT: Record "Warehouse Shipment Header"; SalesLine_PT: Record "Sales Line"; AssignToUser_P: Code[20])
    var
        WhseShpmtHeaderFunctions_LC: Codeunit "BET FN Whse Shpt Hdr Funcs";
    begin
        WhseShpmtHeader_PT.Init();
        WhseShpmtHeader_PT."No." := '';

        WhseShpmtHeader_PT."Location Code" := SalesLine_PT."Location Code";
        WhseShpmtHeader_PT."BET FN Destination Type" := WhseShpmtHeader_PT."BET FN Destination Type"::Customer;
        WhseShpmtHeader_PT."BET FN Destination No" := SalesLine_PT."Sell-to Customer No.";
        WhseShpmtHeader_PT.Insert(true);
        // WhseShpmtHeader_PT.FillWhseShpmtHeaderFields_FN(WhseShpmtHeader_PT,SalesLine_PT);
        WhseShpmtHeaderFunctions_LC.FillWhseShpmtHeaderFields_FN(WhseShpmtHeader_PT, SalesLine_PT);
        if AssignToUser_P <> '' then
            WhseShpmtHeader_PT.Validate("Assigned User ID", AssignToUser_P);
        VASHandling(WhseShpmtHeader_PT, SalesLine_PT);
        OnBeforeModifyWhseShpmtHeader(WhseShpmtHeader_PT, SalesLine_PT);
        WhseShpmtHeader_PT.Modify();
    end;

    local procedure VASHandling(var WhseShpmtHeader_PT: Record "Warehouse Shipment Header"; SalesLine_PT: Record "Sales Line")
    var
        SalesHeader: Record "Sales Header";
        ValueAddedServMgt: Codeunit "BET FN Value Added Serv. Mgt.";
    begin
        SalesHeader.Get(SalesLine_PT."Document Type", SalesLine_PT."Document No.");
        ValueAddedServMgt.VASSalesHeader2WhseShptHeader(SalesHeader, WhseShpmtHeader_PT);
    end;

    procedure FindWhseShpmtHeader(var WhseShpmtHeader_PT: Record "Warehouse Shipment Header"; SalesLine_PT: Record "Sales Line"; AllocationDocumentNo_P: Code[20]; FilterAllocationDocNo_P: Boolean; CustomerBlockReasonCode_P: Code[10]): Boolean
    var
        SalesHeader_LT: Record "Sales Header";
    begin
        SalesHeader_LT.Get(SalesLine_PT."Document Type", SalesLine_PT."Document No.");

        WhseShpmtHeader_PT.Reset();
        WhseShpmtHeader_PT.SetRange("Location Code", SalesLine_PT."Location Code");
        WhseShpmtHeader_PT.SetRange("Shipping Agent Code", SalesHeader_LT."Shipping Agent Code");
        WhseShpmtHeader_PT.SetRange("Shipping Agent Service Code", SalesHeader_LT."Shipping Agent Service Code");
        //WhseShpmtHeader_PT.SetRange("Shipment Date",SalesLine_PT."Shipment Date");
        if SalesLine_PT."Shipment Date" > WorkDate() then
            WhseShpmtHeader_PT.SetRange("Shipment Date", SalesLine_PT."Shipment Date")
        else
            WhseShpmtHeader_PT.SetFilter("Shipment Date", '<=%1', WorkDate());

        WhseShpmtHeader_PT.SetRange("BET FN Source Type", Database::"Sales Line");
        WhseShpmtHeader_PT.SetRange("BET FN Source Subtype", SalesLine_PT."Document Type");
        WhseShpmtHeader_PT.SetRange("BET FN Source Document", WhseShpmtHeader_PT."BET FN Source Document"::"Sales Order");
        WhseShpmtHeader_PT.SetRange(Status, WhseShpmtHeader_PT.Status::Open);
        WhseShpmtHeader_PT.SetRange("BET FN Currency Code", SalesHeader_LT."Currency Code");
        WhseShpmtHeader_PT.SetRange("Shipment Method Code", SalesHeader_LT."Shipment Method Code");
        WhseShpmtHeader_PT.SetRange("BET FN Destination Type", WhseShpmtHeader_PT."BET FN Destination Type"::Customer);
        WhseShpmtHeader_PT.SetRange("BET FN Destination No", SalesLine_PT."Sell-to Customer No.");
        WhseShpmtHeader_PT.SetRange("BET FN Bill-to Customer No.", SalesLine_PT."Bill-to Customer No.");
        WhseShpmtHeader_PT.SetRange("BET FN Ship To Name", SalesHeader_LT."Ship-to Name");
        WhseShpmtHeader_PT.SetRange("BET FN Ship To Name 2", SalesHeader_LT."Ship-to Name 2");
        WhseShpmtHeader_PT.SetRange("BET FN Ship To Address", SalesHeader_LT."Ship-to Address");
        WhseShpmtHeader_PT.SetRange("BET FN Ship To Address 2", SalesHeader_LT."Ship-to Address 2");
        WhseShpmtHeader_PT.SetRange("BET FN Ship To City", SalesHeader_LT."Ship-to City");
        WhseShpmtHeader_PT.SetRange("BET FN Ship To Contact", SalesHeader_LT."Ship-to Contact");
        WhseShpmtHeader_PT.SetRange("BET FN Ship To Posting Code", SalesHeader_LT."Ship-to Post Code");
        WhseShpmtHeader_PT.SetRange("BET FN Ship To County", SalesHeader_LT."Ship-to County");
        WhseShpmtHeader_PT.SetRange("BET FN Ship To Cntry Rgn Code", SalesHeader_LT."Ship-to Country/Region Code");

        if FilterAllocationDocNo_P then
            WhseShpmtHeader_PT.SetRange("BET FN Allocation Document No", AllocationDocumentNo_P);

        //bei Vorauskasse immer nur EIN Auftrag je Warenausgang
        if (SalesHeader_LT."Prepayment %" <> 0) then
            WhseShpmtHeader_PT.SetRange("BET FN Source No", SalesLine_PT."Document No.");
        if SalesHeader_LT."BET FN Per Order One Whse Shpt" then begin
            WhseShpmtHeader_PT.SetRange("BET FN Per Order One Whse Shpt", true);
            WhseShpmtHeader_PT.SetRange("BET FN Source No", SalesLine_PT."Document No.");
        end else
            WhseShpmtHeader_PT.SetRange("BET FN Per Order One Whse Shpt", false);
        WhseShpmtHeader_PT.SetRange("BET FN Prepayment Invoice Pstd", false); //wenn Vorauszahlungsrechnung erstellt/gebucht, nicht mehr anfügen
        WhseShpmtHeader_PT.SetRange("BET FN Customer Block Rsn Code", CustomerBlockReasonCode_P);
        OnAfterFilterWhseShipmentHeader(WhseShpmtHeader_PT, SalesLine_PT, SalesHeader_LT);
        exit(WhseShpmtHeader_PT.FindFirst());
    end;

    procedure FinishPickingProposal(var PickingProposalHeader_PT: Record "BET FN Picking Proposal Header"; AskConfirm_P: Boolean)
    var
        PickingProposalLine_LT: Record "BET FN Picking Proposal Line";
        ConfirmManagement: Codeunit "Confirm Management";
        FinishingQst: Label 'Finishing %1 %2. Continue?', Comment = '%1 %2';
    begin
        if AskConfirm_P then
            if not ConfirmManagement.GetResponse(StrSubstNo(FinishingQst, PickingProposalHeader_PT.TableCaption(), PickingProposalHeader_PT."No."), false) then
                exit;

        PickingProposalHeader_PT.Status := PickingProposalHeader_PT.Status::Finished;
        PickingProposalHeader_PT.Modify();

        PickingProposalLine_LT.Reset();
        PickingProposalLine_LT.SetRange("Document No.", PickingProposalHeader_PT."No.");
        PickingProposalLine_LT.ModifyAll(Finished, true);
    end;

    procedure ExistShpmtLineForSalesline(WarehouseShipmentHeader_LPT: Record "Warehouse Shipment Header"; SalesLine_LPT: Record "Sales Line"; var WarehouseShipmentLine_RPT: Record "Warehouse Shipment Line"): Boolean
    begin
        WarehouseShipmentLine_RPT.SetRange("No.", WarehouseShipmentHeader_LPT."No.");
        WarehouseShipmentLine_RPT.SetRange("Source Type", Database::"Sales Line");
        WarehouseShipmentLine_RPT.SetRange("Source Subtype", SalesLine_LPT."Document Type");
        WarehouseShipmentLine_RPT.SetRange("Source No.", SalesLine_LPT."Document No.");
        WarehouseShipmentLine_RPT.SetRange("Source Line No.", SalesLine_LPT."Line No.");

        WarehouseShipmentLine_RPT.SetRange("Item No.", SalesLine_LPT."No.");
        WarehouseShipmentLine_RPT.SetRange("Variant Code", SalesLine_LPT."Variant Code");
        exit(WarehouseShipmentLine_RPT.FindFirst());
    end;

    procedure Preselection(var PickingProposalPresFilter_PT: Record "BET FN Picking Prpsl Pres Fltr"; var PickingProposalHeader_PT: Record "BET FN Picking Proposal Header"; CalledFromSingleOrder_P: Boolean; OrdersWithItemNo_P: Code[200]; OrdersWithItemNo2_P: Code[200]; OrdersItemCat_P: Code[200])
    var
        PickProposalItemPreselect_LT: Record "BET FN Pickg Prpsl Item Presel";
        PickingProposalPreselection_LT: Record "BET FN Picking Proposal Presel";
        PickingProposalPresOrder_LT: Record "BET FN Picking Proposal Presel";
        TempPickingPropQtyBuffer_LTT: Record "BET FN Picking Prop Qty Buf" temporary;
        SalesLine_LT: Record "Sales Line";
        PickingProposal_LQ: Query "BET FN Picking Proposal";
        ExistsSourceNoInPickingProp_L: Boolean;
        IsHandled: Boolean;
        Dialog_L: Dialog;
        NextLineNo_L: Integer;
        CalculateValuesLbl: Label 'Calculating Values...';
        CancelledErr: Label 'Cancelled.';
        FilterIsEmptyErr: Label 'Filter %1 is empty.', Comment = '%1';
        OrderNoIsEmptyErr: Label 'Order no. is empty.';
    begin
        OnBeforePreselection(PickingProposalPresFilter_PT, PickingProposalHeader_PT, CalledFromSingleOrder_P, OrdersWithItemNo_P, OrdersWithItemNo2_P, OrdersItemCat_P, IsHandled);
        if IsHandled then
            exit;

        PickingProposalHeader_PT.TestField("No.");
        PickingProposalHeader_PT.TestField(Status, PickingProposalHeader_PT.Status::Open);

        TempPickingPropQtyBuffer_LTT.Reset();
        TempPickingPropQtyBuffer_LTT.DeleteAll();

        Dialog_L.Open(CalculateValuesLbl);
        if CalledFromSingleOrder_P then begin
            if PickingProposalPresFilter_PT.GetFilter("Sales Document No.") = '' then
                Error(OrderNoIsEmptyErr);
        end else
            if PickingProposalPresFilter_PT.GetFilter("Shipment Date") = '' then
                Error(FilterIsEmptyErr, PickingProposalPresFilter_PT.FieldCaption("Shipment Date"));
        OnBeforeStartWithQuerry(PickingProposalHeader_PT, PickingProposalPresFilter_PT, TempPickingPropQtyBuffer_LTT, NextLineNo_L, IsHandled);
        if not IsHandled then begin
            PickProposalItemPreselect_LT.Reset();
            PickProposalItemPreselect_LT.SetRange("Picking Proposal No.", PickingProposalHeader_PT."No.");
            if not PickProposalItemPreselect_LT.FindSet(false) then begin
                //ohne Artikelmengenvorauswahl
                Clear(PickingProposal_LQ);
                PickingProposal_LQ.SetFilter(Filter_ItemNo, PickingProposalPresFilter_PT.GetFilter("Item No."));
                PickingProposal_LQ.SetFilter(Filter_ItemNo_2, PickingProposalPresFilter_PT.GetFilter("Item No. 2"));
                PickingProposal_LQ.SetFilter(Filter_Colour, PickingProposalPresFilter_PT.GetFilter(Colour));
                PickingProposal_LQ.SetFilter(Filter_SizeRun, PickingProposalPresFilter_PT.GetFilter("Size Run"));
                PickingProposal_LQ.SetFilter(Filter_Size, PickingProposalPresFilter_PT.GetFilter(Size));
                PickingProposal_LQ.SetFilter(Filter_Location_Code, PickingProposalPresFilter_PT.GetFilter("Location Code"));
                PickingProposal_LQ.SetFilter(Filter_Shipment_Date, PickingProposalPresFilter_PT.GetFilter("Shipment Date"));
                PickingProposal_LQ.SetFilter(Filter_DocumentNo, PickingProposalPresFilter_PT.GetFilter("Sales Document No."));
                PickingProposal_LQ.SetFilter(Filter_Sell_to_Customer_No, PickingProposalPresFilter_PT.GetFilter("Sell-to Customer No."));
                PickingProposal_LQ.SetFilter(Filter_Ship_to_Country_Region, PickingProposalPresFilter_PT.GetFilter("Ship-to Country/Region Code"));
                PickingProposal_LQ.SetFilter(Filter_Order_Season, PickingProposalPresFilter_PT.GetFilter("Order Season"));
                PickingProposal_LQ.SetFilter(Filter_Order_Type_variable, PickingProposalPresFilter_PT.GetFilter("Order Type (variable)"));
                PickingProposal_LQ.SetFilter(Filter_Status, '%1|%2', Enum::"Sales Document Status"::Released, Enum::"Sales Document Status"::"Pending Prepayment");
                PickingProposal_LQ.SetFilter(Filter_Shipment_Method_Code, PickingProposalPresFilter_PT.GetFilter("Shipment Method Code"));
                PickingProposal_LQ.SetFilter(Filter_Shipping_Agent_Code, PickingProposalPresFilter_PT.GetFilter("Shipping Agent Code"));
                PickingProposal_LQ.SetFilter(Filter_Currency_Code, PickingProposalPresFilter_PT.GetFilter("Currency Code"));
                PickingProposal_LQ.SetFilter(Filter_Customer_Group, PickingProposalPresFilter_PT.GetFilter("Customer Group"));
                PickingProposal_LQ.SetFilter(Filter_Priority, PickingProposalPresFilter_PT.GetFilter(Priority));
                PickingProposal_LQ.SetFilter(Filter_Salesperson_Code, PickingProposalPresFilter_PT.GetFilter("Salesperson Code"));
                PickingProposal_LQ.SetRange(Filter_BlockOrder, false);
                PickingProposal_LQ.SetFilter(BET_FN_Final_Customer_No_, PickingProposalPresFilter_PT.GetFilter("Final Customer No."));
                PickingProposal_LQ.SetFilter(BET_FN_ICDS_Sales_Doc_No_, PickingProposalPresFilter_PT.GetFilter("Final Sales Order No."));
                OnAfterFilterQueryPickingProposal(PickingProposal_LQ, PickingProposalPresFilter_PT);
                PickingProposal_LQ.Open();
                while PickingProposal_LQ.Read() do begin
                    SalesLine_LT.Get(PickingProposal_LQ.Document_Type, PickingProposal_LQ.Document_No, PickingProposal_LQ.Line_No);
                    ExistsSourceNoInPickingProp_L := ExistsSourceNoInPickingProposal(SalesLine_LT."Document No.", SalesLine_LT."Line No.");
                    SalesLine_LT.CalcFields("Whse. Outstanding Qty. (Base)");
                    if (SalesLine_LT."Outstanding Qty. (Base)" - SalesLine_LT."Whse. Outstanding Qty. (Base)" > 0) and (not ExistsSourceNoInPickingProp_L) then begin
                        NextLineNo_L := NextLineNo_L + 1;
                        CreatePreselectionDetail(PickingProposalHeader_PT, SalesLine_LT, NextLineNo_L, TempPickingPropQtyBuffer_LTT);
                    end;

                end;
                PickingProposal_LQ.Close();
            end else
                //Zuteilung nur der Artikel zuvor eingetragen wurden
                repeat
                    Clear(PickingProposal_LQ);
                    PickingProposal_LQ.SetFilter(Filter_ItemNo, PickProposalItemPreselect_LT."Item No.");
                    PickingProposal_LQ.SetFilter(Filter_ItemNo_2, PickProposalItemPreselect_LT."Item No. 2");
                    PickingProposal_LQ.SetFilter(Filter_Colour, PickProposalItemPreselect_LT."Colour Code");
                    PickingProposal_LQ.SetFilter(Filter_SizeRun, PickProposalItemPreselect_LT."Size Run");
                    PickingProposal_LQ.SetFilter(Filter_Size, PickProposalItemPreselect_LT.Size);
                    PickingProposal_LQ.SetFilter(Filter_Location_Code, PickProposalItemPreselect_LT."Location Code");

                    PickingProposal_LQ.SetFilter(Filter_Shipment_Date, PickingProposalPresFilter_PT.GetFilter("Shipment Date"));
                    PickingProposal_LQ.SetFilter(Filter_DocumentNo, PickingProposalPresFilter_PT.GetFilter("Sales Document No."));
                    PickingProposal_LQ.SetFilter(Filter_Sell_to_Customer_No, PickingProposalPresFilter_PT.GetFilter("Sell-to Customer No."));
                    PickingProposal_LQ.SetFilter(Filter_Ship_to_Country_Region, PickingProposalPresFilter_PT.GetFilter("Ship-to Country/Region Code"));
                    PickingProposal_LQ.SetFilter(Filter_Order_Season, PickingProposalPresFilter_PT.GetFilter("Order Season"));
                    PickingProposal_LQ.SetFilter(Filter_Order_Type_variable, PickingProposalPresFilter_PT.GetFilter("Order Type (variable)"));
                    PickingProposal_LQ.SetFilter(Filter_Status, '%1|%2', Enum::"Sales Document Status"::Released, Enum::"Sales Document Status"::"Pending Prepayment");
                    PickingProposal_LQ.SetFilter(Filter_Shipment_Method_Code, PickingProposalPresFilter_PT.GetFilter("Shipment Method Code"));
                    PickingProposal_LQ.SetFilter(Filter_Shipping_Agent_Code, PickingProposalPresFilter_PT.GetFilter("Shipping Agent Code"));
                    PickingProposal_LQ.SetFilter(Filter_Currency_Code, PickingProposalPresFilter_PT.GetFilter("Currency Code"));
                    PickingProposal_LQ.SetFilter(Filter_Customer_Group, PickingProposalPresFilter_PT.GetFilter("Customer Group"));
                    PickingProposal_LQ.SetFilter(Filter_Priority, PickingProposalPresFilter_PT.GetFilter(Priority));
                    PickingProposal_LQ.SetFilter(Filter_Salesperson_Code, PickingProposalPresFilter_PT.GetFilter("Salesperson Code"));
                    PickingProposal_LQ.SetRange(Filter_BlockOrder, false);
                    PickingProposal_LQ.SetFilter(BET_FN_Final_Customer_No_, PickingProposalPresFilter_PT.GetFilter("Final Customer No."));
                    PickingProposal_LQ.SetFilter(BET_FN_ICDS_Sales_Doc_No_, PickingProposalPresFilter_PT.GetFilter("Final Sales Order No."));
                    OnAfterFilterQueryPickingProposalItem(PickingProposal_LQ, PickingProposalPresFilter_PT, PickProposalItemPreselect_LT);

                    PickingProposal_LQ.Open();
                    while PickingProposal_LQ.Read() do begin
                        SalesLine_LT.Get(PickingProposal_LQ.Document_Type, PickingProposal_LQ.Document_No, PickingProposal_LQ.Line_No);
                        SalesLine_LT.CalcFields("Whse. Outstanding Qty. (Base)");
                        if SalesLine_LT."Outstanding Qty. (Base)" - SalesLine_LT."Whse. Outstanding Qty. (Base)" > 0 then begin
                            NextLineNo_L := NextLineNo_L + 1;
                            CreatePreselectionDetail(PickingProposalHeader_PT, SalesLine_LT, NextLineNo_L, TempPickingPropQtyBuffer_LTT);
                        end;

                    end;
                    PickingProposal_LQ.Close();
                until PickProposalItemPreselect_LT.Next() = 0;


            PickingProposalHeader_PT."Selected Filter" := CopyStr(PickingProposal_LQ.GetFilters(), 1, MaxStrLen(PickingProposalHeader_PT."Selected Filter"));
            PickingProposalHeader_PT.Status := PickingProposalHeader_PT.Status::"Preselection created";
            PickingProposalHeader_PT.Modify();
        end;
        case PickingProposalHeader_PT."Allocation sequence" of
            PickingProposalHeader_PT."Allocation sequence"::"Customer and Order sorted by Max Shipment Amount":
                CreatePreselectionCustOrder(PickingProposalHeader_PT);
            PickingProposalHeader_PT."Allocation sequence"::"Order sorted by Priority and Order Date":
                CreatePreselectionOrder(PickingProposalHeader_PT);
            else begin
                IsHandled := false;
                OnCreatePreselectionElseCase_PreSelection(PickingProposalHeader_PT, IsHandled);
                if not IsHandled then
                    Error(CancelledErr);
            end;
        end;


        //Filter Sendungswert
        if PickingProposalHeader_PT."Max. Outst. Amount Filter" <> 0 then
            case PickingProposalHeader_PT."Allocation sequence" of
                PickingProposalHeader_PT."Allocation sequence"::"Customer and Order sorted by Max Shipment Amount":
                    begin
                        PickingProposalPreselection_LT.Reset();
                        PickingProposalPreselection_LT.SetRange("Document No.", PickingProposalHeader_PT."No.");
                        PickingProposalPreselection_LT.SetRange("Line Type", PickingProposalPreselection_LT."Line Type"::Customer);
                        PickingProposalPreselection_LT.SetFilter("Outstanding Amount (LCY)", '%1..',
                                                                  PickingProposalHeader_PT."Max. Outst. Amount Filter");
                        if PickingProposalPreselection_LT.Find('-') then
                            repeat
                                PickingProposalPresOrder_LT.Reset();
                                PickingProposalPresOrder_LT.SetRange("Document No.", PickingProposalHeader_PT."No.");
                                PickingProposalPresOrder_LT.SetRange("Line Type", PickingProposalPresOrder_LT."Line Type"::"Sales Order");
                                PickingProposalPresOrder_LT.SetRange("Sell-to Customer No.", PickingProposalPreselection_LT."Sell-to Customer No.");
                                PickingProposalPresOrder_LT.SetRange("Ship-to Code", PickingProposalPreselection_LT."Ship-to Code");
                                PickingProposalPresOrder_LT.DeleteAll(true);

                                PickingProposalPreselection_LT.Delete(true);
                            until PickingProposalPreselection_LT.Next() = 0;

                        //Leerzeilen löschen
                        PickingProposalPreselection_LT.Reset();
                        PickingProposalPreselection_LT.SetRange("Document No.", PickingProposalHeader_PT."No.");
                        PickingProposalPreselection_LT.SetRange("Line Type", PickingProposalPreselection_LT."Line Type"::Customer);
                        if PickingProposalPreselection_LT.FindFirst() then begin
                            PickingProposalPreselection_LT.SetRange("Line Type", PickingProposalPreselection_LT."Line Type"::"Empty Line");
                            PickingProposalPreselection_LT.SetFilter("Line No.", '..%1', PickingProposalPreselection_LT."Line No.");
                            PickingProposalPreselection_LT.DeleteAll();
                        end;
                    end;

                PickingProposalHeader_PT."Allocation sequence"::"Order sorted by Priority and Order Date":
                    begin
                        PickingProposalPreselection_LT.Reset();
                        PickingProposalPreselection_LT.SetRange("Document No.", PickingProposalHeader_PT."No.");
                        PickingProposalPreselection_LT.SetRange("Line Type", PickingProposalPreselection_LT."Line Type"::"Sales Order");
                        PickingProposalPreselection_LT.SetFilter("Outstanding Amount (LCY)", '%1..',
                                                                  PickingProposalHeader_PT."Max. Outst. Amount Filter");
                        PickingProposalPreselection_LT.DeleteAll(true);
                    end;
                else
                    OnFilterOrderAmountElseCase_PreSelection(PickingProposalHeader_PT);
            end;
        OnAfterPreSelection(PickingProposalHeader_PT);
    end;

    procedure CreatePreselectionDetail(PickingProposalHeader_PT: Record "BET FN Picking Proposal Header"; var SalesLine_PT: Record "Sales Line"; NextLineNo_P: Integer; var PickingPropQtyBuffer_PTT: Record "BET FN Picking Prop Qty Buf")
    var
        PickingProposalPreselDet_LT: Record "BET FN Pickg Prpsl Presel Dtl";
        Customer_LT: Record Customer;
        SalesHeader_LT: Record "Sales Header";
        BETFNICDSShipmentMgt: Codeunit "BET FN ICDS Shipment Mgt.";
        DecimalBuffer_L: Decimal;
        LineAlreadyExistingErr: Label 'Line already exists';
        NewFunctionMaxQuantity: Boolean;
    begin
        PickingProposalPreselDet_LT.Reset();
        PickingProposalPreselDet_LT.SetCurrentKey("Source No.", "Source Line No.", "Source Type", "Source Subtype");
        PickingProposalPreselDet_LT.SetRange("Source No.", SalesLine_PT."Document No.");
        PickingProposalPreselDet_LT.SetRange("Source Line No.", SalesLine_PT."Line No.");
        PickingProposalPreselDet_LT.SetRange("Source Type", Database::"Sales Line");
        PickingProposalPreselDet_LT.SetRange("Source Subtype", SalesLine_PT."Document Type");
        PickingProposalPreselDet_LT.SetRange("Document No.", PickingProposalHeader_PT."No.");
        if not PickingProposalPreselDet_LT.FindFirst() then begin
            PickingProposalPreselDet_LT.Init();
            PickingProposalPreselDet_LT."Document No." := PickingProposalHeader_PT."No.";
            PickingProposalPreselDet_LT."Line No." := NextLineNo_P;
            PickingProposalPreselDet_LT."Source Type" := Database::"Sales Line";
            PickingProposalPreselDet_LT."Source Subtype" := SalesLine_PT."Document Type";
            PickingProposalPreselDet_LT."Source No." := SalesLine_PT."Document No.";
            PickingProposalPreselDet_LT."Source Line No." := SalesLine_PT."Line No.";
            PickingProposalPreselDet_LT."Source Document" := PickingProposalPreselDet_LT."Source Document"::"Sales Order";
            PickingProposalPreselDet_LT."Ship-to Code" := SalesLine_PT."BET FN Ship To Code";
            PickingProposalPreselDet_LT.Insert(true);
        end else
            Error(LineAlreadyExistingErr);

        PickingProposalPreselDet_LT."Item No." := SalesLine_PT."No.";
        PickingProposalPreselDet_LT."Variant Code" := SalesLine_PT."Variant Code";
        PickingProposalPreselDet_LT.Description := SalesLine_PT.Description;
        PickingProposalPreselDet_LT."GTIN Code" := SalesLine_PT."BET FN GTIN Code";
        PickingProposalPreselDet_LT."Location Code" := SalesLine_PT."Location Code";
        PickingProposalPreselDet_LT.Colour := SalesLine_PT."BET FN Colour";
        PickingProposalPreselDet_LT."Size Run" := SalesLine_PT."BET FN Size Run";
        PickingProposalPreselDet_LT.Size := SalesLine_PT."BET FN Size";
        PickingProposalPreselDet_LT."Sell-to Customer No." := SalesLine_PT."Sell-to Customer No.";
        PickingProposalPreselDet_LT."Shipment Date" := SalesLine_PT."Shipment Date";

        PickingProposalPreselDet_LT."Outstanding Quantity" := SalesLine_PT."Outstanding Qty. (Base)" -
                                                              SalesLine_PT."Whse. Outstanding Qty. (Base)";

        if SalesLine_PT."Prepmt. Line Amount" <> 0 then
            if SalesLine_PT."Currency Code" <> '' then
                SalesHeader_LT.Get(SalesLine_PT."Document Type", SalesLine_PT."Document No.");
        Customer_LT.Get(SalesLine_PT."Sell-to Customer No.");
        PickingProposalPreselDet_LT."Customer Group" := Customer_LT."BET FN Customer Group";
        PickingProposalPreselDet_LT."Sell-to Name" := CopyStr(Customer_LT.Name, 1, MaxStrLen(PickingProposalPreselDet_LT."Sell-to Name"));
        //DecimalBuffer_L := Round((SalesLine_PT."Amount (LCY)" + PrepaymentAmountLCY_L) / SalesLine_PT.Quantity);
        DecimalBuffer_L := Round(SalesLine_PT."BET FN Amount LCY" / SalesLine_PT.Quantity);
        BETFNICDSShipmentMgt.SetFinalCustomerForICDSSalesOrder(PickingProposalPreselDet_LT, SalesLine_PT, DecimalBuffer_L);

        PickingProposalPreselDet_LT."Outstanding Amount (LCY)" := DecimalBuffer_L * PickingProposalPreselDet_LT."Outstanding Quantity";

        //theoret. Lieferwert bestimmen
        if not PickingPropQtyBuffer_PTT.Get(SalesLine_PT."Location Code",
                                            SalesLine_PT."No.",
                                            SalesLine_PT."Variant Code")
        then begin
            PickingPropQtyBuffer_PTT.Init();
            PickingPropQtyBuffer_PTT."Location Code" := SalesLine_PT."Location Code";
            PickingPropQtyBuffer_PTT."Item No." := SalesLine_PT."No.";
            PickingPropQtyBuffer_PTT."Variant Code" := SalesLine_PT."Variant Code";
            SetNewFunctionMaxQuantity(NewFunctionMaxQuantity);
            if not NewFunctionMaxQuantity then
                PickingPropQtyBuffer_PTT.Quantity :=
                                          GetMaxQuantityToAllocate(SalesLine_PT."Location Code", SalesLine_PT."No.", SalesLine_PT."Variant Code")
            else
                PickingPropQtyBuffer_PTT.Quantity :=
                                          GetMaxQuantityToAllocate(SalesLine_PT);
            PickingPropQtyBuffer_PTT.Insert();
        end;

        if PickingProposalPreselDet_LT."Outstanding Quantity" > PickingPropQtyBuffer_PTT.Quantity then
            PickingProposalPreselDet_LT."Shipment Quantity" := PickingPropQtyBuffer_PTT.Quantity
        else
            PickingProposalPreselDet_LT."Shipment Quantity" := PickingProposalPreselDet_LT."Outstanding Quantity";

        PickingProposalPreselDet_LT."Shipment Amount (LCY)" := PickingProposalPreselDet_LT."Shipment Quantity" * DecimalBuffer_L;

        OnBeforeModifyPickingProposalPreselDet(PickingProposalPreselDet_LT, SalesLine_PT);
        PickingProposalPreselDet_LT.Modify();
    end;

    procedure CreatePreselectionCustOrder(PickingProposalHeader_PT: Record "BET FN Picking Proposal Header")
    var
        PickingProposalPreselDet_LT: Record "BET FN Pickg Prpsl Presel Dtl";
        PickingProposalPres2_LT: Record "BET FN Picking Proposal Presel";
        PickingProposalPreselection_LT: Record "BET FN Picking Proposal Presel";
        TempPickingProposalPres_LTT: Record "BET FN Picking Proposal Presel" temporary;
        SalesHeader_LT: Record "Sales Header";
        ShippingAgent_LT: Record "Shipping Agent";
        Dialog_L: Dialog;
        Count_L: Integer;
        Index_L: Integer;
        NextLineNo_L: Integer;
        ConsolidationByCustomerLbl: Label 'Consolidation by Customer @1@@@@@@@@@@@@@@@@';
        ConsolidationByOrderLbl: Label 'Consolidation by Sales Order @1@@@@@@@@@@@@@@@@';
        HorizontalRuleTxt: Label '------------------------', MaxLength = 200;
        SalesOrderLbl: Label 'Sales Order  ';
        SortDeliveryValueLbl: Label 'Sorting delivery value @1@@@@@@@@@@@@@@@@';
    begin
        //Aggregation für Zeilenart Auftrag/Lief.An Code
        PickingProposalPreselDet_LT.Reset();
        PickingProposalPreselDet_LT.SetRange("Document No.", PickingProposalHeader_PT."No.");
        if PickingProposalPreselDet_LT.Find('-') then begin
            Dialog_L.Open(ConsolidationByOrderLbl);
            Count_L := PickingProposalPreselDet_LT.Count();
            Index_L := 0;
            repeat
                Index_L := Index_L + 1;
                if (Index_L / 10) = Round(Index_L / 10, 1) then
                    Dialog_L.Update(1, Round(Index_L / Count_L * 10000, 1));

                PickingProposalPreselection_LT.Reset();
                PickingProposalPreselection_LT.SetRange("Document No.", PickingProposalHeader_PT."No.");
                PickingProposalPreselection_LT.SetRange("Line Type", PickingProposalPreselection_LT."Line Type"::"Sales Order");
                PickingProposalPreselection_LT.SetRange("No.", PickingProposalPreselDet_LT."Source No.");
                PickingProposalPreselection_LT.SetRange("Ship-to Code", PickingProposalPreselDet_LT."Ship-to Code");
                if PickingProposalHeader_PT."Split by Shipment Date" then
                    PickingProposalPreselection_LT.SetRange("Shipment Date", PickingProposalPreselDet_LT."Shipment Date");
                if not PickingProposalPreselection_LT.FindFirst() then begin
                    NextLineNo_L := NextLineNo_L + 10000;
                    SalesHeader_LT.Get(SalesHeader_LT."Document Type"::Order, PickingProposalPreselDet_LT."Source No.");
                    PickingProposalPreselection_LT.Init();
                    PickingProposalPreselection_LT."Document No." := PickingProposalHeader_PT."No.";
                    PickingProposalPreselection_LT."Line No." := NextLineNo_L;
                    PickingProposalPreselection_LT."Line Type" := PickingProposalPreselection_LT."Line Type"::"Sales Order";
                    PickingProposalPreselection_LT."No." := PickingProposalPreselDet_LT."Source No.";
                    PickingProposalPreselection_LT."Ship-to Code" := PickingProposalPreselDet_LT."Ship-to Code";
                    PickingProposalPreselection_LT.Description := '  ' + SalesOrderLbl + PickingProposalPreselDet_LT."Source No.";
                    PickingProposalPreselection_LT.Priority := SalesHeader_LT."BET FN Priority";
                    PickingProposalPreselection_LT."Order Date" := SalesHeader_LT."Order Date";
                    if PickingProposalHeader_PT."Split by Shipment Date" then
                        PickingProposalPreselection_LT."Shipment Date" := PickingProposalPreselDet_LT."Shipment Date"
                    else
                        PickingProposalPreselection_LT."Shipment Date" := SalesHeader_LT."Shipment Date";
                    PickingProposalPreselection_LT."Sell-to Customer No." := PickingProposalPreselDet_LT."Sell-to Customer No.";
                    PickingProposalPreselection_LT."Customer Group" := PickingProposalPreselDet_LT."Customer Group";
                    case SalesHeader_LT."Shipping Advice" of
                        SalesHeader_LT."Shipping Advice"::Partial:
                            PickingProposalPreselection_LT."Shipping Advice" := PickingProposalPreselection_LT."Shipping Advice"::Partial;
                        SalesHeader_LT."Shipping Advice"::Complete:
                            PickingProposalPreselection_LT."Shipping Advice" := PickingProposalPreselection_LT."Shipping Advice"::Complete;
                    end;
                    PickingProposalPreselection_LT."Shipping Agent" := SalesHeader_LT."Shipping Agent Code";
                    if ShippingAgent_LT.Get(PickingProposalPreselection_LT."Shipping Agent") then
                        PickingProposalPreselection_LT."Shipping Agent Name" := ShippingAgent_LT.Name;
                    PickingProposalPreselection_LT.Validate("Is Block Order", SalesHeader_LT."BET FN Block Order");
                    PickingProposalPreselection_LT.Validate("Blocking Code", SalesHeader_LT."BET FN Customer Block Rsn Code");
                    OnBeforeInsertPickingProposalPreselection(PickingProposalPreselection_LT, SalesHeader_LT);
                    PickingProposalPreselection_LT.Insert(true);
                end;

                PickingProposalPreselection_LT."Outstanding Amount (LCY)" := PickingProposalPreselection_LT."Outstanding Amount (LCY)" +
                                                                             PickingProposalPreselDet_LT."Outstanding Amount (LCY)";

                PickingProposalPreselection_LT."Outstanding Quantity" := PickingProposalPreselection_LT."Outstanding Quantity" +
                                                                         PickingProposalPreselDet_LT."Outstanding Quantity";

                PickingProposalPreselection_LT."Max. Shipment Amount (LCY)" := PickingProposalPreselection_LT."Max. Shipment Amount (LCY)" +
                                                                          PickingProposalPreselDet_LT."Shipment Amount (LCY)";

                PickingProposalPreselection_LT."Max. Shipment Quantity" := PickingProposalPreselection_LT."Max. Shipment Quantity" +
                                                                      PickingProposalPreselDet_LT."Shipment Quantity";
                OnBeforeModifyPickingProposalPreselection(PickingProposalPreselection_LT, SalesHeader_LT);
                PickingProposalPreselection_LT.Modify();
            until PickingProposalPreselDet_LT.Next() = 0;
            Dialog_L.Close();
        end;

        //Zeilen mit Lieferwert 0 löschen
        PickingProposalPreselection_LT.Reset();
        PickingProposalPreselection_LT.SetRange("Document No.", PickingProposalHeader_PT."No.");
        PickingProposalPreselection_LT.SetRange("Line Type", PickingProposalPreselection_LT."Line Type"::"Sales Order");
        PickingProposalPreselection_LT.SetRange("Max. Shipment Quantity", 0);
        if PickingProposalPreselection_LT.FindSet(true) then
            repeat
                PickingProposalPreselection_LT.Delete(true);
            until PickingProposalPreselection_LT.Next() = 0;

        //Aggregationen für Zeilenart Debitor/Lief.An Code
        PickingProposalPreselection_LT.Reset();
        PickingProposalPreselection_LT.SetRange("Document No.", PickingProposalHeader_PT."No.");
        PickingProposalPreselection_LT.SetRange("Line Type", PickingProposalPreselection_LT."Line Type"::"Sales Order");
        if PickingProposalPreselection_LT.Find('-') then begin
            Dialog_L.Open(ConsolidationByCustomerLbl);
            Count_L := PickingProposalPreselection_LT.Count();
            Index_L := 0;
            repeat
                Index_L := Index_L + 1;
                if (Index_L / 5) = Round(Index_L / 5, 1) then
                    Dialog_L.Update(1, Round(Index_L / Count_L * 10000, 1));

                PickingProposalPres2_LT.Reset();
                PickingProposalPres2_LT.SetRange("Document No.", PickingProposalHeader_PT."No.");
                PickingProposalPres2_LT.SetRange("Line Type", PickingProposalPres2_LT."Line Type"::Customer);
                PickingProposalPres2_LT.SetRange("No.", PickingProposalPreselection_LT."Sell-to Customer No.");
                PickingProposalPres2_LT.SetRange("Ship-to Code", PickingProposalPreselection_LT."Ship-to Code");
                if not PickingProposalPres2_LT.FindFirst() then begin
                    SalesHeader_LT.Get(SalesHeader_LT."Document Type"::Order, PickingProposalPreselection_LT."No.");
                    NextLineNo_L := NextLineNo_L + 10000;
                    PickingProposalPres2_LT.Init();
                    PickingProposalPres2_LT."Document No." := PickingProposalHeader_PT."No.";
                    PickingProposalPres2_LT."Line No." := NextLineNo_L;
                    PickingProposalPres2_LT."Line Type" := PickingProposalPres2_LT."Line Type"::Customer;
                    PickingProposalPres2_LT."No." := PickingProposalPreselection_LT."Sell-to Customer No.";
                    PickingProposalPres2_LT."Ship-to Code" := PickingProposalPreselection_LT."Ship-to Code";
                    PickingProposalPres2_LT.Description := CopyStr(SalesHeader_LT."Ship-to Name" + '; ' +
                                                           SalesHeader_LT."Ship-to Address" + '; ' +
                                                           SalesHeader_LT."Ship-to Post Code" + '; ' +
                                                           SalesHeader_LT."Ship-to City" + ';' +
                                                           SalesHeader_LT."Ship-to Country/Region Code", 1, 200);
                    PickingProposalPres2_LT."Sell-to Customer No." := PickingProposalPreselection_LT."Sell-to Customer No.";
                    PickingProposalPres2_LT.Insert(true);
                end;

                PickingProposalPres2_LT."Outstanding Amount (LCY)" := PickingProposalPres2_LT."Outstanding Amount (LCY)" +
                                                                      PickingProposalPreselection_LT."Outstanding Amount (LCY)";
                PickingProposalPres2_LT."Outstanding Quantity" := PickingProposalPres2_LT."Outstanding Quantity" +
                                                                  PickingProposalPreselection_LT."Outstanding Quantity";

                PickingProposalPres2_LT."Max. Shipment Amount (LCY)" := PickingProposalPres2_LT."Max. Shipment Amount (LCY)" +
                                                                   PickingProposalPreselection_LT."Max. Shipment Amount (LCY)";

                PickingProposalPres2_LT."Max. Shipment Quantity" := PickingProposalPres2_LT."Max. Shipment Quantity" +
                                                               PickingProposalPreselection_LT."Max. Shipment Quantity";

                PickingProposalPres2_LT.Modify();
            until PickingProposalPreselection_LT.Next() = 0;
            Dialog_L.Close();
        end;

        //Sortierung Debitor mit höchsten Auftragswert/Lieferwert zuerst u. untergeordnet zugehörige Aufträge
        NextLineNo_L := 0;
        PickingProposalPreselection_LT.Reset();

        if PickingProposalHeader_PT."Allocation sequence" =
            PickingProposalHeader_PT."Allocation sequence"::"Customer and Order sorted by Max Shipment Amount"
        then
            PickingProposalPreselection_LT.SetCurrentKey("Document No.", "Outstanding Amount (LCY)");
        // if PickingProposalHeader_PT."Allocation sequence" =
        // PickingProposalHeader_PT."Allocation sequence"::"2"
        // then
        //  PickingProposalPreselection_LT.SetCurrentKey("Document No.","Max. Shipment Amount (LCY)");

        PickingProposalPreselection_LT.Ascending(false);
        PickingProposalPreselection_LT.SetRange("Document No.", PickingProposalHeader_PT."No.");
        PickingProposalPreselection_LT.SetRange("Line Type", PickingProposalPreselection_LT."Line Type"::Customer);
        if PickingProposalPreselection_LT.Find('-') then begin
            Dialog_L.Open(SortDeliveryValueLbl);
            Count_L := PickingProposalPreselection_LT.Count();
            Index_L := 0;

            repeat
                Index_L := Index_L + 1;
                if (Index_L / 10) = Round(Index_L / 10, 1) then
                    Dialog_L.Update(1, Round(Index_L / Count_L * 10000, 1));

                NextLineNo_L := NextLineNo_L + 10000;
                TempPickingProposalPres_LTT.Init();
                TempPickingProposalPres_LTT.TransferFields(PickingProposalPreselection_LT);
                TempPickingProposalPres_LTT."Line No." := NextLineNo_L;
                TempPickingProposalPres_LTT.Insert();

                //Aufträge für Kunden/Lief.An Code
                PickingProposalPres2_LT.Reset();
                PickingProposalPres2_LT.SetCurrentKey("Document No.", "Outstanding Amount (LCY)");
                PickingProposalPres2_LT.Ascending(false);
                PickingProposalPres2_LT.SetRange("Document No.", PickingProposalHeader_PT."No.");
                PickingProposalPres2_LT.SetRange("Line Type", PickingProposalPres2_LT."Line Type"::"Sales Order");
                PickingProposalPres2_LT.SetRange("Sell-to Customer No.", PickingProposalPreselection_LT."Sell-to Customer No.");
                PickingProposalPres2_LT.SetRange("Ship-to Code", PickingProposalPreselection_LT."Ship-to Code");
                PickingProposalPres2_LT.Find('-');
                repeat
                    NextLineNo_L := NextLineNo_L + 10000;
                    TempPickingProposalPres_LTT.Init();
                    TempPickingProposalPres_LTT.TransferFields(PickingProposalPres2_LT);
                    TempPickingProposalPres_LTT."Line No." := NextLineNo_L;
                    TempPickingProposalPres_LTT.Insert();
                until PickingProposalPres2_LT.Next() = 0;

                NextLineNo_L := NextLineNo_L + 10000;
                TempPickingProposalPres_LTT.Init();
                TempPickingProposalPres_LTT."Document No." := PickingProposalHeader_PT."No.";
                TempPickingProposalPres_LTT."Line No." := NextLineNo_L;
                TempPickingProposalPres_LTT."Line Type" := TempPickingProposalPres_LTT."Line Type"::"Empty Line";
                TempPickingProposalPres_LTT.Description := HorizontalRuleTxt;
                TempPickingProposalPres_LTT.Insert();
            until PickingProposalPreselection_LT.Next() = 0;
            Dialog_L.Close();
        end;

        //Vorauswahl löschen u. temp. Tab. zurückschreiben
        PickingProposalPreselection_LT.Reset();
        PickingProposalPreselection_LT.SetRange("Document No.", PickingProposalHeader_PT."No.");
        PickingProposalPreselection_LT.DeleteAll();

        TempPickingProposalPres_LTT.Reset();
        if TempPickingProposalPres_LTT.Find('-') then
            repeat
                PickingProposalPreselection_LT.Init();
                PickingProposalPreselection_LT.TransferFields(TempPickingProposalPres_LTT);
                PickingProposalPreselection_LT.Insert();
            until TempPickingProposalPres_LTT.Next() = 0;
    end;

    procedure CreatePreselectionOrder(PickingProposalHeader_PT: Record "BET FN Picking Proposal Header")
    var
        PickingProposalPreselDet_LT: Record "BET FN Pickg Prpsl Presel Dtl";
        PickingProposalPreselection_LT: Record "BET FN Picking Proposal Presel";
        TempPickingProposalPres_LTT: Record "BET FN Picking Proposal Presel" temporary;
        //Customer_LT: Record Customer;
        SalesHeader_LT: Record "Sales Header";
        ShippingAgent_LT: Record "Shipping Agent";
        PickingProposalOrderAggr_LQ: Query "BET FN Picking Prpsl Ord Agg";
        Dialog_L: Dialog;
        Index_L: Integer;
        NextLineNo_L: Integer;
        PackingByOrderLbl: Label 'Consolidation by Sales Order @1@@@@@@@@@@@@@@@@';
        SalesOrderLbl: Label 'Sales Order  ';
    begin
        //Aggregation für Zeilenart Auftrag
        Dialog_L.Open(PackingByOrderLbl);
        PickingProposalOrderAggr_LQ.SetRange(Document_No_Filter, PickingProposalHeader_PT."No.");
        PickingProposalOrderAggr_LQ.Open();
        while PickingProposalOrderAggr_LQ.Read() do begin
            Index_L := Index_L + 1;
            if Index_L mod 20 = 0 then
                Dialog_L.Update(1, Index_L);

            PickingProposalPreselDet_LT.Reset();
            PickingProposalPreselDet_LT.SetRange("Document No.", PickingProposalHeader_PT."No.");
            PickingProposalPreselDet_LT.SetRange("Source No.", PickingProposalOrderAggr_LQ.Source_No);
            PickingProposalPreselDet_LT.SetRange("Source Document", PickingProposalPreselDet_LT."Source Document"::"Sales Order");
            PickingProposalPreselDet_LT.SetRange("Ship-to Code", PickingProposalOrderAggr_LQ.Ship_to_Code);
            if PickingProposalHeader_PT."Split by Shipment Date" then
                PickingProposalPreselDet_LT.SetRange("Shipment Date", PickingProposalOrderAggr_LQ.Shipment_Date);
            PickingProposalPreselDet_LT.FindFirst();

            PickingProposalPreselection_LT.Reset();
            PickingProposalPreselection_LT.SetRange("Document No.", PickingProposalHeader_PT."No.");
            PickingProposalPreselection_LT.SetRange("Line Type", PickingProposalPreselection_LT."Line Type"::"Sales Order");
            PickingProposalPreselection_LT.SetRange("No.", PickingProposalPreselDet_LT."Source No.");
            PickingProposalPreselection_LT.SetRange("Ship-to Code", PickingProposalPreselDet_LT."Ship-to Code");
            if PickingProposalHeader_PT."Split by Shipment Date" then
                PickingProposalPreselection_LT.SetRange("Shipment Date", PickingProposalOrderAggr_LQ.Shipment_Date);

            if PickingProposalPreselection_LT.FindFirst() then begin
                PickingProposalPreselection_LT."Outstanding Amount (LCY)" += PickingProposalOrderAggr_LQ.Sum_Outstanding_Amount_LCY;
                PickingProposalPreselection_LT."Outstanding Quantity" += PickingProposalOrderAggr_LQ.Sum_Outstanding_Quantity;
                PickingProposalPreselection_LT.Modify();
            end else begin
                NextLineNo_L := NextLineNo_L + 10000;
                SalesHeader_LT.Get(SalesHeader_LT."Document Type"::Order, PickingProposalPreselDet_LT."Source No.");
                PickingProposalPreselection_LT.Init();
                PickingProposalPreselection_LT."Document No." := PickingProposalHeader_PT."No.";
                PickingProposalPreselection_LT."Line No." := NextLineNo_L;
                PickingProposalPreselection_LT."Line Type" := PickingProposalPreselection_LT."Line Type"::"Sales Order";
                PickingProposalPreselection_LT."No." := PickingProposalPreselDet_LT."Source No.";
                PickingProposalPreselection_LT."Ship-to Code" := PickingProposalPreselDet_LT."Ship-to Code";
                PickingProposalPreselection_LT.Description := '  ' + SalesOrderLbl + PickingProposalPreselDet_LT."Source No.";
                PickingProposalPreselection_LT.Priority := SalesHeader_LT."BET FN Priority";
                PickingProposalPreselection_LT."Order Date" := SalesHeader_LT."Order Date";
                if PickingProposalHeader_PT."Split by Shipment Date" then
                    PickingProposalPreselection_LT."Shipment Date" := PickingProposalOrderAggr_LQ.Shipment_Date
                else
                    PickingProposalPreselection_LT."Shipment Date" := SalesHeader_LT."Shipment Date";
                PickingProposalPreselection_LT."Sell-to Customer No." := PickingProposalPreselDet_LT."Sell-to Customer No.";
                PickingProposalPreselection_LT."Customer Group" := PickingProposalPreselDet_LT."Customer Group";
                PickingProposalPreselection_LT."Sell-to Name" := PickingProposalPreselDet_LT."Sell-to Name";

                PickingProposalPreselection_LT."Shipping Agent" := SalesHeader_LT."Shipping Agent Code";
                if ShippingAgent_LT.Get(PickingProposalPreselection_LT."Shipping Agent") then
                    PickingProposalPreselection_LT."Shipping Agent Name" := ShippingAgent_LT.Name;

                PickingProposalPreselection_LT."Outstanding Amount (LCY)" := PickingProposalOrderAggr_LQ.Sum_Outstanding_Amount_LCY;
                PickingProposalPreselection_LT."Outstanding Quantity" := PickingProposalOrderAggr_LQ.Sum_Outstanding_Quantity;
                PickingProposalPreselection_LT.Validate("Is Block Order", SalesHeader_LT."BET FN Block Order");
                PickingProposalPreselection_LT.Validate("Blocking Code", SalesHeader_LT."BET FN Customer Block Rsn Code");

                OnCreatePreselectionOrderOnBeforePickingPropPreselectionInsert(PickingProposalPreselection_LT, SalesHeader_LT);
                PickingProposalPreselection_LT.Insert(true);
            end;
        end;

        //Sortiert in Temp. Tab. schreiben u. dann zurück schreiben
        NextLineNo_L := 0;
        PickingProposalPreselection_LT.Reset();
        PickingProposalPreselection_LT.SetCurrentKey("Document No.", Priority, "Order Date");
        PickingProposalPreselection_LT.SetRange("Document No.", PickingProposalHeader_PT."No.");
        PickingProposalPreselection_LT.SetRange("Line Type", PickingProposalPreselection_LT."Line Type"::"Sales Order");
        OnBeforeFindPickPropPreselection_CreatePreselectionOrder(PickingProposalHeader_PT, PickingProposalPreselection_LT);
        if PickingProposalPreselection_LT.Find('-') then
            repeat
                NextLineNo_L := NextLineNo_L + 10000;
                TempPickingProposalPres_LTT.Init();
                TempPickingProposalPres_LTT.TransferFields(PickingProposalPreselection_LT);
                TempPickingProposalPres_LTT."Line No." := NextLineNo_L;
                TempPickingProposalPres_LTT.Insert();
            until PickingProposalPreselection_LT.Next() = 0;

        //Vorauswahl löschen u. temp. Tab. zurückschreiben
        PickingProposalPreselection_LT.Reset();
        PickingProposalPreselection_LT.SetRange("Document No.", PickingProposalHeader_PT."No.");
        PickingProposalPreselection_LT.DeleteAll();

        TempPickingProposalPres_LTT.Reset();
        if TempPickingProposalPres_LTT.Find('-') then
            repeat
                PickingProposalPreselection_LT.Init();
                PickingProposalPreselection_LT.TransferFields(TempPickingProposalPres_LTT);
                PickingProposalPreselection_LT.Insert();
            until TempPickingProposalPres_LTT.Next() = 0;
    end;

    procedure StartAllocationWithPreselect(var PickingProposalHeader_PT: Record "BET FN Picking Proposal Header"; var PickingProposalPreselection_PT: Record "BET FN Picking Proposal Presel")
    var
        PickingProposalPreselDet_LT: Record "BET FN Pickg Prpsl Presel Dtl";
        PickingProposalLine_LT: Record "BET FN Picking Proposal Line";
        PickingProposalPreselection_LT: Record "BET FN Picking Proposal Presel";
        SalesLine_LT: Record "Sales Line";
        ConfirmManagement: Codeunit "Confirm Management";
        Dialog_L: Dialog;
        Count_L: Integer;
        Index_L: Integer;
        NextLineNo_L: Integer;
        AllocationLbl: Label 'Allocation @1@@@@@@@@@@@@@@@@@';
        StartAllocationForLinesQst: Label 'Would you like to start the allocation for %1 lines?', Comment = '%1';
        StatusMustBePresetErr: Label 'Status must be "Preselection created" or "Allocated".';
    begin
        if not (PickingProposalHeader_PT.Status in [PickingProposalHeader_PT.Status::"Preselection created",
                                                    PickingProposalHeader_PT.Status::Allocated])
        then
            Error(StatusMustBePresetErr);

        if not SkipAskConfirm_G then
            if not ConfirmManagement.GetResponse(StrSubstNo(StartAllocationForLinesQst, PickingProposalPreselection_PT.Count()), false) then
                exit;

        PickingProposalLine_LT.Reset();
        PickingProposalLine_LT.SetRange("Document No.", PickingProposalHeader_PT."No.");
        if PickingProposalLine_LT.FindLast() then
            NextLineNo_L := PickingProposalLine_LT."Line No." + 1;

        PickingProposalPreselection_PT.SetFilter("Line Type", '<>%1', PickingProposalPreselection_PT."Line Type"::"Empty Line");
        PickingProposalPreselection_PT.Find('-');
        Dialog_L.Open(AllocationLbl);
        Index_L := 0;
        Count_L := PickingProposalPreselection_PT.Count();
        repeat
            Index_L := Index_L + 1;
            Dialog_L.Update(1, Round(Index_L / Count_L * 10000, 1));

            PickingProposalPreselection_LT.Reset();
            PickingProposalPreselection_LT.SetCurrentKey("Document No.", "Outstanding Amount (LCY)");
            PickingProposalPreselection_LT.Ascending(false);
            PickingProposalPreselection_LT.SetRange("Document No.", PickingProposalHeader_PT."No.");
            PickingProposalPreselection_LT.SetRange("Line Type", PickingProposalPreselection_LT."Line Type"::"Sales Order");
            PickingProposalPreselection_LT.SetRange(Allocated, false);
            PickingProposalPreselection_LT.SetRange("Block Allocation", false);
            case PickingProposalPreselection_PT."Line Type" of
                PickingProposalPreselection_PT."Line Type"::Customer:
                    begin
                        PickingProposalPreselection_LT.SetRange("Sell-to Customer No.", PickingProposalPreselection_PT."Sell-to Customer No.");
                        PickingProposalPreselection_LT.SetRange("Ship-to Code", PickingProposalPreselection_PT."Ship-to Code");
                    end;

                PickingProposalPreselection_PT."Line Type"::"Sales Order":
                    PickingProposalPreselection_LT.SetRange("No.", PickingProposalPreselection_PT."No.");
            end;
            if (PickingProposalPreselection_PT."Line Type" = PickingProposalPreselection_PT."Line Type"::"Sales Order") and
               PickingProposalHeader_PT."Split by Shipment Date"
            then
                PickingProposalPreselection_LT.SetRange("Shipment Date", PickingProposalPreselection_PT."Shipment Date");
            OnBeforeFindPickPropPreselection_StartAllocationWithPreselect(PickingProposalHeader_PT, PickingProposalPreselection_LT);
            if PickingProposalPreselection_LT.Find('-') then
                repeat

                    PickingProposalPreselDet_LT.Reset();
                    PickingProposalPreselDet_LT.SetRange("Document No.", PickingProposalPreselection_LT."Document No.");
                    PickingProposalPreselDet_LT.SetRange("Source Document", PickingProposalPreselDet_LT."Source Document"::"Sales Order");
                    PickingProposalPreselDet_LT.SetRange("Source No.", PickingProposalPreselection_LT."No.");
                    PickingProposalPreselDet_LT.SetRange("Ship-to Code", PickingProposalPreselection_LT."Ship-to Code");
                    if PickingProposalHeader_PT."Split by Shipment Date" then
                        PickingProposalPreselDet_LT.SetRange("Shipment Date", PickingProposalPreselection_LT."Shipment Date");
                    PickingProposalPreselDet_LT.Find('-');
                    repeat
                        SalesLine_LT.Reset();
                        SalesLine_LT.SetRange("Document Type", PickingProposalPreselDet_LT."Source Document");
                        SalesLine_LT.SetRange("Document No.", PickingProposalPreselDet_LT."Source No.");
                        SalesLine_LT.SetRange("Line No.", PickingProposalPreselDet_LT."Source Line No.");
                        AllocateSalesOrderLines(SalesLine_LT, PickingProposalHeader_PT, NextLineNo_L, PickingProposalPreselection_LT."Blocking Code");
                    until PickingProposalPreselDet_LT.Next() = 0;

                    //Menge/Wert zugeteilt auf Zeile Vorauswahl schreiben
                    CalculateAllocationSumFields(PickingProposalPreselection_LT);
                    CalculateDeliveryAccuracy(PickingProposalPreselection_LT, PickingProposalHeader_PT);
                    PickingProposalPreselection_LT.Allocated := true;
                    PickingProposalPreselection_LT.Modify();
                    OnAfterModifyPickPropPreselection_StartAllocationWithPreselect(PickingProposalHeader_PT, PickingProposalPreselection_LT);
                until PickingProposalPreselection_LT.Next() = 0;
        until PickingProposalPreselection_PT.Next() = 0;

        PickingProposalPreselection_LT.Reset();
        PickingProposalPreselection_LT.SetRange("Document No.", PickingProposalHeader_PT."No.");
        PickingProposalPreselection_LT.SetRange("Line Type", PickingProposalPreselection_LT."Line Type"::"Sales Order");
        PickingProposalPreselection_LT.SetRange(Allocated, true);
        if not PickingProposalPreselection_LT.IsEmpty() then
            if PickingProposalHeader_PT.Status <> PickingProposalHeader_PT.Status::Allocated then begin
                PickingProposalHeader_PT.Status := PickingProposalHeader_PT.Status::Allocated;
                PickingProposalHeader_PT.Modify();
            end;

        PreselectionSetAllocated(PickingProposalHeader_PT);
        Dialog_L.Close();
    end;

    procedure StartAllocationWithPreselectAll(var PickingProposalHeader_PT: Record "BET FN Picking Proposal Header"): Boolean
    var
        PickingProposalPreselection_LT: Record "BET FN Picking Proposal Presel";
        IsHandled: Boolean;
        NoAllocationLinesMsg: Label 'No lines are eligible for allocation.';
    begin
        PickingProposalPreselection_LT.SetRange("Document No.", PickingProposalHeader_PT."No.");
        PickingProposalPreselection_LT.SetRange("Line Type", PickingProposalPreselection_LT."Line Type"::"Sales Order");
        PickingProposalPreselection_LT.SetRange(Allocated, false);
        PickingProposalPreselection_LT.SetRange("Block Allocation", false);

        OnBeforeCallAllocationProposalAll(PickingProposalHeader_PT, PickingProposalPreselection_LT, IsHandled);
        if IsHandled then
            exit;

        if PickingProposalPreselection_LT.IsEmpty() then begin
            Message(NoAllocationLinesMsg);
            exit;
        end;

        StartAllocationWithPreselect(PickingProposalHeader_PT, PickingProposalPreselection_LT);
        OnAfterCallAllocationProposalAll(PickingProposalHeader_PT, PickingProposalPreselection_LT);
        exit(true);
    end;

    procedure DeleteAllocationFromPreselect(var PickingProposalHeader_PT: Record "BET FN Picking Proposal Header"; var PickingProposalPreselection_PT: Record "BET FN Picking Proposal Presel")
    var
        PickingProposalLine_LT: Record "BET FN Picking Proposal Line";
        PickingProposalPreselection_LT: Record "BET FN Picking Proposal Presel";
        ConfirmManagement: Codeunit "Confirm Management";
        Dialog_L: Dialog;
        Count_L: Integer;
        Index_L: Integer;
        DeleteAllocationQst: Label 'Would you like to delete the allocation for %1 lines?', Comment = '%1';
        ResetAllocationLbl: Label 'Reset allocation @1@@@@@@@@@@@@@@@@@@@@';
        StatusMustBePresetErr: Label 'Status must be "Preselection created" or "Allocated".';
    begin
        if not (PickingProposalHeader_PT.Status in [PickingProposalHeader_PT.Status::"Preselection created",
                                                    PickingProposalHeader_PT.Status::Allocated])
        then
            Error(StatusMustBePresetErr);

        if not SkipAskConfirm_G then
            if not ConfirmManagement.GetResponse(StrSubstNo(DeleteAllocationQst, PickingProposalPreselection_PT.Count()), false) then
                exit;

        PickingProposalPreselection_PT.SetFilter("Line Type", '<>%1', PickingProposalPreselection_PT."Line Type"::"Empty Line");
        PickingProposalPreselection_PT.Find('-');
        Dialog_L.Open(ResetAllocationLbl);
        Index_L := 0;
        Count_L := PickingProposalPreselection_PT.Count();
        repeat
            Index_L := Index_L + 1;
            Dialog_L.Update(1, Round(Index_L / Count_L * 10000, 1));

            PickingProposalPreselection_LT.Reset();
            PickingProposalPreselection_LT.SetCurrentKey("Document No.", "Outstanding Amount (LCY)");
            PickingProposalPreselection_LT.SetRange("Document No.", PickingProposalHeader_PT."No.");
            PickingProposalPreselection_LT.SetRange("Line Type", PickingProposalPreselection_LT."Line Type"::"Sales Order");
            PickingProposalPreselection_LT.SetRange(Allocated, true);
            PickingProposalPreselection_LT.SetRange("Whs. Shipment created", false);
            case PickingProposalPreselection_PT."Line Type" of
                PickingProposalPreselection_PT."Line Type"::Customer:
                    begin
                        PickingProposalPreselection_LT.SetRange("Sell-to Customer No.", PickingProposalPreselection_PT."Sell-to Customer No.");
                        PickingProposalPreselection_LT.SetRange("Ship-to Code", PickingProposalPreselection_PT."Ship-to Code");
                    end;
                PickingProposalPreselection_PT."Line Type"::"Sales Order":
                    PickingProposalPreselection_LT.SetRange("No.", PickingProposalPreselection_PT."No.");
            end;
            if (PickingProposalPreselection_PT."Line Type" = PickingProposalPreselection_PT."Line Type"::"Sales Order") and
               PickingProposalHeader_PT."Split by Shipment Date"
            then
                PickingProposalPreselection_LT.SetRange("Shipment Date", PickingProposalPreselection_PT."Shipment Date");
            if PickingProposalPreselection_LT.FindSet(true) then
                repeat

                    PickingProposalLine_LT.Reset();
                    PickingProposalLine_LT.SetRange("Document No.", PickingProposalPreselection_PT."Document No.");
                    PickingProposalLine_LT.SetRange("Source Document", PickingProposalLine_LT."Source Document"::"Sales Order");
                    PickingProposalLine_LT.SetRange("Source No.", PickingProposalPreselection_LT."No.");
                    if PickingProposalHeader_PT."Split by Shipment Date" then
                        PickingProposalLine_LT.SetRange("Shipment Date", PickingProposalPreselection_LT."Shipment Date");
                    PickingProposalLine_LT.DeleteAll(true);

                    PickingProposalPreselection_LT.Allocated := false;
                    PickingProposalPreselection_LT."Allocable Amount (LCY)" := 0;
                    PickingProposalPreselection_LT."Allocable Quantity" := 0;
                    PickingProposalPreselection_LT."Not Allocable Amount (LCY)" := 0;
                    PickingProposalPreselection_LT."Not Allocable Quantity" := 0;
                    UpdateCompleteAllocated(PickingProposalPreselection_LT);

                    PickingProposalPreselection_LT.Modify();
                until PickingProposalPreselection_LT.Next() = 0;
        until PickingProposalPreselection_PT.Next() = 0;

        PreselectionSetAllocated(PickingProposalHeader_PT);

        PickingProposalPreselection_LT.Reset();
        PickingProposalPreselection_LT.SetRange("Document No.", PickingProposalHeader_PT."No.");
        PickingProposalPreselection_LT.SetRange("Line Type", PickingProposalPreselection_LT."Line Type"::"Sales Order");
        PickingProposalPreselection_LT.SetRange(Allocated, true);
        if PickingProposalPreselection_LT.IsEmpty() and (PickingProposalHeader_PT.Status = PickingProposalHeader_PT.Status::Allocated) then begin
            PickingProposalHeader_PT.Status := PickingProposalHeader_PT.Status::"Preselection created";
            PickingProposalHeader_PT.Modify();
        end;

        Dialog_L.Close();
    end;

    procedure CreateWhseShptWithPreselectionAll(var PickingProposalHeader_PT: Record "BET FN Picking Proposal Header"): Boolean
    var
        PickingProposalPreselection_LT: Record "BET FN Picking Proposal Presel";
        IsHandled: Boolean;
        NoWarehouseShipmentLinesMsg: Label 'No lines are eligible for warehouse shipment creation.';
    begin
        PickingProposalPreselection_LT.SetRange("Document No.", PickingProposalHeader_PT."No.");
        PickingProposalPreselection_LT.SetRange("Whs. Shipment created", false);
        PickingProposalPreselection_LT.SetRange(Allocated, true);
        PickingProposalPreselection_LT.SetRange("Line Type", PickingProposalPreselection_LT."Line Type"::"Sales Order");
        PickingProposalPreselection_LT.SetRange("Block Allocation", false);
        PickingProposalPreselection_LT.SetRange("Is Block Order", false);

        OnBeforeCallCreateWhseShipmentAll(PickingProposalHeader_PT, PickingProposalPreselection_LT, IsHandled);
        if IsHandled then
            exit;

        if PickingProposalPreselection_LT.IsEmpty() then begin
            Message(NoWarehouseShipmentLinesMsg);
            exit;
        end;

        CreateWhseShptWithPreselection(PickingProposalHeader_PT, PickingProposalPreselection_LT);
        OnAfterCallCreateWhseShipmentAll(PickingProposalHeader_PT, PickingProposalPreselection_LT);
        exit(true);
    end;

    procedure PreselectionSetAllocated(PickingProposalHeader_PT: Record "BET FN Picking Proposal Header")
    var
        PickingProposalPresCust_LT: Record "BET FN Picking Proposal Presel";
    begin
        PickingProposalPresCust_LT.Reset();
        PickingProposalPresCust_LT.SetRange("Document No.", PickingProposalHeader_PT."No.");
        PickingProposalPresCust_LT.SetRange("Line Type", PickingProposalPresCust_LT."Line Type"::Customer);
        if PickingProposalPresCust_LT.FindSet(true) then
            repeat
                CalculateSumFieldsLineTypeCustomer(PickingProposalPresCust_LT);
                PickingProposalPresCust_LT.Modify();
            until PickingProposalPresCust_LT.Next() = 0;
    end;

    [Obsolete('#48377 Pending removal - use CreateWhseShptWithPreselection instead. (30.5)', '27.5')]
    procedure StartCreateWhsShpWithPresel(PickingProposalHeader_PT: Record "BET FN Picking Proposal Header"; var PickingProposalPreselection_PT: Record "BET FN Picking Proposal Presel")
    var
        PickingProposalAggregation_LT: Record "BET FN Picking Proposal Agg";
        PickingProposalPreselection_LT: Record "BET FN Picking Proposal Presel";
        TempCustomerCreated_LTT: Record Customer temporary;
        TempWhsShipHeaderCreated_LTT: Record "Warehouse Shipment Header" temporary;
        ConfirmManagement: Codeunit "Confirm Management";
        StartAllocation_L: Boolean;
        AllocablePercent_L: Decimal;
        CreateWhseShipmentsForLinesQst: Label 'Would you like to create the whs. shipments for %1 lines?', Comment = '%1';
        CreateWhseShipmentsWithPartialQst: Label 'Do you want to create the whs. shipment for order %1 even though not all quantities are allocable and the shipping advice calls for complete shipments?', Comment = '%1';
    begin
        PickingProposalPreselection_PT.SetRange("Whs. Shipment created", false);
        PickingProposalPreselection_PT.SetRange(Allocated, true);
        if not SkipAskConfirm_G then
            if not ConfirmManagement.GetResponse(StrSubstNo(CreateWhseShipmentsForLinesQst, PickingProposalPreselection_PT.Count()), false) then
                exit;

        PickingProposalPreselection_PT.SetRange("Whs. Shipment created");
        PickingProposalPreselection_PT.SetRange(Allocated);


        PickingProposalPreselection_PT.SetFilter("Line Type", '<>%1', PickingProposalPreselection_PT."Line Type"::"Empty Line");
        PickingProposalPreselection_PT.Find('-');
        repeat

            PickingProposalPreselection_LT.Reset();
            PickingProposalPreselection_LT.SetCurrentKey("Document No.", "Outstanding Amount (LCY)");
            PickingProposalPreselection_LT.Ascending(false);
            PickingProposalPreselection_LT.SetRange("Document No.", PickingProposalHeader_PT."No.");
            PickingProposalPreselection_LT.SetRange("Line Type", PickingProposalPreselection_LT."Line Type"::"Sales Order");
            PickingProposalPreselection_LT.SetRange(Allocated, true);
            PickingProposalPreselection_LT.SetRange("Block Allocation", false);
            PickingProposalPreselection_LT.SetRange("Whs. Shipment created", false);
            PickingProposalPreselection_LT.SetRange("Is Block Order", false);
            case PickingProposalPreselection_PT."Line Type" of
                PickingProposalPreselection_PT."Line Type"::Customer:
                    begin
                        PickingProposalPreselection_LT.SetRange("Sell-to Customer No.", PickingProposalPreselection_PT."Sell-to Customer No.");
                        PickingProposalPreselection_LT.SetRange("Ship-to Code", PickingProposalPreselection_PT."Ship-to Code");
                    end;
                PickingProposalPreselection_PT."Line Type"::"Sales Order":
                    PickingProposalPreselection_LT.SetRange("No.", PickingProposalPreselection_PT."No.");
            end;
            if (PickingProposalPreselection_PT."Line Type" = PickingProposalPreselection_PT."Line Type"::"Sales Order") and
               PickingProposalHeader_PT."Split by Shipment Date"
            then
                PickingProposalPreselection_LT.SetRange("Shipment Date", PickingProposalPreselection_PT."Shipment Date");
            OnBeforePickingProposalPreselection(PickingProposalPreselection_LT, PickingProposalPreselection_PT, PickingProposalHeader_PT);
            if PickingProposalPreselection_LT.Find('-') then
                repeat

                    StartAllocation_L := false;
                    if (PickingProposalPreselection_LT."Shipping Advice" = PickingProposalPreselection_LT."Shipping Advice"::Complete) and
                       (PickingProposalPreselection_LT."Not Allocable Amount (LCY)" <> 0)
                    then
                        StartAllocation_L := ConfirmManagement.GetResponse(StrSubstNo(CreateWhseShipmentsWithPartialQst, PickingProposalPreselection_LT."No."), false)
                    else
                        StartAllocation_L := true;
                    if PercentValueToCreateWhseShipment_G > 0 then
                        if PickingProposalPreselection_LT."Outstanding Quantity" <> 0 then begin
                            AllocablePercent_L := Round((PickingProposalPreselection_LT."Allocable Quantity" * 100) / PickingProposalPreselection_LT."Outstanding Quantity", 1);
                            if AllocablePercent_L < PercentValueToCreateWhseShipment_G then
                                StartAllocation_L := false;
                        end;

                    if StartAllocation_L then begin
                        Clear(PickingProposalAggregation_LT);
                        PickingProposalAggregation_LT."Source No." := PickingProposalPreselection_LT."No.";
                        if PickingProposalHeader_PT."Split by Shipment Date" then
                            PickingProposalAggregation_LT."Shipment Date" := PickingProposalPreselection_LT."Shipment Date";

                        CreateWhseShipments(PickingProposalHeader_PT,
                                            PickingProposalAggregation_LT,
                                            true,
                                            TempWhsShipHeaderCreated_LTT,
                                            TempCustomerCreated_LTT,
                                            false);

                        PickingProposalPreselection_LT."Whs. Shipment created" := true;
                        PickingProposalPreselection_LT.Modify();
                    end;
                until PickingProposalPreselection_LT.Next() = 0;
        until PickingProposalPreselection_PT.Next() = 0;
        PreselectionSetWhsShipCreated(PickingProposalHeader_PT);
        if CheckIfToFinishPickingProposal(PickingProposalHeader_PT) then
            FinishPickingProposal(PickingProposalHeader_PT, false);

        OnAfterStartCreateWhsShpWithPresel(PickingProposalHeader_PT, TempWhsShipHeaderCreated_LTT, TempCustomerCreated_LTT);
    end;

    procedure CreateWhseShptWithPreselection(var PickingProposalHeader_PT: Record "BET FN Picking Proposal Header"; var PickingProposalPreselection_PT: Record "BET FN Picking Proposal Presel")
    var
        PickingProposalAggregation_LT: Record "BET FN Picking Proposal Agg";
        PickingProposalPreselection_LT: Record "BET FN Picking Proposal Presel";
        TempCustomerCreated_LTT: Record Customer temporary;
        TempWhsShipHeaderCreated_LTT: Record "Warehouse Shipment Header" temporary;
        ConfirmManagement: Codeunit "Confirm Management";
        StartAllocation_L: Boolean;
        AllocablePercent_L: Decimal;
        CreateWhseShipmentsForLinesQst: Label 'Would you like to create the whs. shipments for %1 lines?', Comment = '%1';
        CreateWhseShipmentsWithPartialQst: Label 'Do you want to create the whs. shipment for order %1 even though not all quantities are allocable and the shipping advice calls for complete shipments?', Comment = '%1';
    begin
        PickingProposalPreselection_PT.SetRange("Whs. Shipment created", false);
        PickingProposalPreselection_PT.SetRange(Allocated, true);
        if not SkipAskConfirm_G then
            if not ConfirmManagement.GetResponse(StrSubstNo(CreateWhseShipmentsForLinesQst, PickingProposalPreselection_PT.Count()), false) then
                exit;

        PickingProposalPreselection_PT.SetRange("Whs. Shipment created");
        PickingProposalPreselection_PT.SetRange(Allocated);


        PickingProposalPreselection_PT.SetFilter("Line Type", '<>%1', PickingProposalPreselection_PT."Line Type"::"Empty Line");
        PickingProposalPreselection_PT.Find('-');
        repeat

            PickingProposalPreselection_LT.Reset();
            PickingProposalPreselection_LT.SetCurrentKey("Document No.", "Outstanding Amount (LCY)");
            PickingProposalPreselection_LT.Ascending(false);
            PickingProposalPreselection_LT.SetRange("Document No.", PickingProposalHeader_PT."No.");
            PickingProposalPreselection_LT.SetRange("Line Type", PickingProposalPreselection_LT."Line Type"::"Sales Order");
            PickingProposalPreselection_LT.SetRange(Allocated, true);
            PickingProposalPreselection_LT.SetRange("Block Allocation", false);
            PickingProposalPreselection_LT.SetRange("Whs. Shipment created", false);
            PickingProposalPreselection_LT.SetRange("Is Block Order", false);
            case PickingProposalPreselection_PT."Line Type" of
                PickingProposalPreselection_PT."Line Type"::Customer:
                    begin
                        PickingProposalPreselection_LT.SetRange("Sell-to Customer No.", PickingProposalPreselection_PT."Sell-to Customer No.");
                        PickingProposalPreselection_LT.SetRange("Ship-to Code", PickingProposalPreselection_PT."Ship-to Code");
                    end;
                PickingProposalPreselection_PT."Line Type"::"Sales Order":
                    PickingProposalPreselection_LT.SetRange("No.", PickingProposalPreselection_PT."No.");
            end;
            if (PickingProposalPreselection_PT."Line Type" = PickingProposalPreselection_PT."Line Type"::"Sales Order") and
               PickingProposalHeader_PT."Split by Shipment Date"
            then
                PickingProposalPreselection_LT.SetRange("Shipment Date", PickingProposalPreselection_PT."Shipment Date");
            OnBeforePickingProposalPreselection(PickingProposalPreselection_LT, PickingProposalPreselection_PT, PickingProposalHeader_PT);
            if PickingProposalPreselection_LT.Find('-') then
                repeat

                    StartAllocation_L := false;
                    if (PickingProposalPreselection_LT."Shipping Advice" = PickingProposalPreselection_LT."Shipping Advice"::Complete) and
                       (PickingProposalPreselection_LT."Not Allocable Amount (LCY)" <> 0)
                    then
                        StartAllocation_L := ConfirmManagement.GetResponse(StrSubstNo(CreateWhseShipmentsWithPartialQst, PickingProposalPreselection_LT."No."), false)
                    else
                        StartAllocation_L := true;
                    if PercentValueToCreateWhseShipment_G > 0 then
                        if PickingProposalPreselection_LT."Outstanding Quantity" <> 0 then begin
                            AllocablePercent_L := Round((PickingProposalPreselection_LT."Allocable Quantity" * 100) / PickingProposalPreselection_LT."Outstanding Quantity", 1);
                            if AllocablePercent_L < PercentValueToCreateWhseShipment_G then
                                StartAllocation_L := false;
                        end;

                    if StartAllocation_L then begin
                        Clear(PickingProposalAggregation_LT);
                        PickingProposalAggregation_LT."Source No." := PickingProposalPreselection_LT."No.";
                        if PickingProposalHeader_PT."Split by Shipment Date" then
                            PickingProposalAggregation_LT."Shipment Date" := PickingProposalPreselection_LT."Shipment Date";

                        CreateWhseShipments(PickingProposalHeader_PT,
                                            PickingProposalAggregation_LT,
                                            true,
                                            TempWhsShipHeaderCreated_LTT,
                                            TempCustomerCreated_LTT,
                                            false);

                        PickingProposalPreselection_LT."Whs. Shipment created" := true;
                        PickingProposalPreselection_LT.Modify();
                    end;
                until PickingProposalPreselection_LT.Next() = 0;
        until PickingProposalPreselection_PT.Next() = 0;
        PreselectionSetWhsShipCreated(PickingProposalHeader_PT);
        if CheckIfToFinishPickingProposal(PickingProposalHeader_PT) then
            FinishPickingProposal(PickingProposalHeader_PT, false);

        OnAfterStartCreateWhsShpWithPresel(PickingProposalHeader_PT, TempWhsShipHeaderCreated_LTT, TempCustomerCreated_LTT);
    end;

    procedure PreselectionSetWhsShipCreated(PickingProposalHeader_PT: Record "BET FN Picking Proposal Header")
    var
        PickingProposalPresCust_LT: Record "BET FN Picking Proposal Presel";
        PickingProposalPresOrder_LT: Record "BET FN Picking Proposal Presel";
    begin
        PickingProposalPresCust_LT.Reset();
        PickingProposalPresCust_LT.SetRange("Document No.", PickingProposalHeader_PT."No.");
        PickingProposalPresCust_LT.SetRange("Line Type", PickingProposalPresCust_LT."Line Type"::Customer);
        if PickingProposalPresCust_LT.FindSet(true) then
            repeat
                PickingProposalPresOrder_LT.Reset();
                PickingProposalPresOrder_LT.SetRange("Document No.", PickingProposalPresCust_LT."Document No.");
                PickingProposalPresOrder_LT.SetRange("Line Type", PickingProposalPresOrder_LT."Line Type"::"Sales Order");
                PickingProposalPresOrder_LT.SetRange("Sell-to Customer No.", PickingProposalPresCust_LT."Sell-to Customer No.");
                PickingProposalPresOrder_LT.SetRange("Ship-to Code", PickingProposalPresCust_LT."Ship-to Code");
                PickingProposalPresOrder_LT.SetRange("Whs. Shipment created", false);

                PickingProposalPresCust_LT."Whs. Shipment created" := PickingProposalPresOrder_LT.IsEmpty();
                PickingProposalPresCust_LT.Modify();
            until PickingProposalPresCust_LT.Next() = 0;
    end;

    procedure CheckIfToFinishPickingProposal(PickingProposalHeader_PT: Record "BET FN Picking Proposal Header"): Boolean
    var
        PickingProposalPreselection_LT: Record "BET FN Picking Proposal Presel";
    begin
        PickingProposalPreselection_LT.Reset();
        PickingProposalPreselection_LT.SetRange("Document No.", PickingProposalHeader_PT."No.");
        PickingProposalPreselection_LT.SetFilter("Line Type", '<>%1', PickingProposalPreselection_LT."Line Type"::"Empty Line");
        PickingProposalPreselection_LT.SetRange("Whs. Shipment created", false);
        exit(PickingProposalPreselection_LT.IsEmpty());
    end;

    procedure ShowSalesLineFromPresel(var PickingProposalPreselection_PT: Record "BET FN Picking Proposal Presel")
    var
        SalesLine_LT: Record "Sales Line";
        SalesHeader: Record "Sales Header";
        SalesLines_LF: Page "Sales Lines";
        WrongLineTypeErr: Label 'Wrong line type.';
    begin
        PickingProposalPreselection_PT.FindFirst();
        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", SalesLine_LT."Document Type"::Order);
        SalesLine_LT.SetRange("Sell-to Customer No.", PickingProposalPreselection_PT."Sell-to Customer No.");

        // #29888 - IC
        if SalesHeader.Get(SalesHeader."Document Type"::Order, PickingProposalPreselection_PT."No.") and SalesHeader."BET FN IC Drop Shipping" and (SalesHeader."BET FN Final Customer No." <> '') then
            SalesLine_LT.SetRange("Sell-to Customer No.", SalesHeader."Sell-to Customer No.");

        case PickingProposalPreselection_PT."Line Type" of
            PickingProposalPreselection_PT."Line Type"::"Sales Order":
                SalesLine_LT.SetRange("Document No.", PickingProposalPreselection_PT."No.");
            PickingProposalPreselection_PT."Line Type"::"Empty Line":
                Error(WrongLineTypeErr);
        end;
        if IsSplitByShipmentDate(PickingProposalPreselection_PT) then
            SalesLine_LT.SetRange("Shipment Date", PickingProposalPreselection_PT."Shipment Date");
        OnAfterFilterSalesLineFromPresel(SalesLine_LT, PickingProposalPreselection_PT);
        Clear(SalesLines_LF);
        SalesLines_LF.SetTableView(SalesLine_LT);
        SalesLines_LF.RunModal();
    end;

    procedure ShowPickPropLinesFromPresel(var PickingProposalPreselection_PT: Record "BET FN Picking Proposal Presel"; ViewOption_P: Option OnlyAllocated,OnlyNotAllocated,All)
    var
        PickingProposalLine_LT: Record "BET FN Picking Proposal Line";
        SalesHeader: Record "Sales Header";
        PickingProposalLines_LF: Page "BET FN Picking Proposal Lines";
        WrongLineTypeErr: Label 'Wrong line type.';
    begin
        PickingProposalPreselection_PT.FindFirst();

        PickingProposalLine_LT.Reset();
        PickingProposalLine_LT.SetRange("Document No.", PickingProposalPreselection_PT."Document No.");
        PickingProposalLine_LT.SetRange("Source Document", PickingProposalLine_LT."Source Document"::"Sales Order");

        PickingProposalLine_LT.SetRange("Sell-to Customer No.", PickingProposalPreselection_PT."Sell-to Customer No.");

        // #29888 - IC
        if SalesHeader.Get(SalesHeader."Document Type"::Order, PickingProposalPreselection_PT."No.") and SalesHeader."BET FN IC Drop Shipping" and (SalesHeader."BET FN Final Customer No." <> '') then
            PickingProposalLine_LT.SetRange("Sell-to Customer No.", SalesHeader."Sell-to Customer No.");

        PickingProposalLine_LT.SetRange("Ship-to Code", PickingProposalPreselection_PT."Ship-to Code");

        case PickingProposalPreselection_PT."Line Type" of
            PickingProposalPreselection_PT."Line Type"::"Sales Order":
                PickingProposalLine_LT.SetRange("Source No.", PickingProposalPreselection_PT."No.");
            PickingProposalPreselection_PT."Line Type"::"Empty Line":
                Error(WrongLineTypeErr);
        end;
        if IsSplitByShipmentDate(PickingProposalPreselection_PT) then
            PickingProposalLine_LT.SetRange("Shipment Date", PickingProposalPreselection_PT."Shipment Date");

        case ViewOption_P of
            ViewOption_P::OnlyAllocated:
                PickingProposalLine_LT.SetFilter(Quantity, '<>%1', 0);
            ViewOption_P::OnlyNotAllocated:
                PickingProposalLine_LT.SetFilter("Qty. not allocated", '<>%1', 0);
        end;
        OnAfterFilterPickingProposalLineFromPresel(PickingProposalLine_LT, PickingProposalPreselection_PT);
        Clear(PickingProposalLines_LF);
        PickingProposalLines_LF.SetTableView(PickingProposalLine_LT);
        PickingProposalLines_LF.RunModal();
    end;

    procedure ShowPickPropDetFromPresel(var PickingProposalPreselection_PT: Record "BET FN Picking Proposal Presel")
    var
        PickingProposalPreselDet_LT: Record "BET FN Pickg Prpsl Presel Dtl";
        PickingProposalPreselDet_LF: Page "BET FN Pickg Prpsl Presel Dtl";
        WrongLineTypeErr: Label 'Wrong line type.';
    begin
        PickingProposalPreselection_PT.FindFirst();

        PickingProposalPreselDet_LT.Reset();
        PickingProposalPreselDet_LT.SetRange("Document No.", PickingProposalPreselection_PT."Document No.");
        PickingProposalPreselDet_LT.SetRange("Sell-to Customer No.", PickingProposalPreselection_PT."Sell-to Customer No.");
        PickingProposalPreselDet_LT.SetRange("Ship-to Code", PickingProposalPreselection_PT."Ship-to Code");

        case PickingProposalPreselection_PT."Line Type" of
            PickingProposalPreselection_PT."Line Type"::"Sales Order":
                PickingProposalPreselDet_LT.SetRange("Source No.", PickingProposalPreselection_PT."No.");
            PickingProposalPreselection_PT."Line Type"::"Empty Line":
                Error(WrongLineTypeErr);
        end;
        if IsSplitByShipmentDate(PickingProposalPreselection_PT) then
            PickingProposalPreselDet_LT.SetRange("Shipment Date", PickingProposalPreselection_PT."Shipment Date");

        PickingProposalPreselDet_LT.SetFilter("Shipment Quantity", '<>%1', 0);

        Clear(PickingProposalPreselDet_LF);
        PickingProposalPreselDet_LF.SetTableView(PickingProposalPreselDet_LT);
        PickingProposalPreselDet_LF.RunModal();
    end;

    procedure PickProposalFromSingleOrder(SalesHeader_PT: Record "Sales Header"; ShowWhseShipments_P: Boolean; ReleaseWhseShipments_P: Boolean)
    begin
        PickProposalFromSingleOrderInternal(SalesHeader_PT, ShowWhseShipments_P, ReleaseWhseShipments_P, false);
    end;

    local procedure PickProposalFromSingleOrderInternal(SalesHeader_PT: Record "Sales Header"; ShowWhseShipments_P: Boolean; ReleaseWhseShipments_P: Boolean; ApplyShipmentDateWorkDateFilter_P: Boolean)
    var
        CustomerBlockReason_LT: Record "BET FN Customer Block Reason";
        PickingProposalAggregation_LT: Record "BET FN Picking Proposal Agg";
        PickingProposalHeader_LT: Record "BET FN Picking Proposal Header";
        PickingProposalPresFilter_LT: Record "BET FN Picking Prpsl Pres Fltr";
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        TempWhseShpmtHeader_LTT: Record "Warehouse Shipment Header" temporary;
        WarehouseShipmentLine: Record "Warehouse Shipment Line";
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
        WhsShipHeader_LT: Record "Warehouse Shipment Header";
        PickingProposalMgt_LC: Codeunit "BET FN Picking Proposal Mgt";
        WhseShipmentRelease_LC: Codeunit "Whse.-Shipment Release";
        WarehouseShipment_LF: Page "Warehouse Shipment";
        WhseShipmentLines: Page "Whse. Shipment Lines";
        AllocationBlocked_L: Boolean;
        OpenSalesItemLineExists_L: Boolean;
        EligibleSalesItemLineExists_L: Boolean;
        NextLineNo_L: Integer;
        NoWhseShipmentCreatedMessage_L: Text;
        WhseShipmentNoFilter: Text;
        AllocationBlockedMsg: Label 'Allocation is blocked for sales order %1 due to customer block reason %2. Picking proposal was created but no warehouse shipment.', Comment = '%1 = Sales Order No., %2 = Block Reason Code';
        MultipleWhseShipmentsCreatedMsg: Label 'There are different shipment dates in the sales order lines; therefore, several warehouse shipment documents have been created.';
        StartedFromOrderTxt: Label 'Started directly from sales order %1.', Comment = '%1';
    begin
        //von Auftragsmaske aufrufen
        if SalesHeader_PT."Document Type" <> SalesHeader_PT."Document Type"::Order then
            exit;

        if SalesHeader_PT.Status = SalesHeader_PT.Status::Open then
            SalesHeader_PT.TestField(Status, SalesHeader_PT.Status::Released);

        AllocationBlocked_L := false;
        if SalesHeader_PT."BET FN Customer Block Rsn Code" <> '' then
            if CustomerBlockReason_LT.Get(SalesHeader_PT."BET FN Customer Block Rsn Code") then
                AllocationBlocked_L := CustomerBlockReason_LT."Block Allocation";

        PickingProposalHeader_LT.Init();
        PickingProposalHeader_LT."No." := '';
        PickingProposalHeader_LT.Status := PickingProposalHeader_LT.Status::Open;
        OnBeforeInsertPickPropHeader_PickProposalFromSingleOrder(SalesHeader_PT, PickingProposalHeader_LT);
        PickingProposalHeader_LT.Insert(true);

        PickingProposalHeader_LT.Description := StrSubstNo(StartedFromOrderTxt, SalesHeader_PT."No.");
        PickingProposalHeader_LT.Modify();

        SalesLine_LT.Reset();
        SalesLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
        SalesLine_LT.SetFilter("Outstanding Quantity", '<>%1', 0);
        OpenSalesItemLineExists_L := not SalesLine_LT.IsEmpty();
        if ApplyShipmentDateWorkDateFilter_P then
            SalesLine_LT.SetFilter("Shipment Date", '..%1', WorkDate());
        EligibleSalesItemLineExists_L := not SalesLine_LT.IsEmpty();
        if not EligibleSalesItemLineExists_L then
            if ApplyShipmentDateWorkDateFilter_P and OpenSalesItemLineExists_L then
                NoWhseShipmentCreatedMessage_L := StrSubstNo(FutureSalesItemLinesMsg, WorkDate())
            else
                NoWhseShipmentCreatedMessage_L := NoEligibleSalesItemLinesMsg;

        NextLineNo_L := 0;
        Clear(PickingProposalMgt_LC);
        SalesHeader_LT.Reset();
        SalesHeader_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesHeader_LT.SetRange("No.", SalesHeader_PT."No.");

        Clear(PickingProposalPresFilter_LT);
        PickingProposalPresFilter_LT.SetFilter("Sales Document No.", SalesHeader_PT."No.");
        if ApplyShipmentDateWorkDateFilter_P then
            PickingProposalPresFilter_LT.SetFilter("Shipment Date", '..%1', WorkDate());

        PickingProposalMgt_LC.Preselection(PickingProposalPresFilter_LT, PickingProposalHeader_LT, true, '', '', '');
        PickingProposalMgt_LC.AllocateSalesOrderLines(SalesLine_LT, PickingProposalHeader_LT, NextLineNo_L, SalesHeader_PT."BET FN Customer Block Rsn Code");

        if AllocationBlocked_L then begin
            PickingProposalHeader_LT.Get(PickingProposalHeader_LT."No.");
            FinishPickingProposal(PickingProposalHeader_LT, false);
            if ShowWhseShipments_P then
                Message(AllocationBlockedMsg, SalesHeader_PT."No.", SalesHeader_PT."BET FN Customer Block Rsn Code");
            exit;
        end;

        CreateWhseShipmentsInternal(PickingProposalHeader_LT, PickingProposalAggregation_LT, false,
            TempWhseShpmtHeader_LTT, true, NoWhseShipmentCreatedMessage_L);

        TempWhseShpmtHeader_LTT.Reset();
        if TempWhseShpmtHeader_LTT.FindFirst() then begin
            if ShowWhseShipments_P then
                if TempWhseShpmtHeader_LTT.Count() > 1 then begin
                    Message(MultipleWhseShipmentsCreatedMsg);
                    WhseShipmentNoFilter := BuildWhseShipmentNoFilter(TempWhseShpmtHeader_LTT);
                    Clear(WarehouseShipmentLine);
                    WarehouseShipmentLine.SetCurrentKey("No.", "Line No.");
                    WarehouseShipmentLine.SetFilter("No.", WhseShipmentNoFilter);
                    Clear(WhseShipmentLines);
                    WhseShipmentLines.SetTableView(WarehouseShipmentLine);
                    WhseShipmentLines.Run();
                end else begin
                    //if Confirm(StrSubstNo(Text002_L,WhseShpmtHeaderTemp_LTT."No.")) then begin
                    Clear(WhsShipHeader_LT);
                    WhsShipHeader_LT.SetRange("No.", TempWhseShpmtHeader_LTT."No.");
                    Clear(WarehouseShipment_LF);
                    WarehouseShipment_LF.SetTableView(WhsShipHeader_LT);
                    WarehouseShipment_LF.Run();
                    //end;
                end;

            PickingProposalHeader_LT.Get(PickingProposalHeader_LT."No.");
            PickingProposalHeader_LT.Status := PickingProposalHeader_LT.Status::Finished;
            PickingProposalHeader_LT.Modify();
        end else begin
            PickingProposalHeader_LT.Get(PickingProposalHeader_LT."No.");
            if ShowWhseShipments_P then
                Message(NoWhseShipmentCreatedMessage_L);
            PickingProposalHeader_LT.Delete(true);
        end;

        if ReleaseWhseShipments_P then begin
            TempWhseShpmtHeader_LTT.Reset();
            if TempWhseShpmtHeader_LTT.FindSet() then
                repeat
                    WarehouseShipmentHeader_LT.Get(TempWhseShpmtHeader_LTT."No.");
                    Clear(WhseShipmentRelease_LC);
                    WhseShipmentRelease_LC.Release(WarehouseShipmentHeader_LT);
                until TempWhseShpmtHeader_LTT.Next() = 0;
        end;
    end;

    procedure UpdatePrePaymentOrder(var TmpWarehouseShipmentHeader_PT: Record "Warehouse Shipment Header")
    var
        SalesHeader_LT: Record "Sales Header";
        TempSalesHeader_LTT: Record "Sales Header" temporary;
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
    begin
        TmpWarehouseShipmentHeader_PT.Reset();
        if TmpWarehouseShipmentHeader_PT.FindSet() then begin
            repeat
                WarehouseShipmentLine_LT.SetRange("No.", TmpWarehouseShipmentHeader_PT."No.");
                if WarehouseShipmentLine_LT.FindSet() then
                    repeat
                        if WarehouseShipmentLine_LT."Source Type" = Database::"Sales Line" then
                            if not TempSalesHeader_LTT.Get(WarehouseShipmentLine_LT."Source Subtype", WarehouseShipmentLine_LT."Source No.") then begin
                                TempSalesHeader_LTT."Document Type" := "Sales Document Type".FromInteger(WarehouseShipmentLine_LT."Source Subtype");
                                TempSalesHeader_LTT."No." := WarehouseShipmentLine_LT."Source No.";
                                TempSalesHeader_LTT.Insert();
                            end;
                    until WarehouseShipmentLine_LT.Next() = 0;
            until TmpWarehouseShipmentHeader_PT.Next() = 0;

            TempSalesHeader_LTT.Reset();

            if TempSalesHeader_LTT.FindSet() then
                repeat
                    SalesHeader_LT.Get(TempSalesHeader_LTT."Document Type", TempSalesHeader_LTT."No.");
                until TempSalesHeader_LTT.Next() = 0;
        end;
    end;

    local procedure BuildWhseShipmentNoFilter(var TempWhseShpmtHeader_PT: Record "Warehouse Shipment Header" temporary): Text
    var
        WhseShipmentNoFilter_L: TextBuilder;
    begin
        TempWhseShpmtHeader_PT.Reset();
        if TempWhseShpmtHeader_PT.FindSet() then
            repeat
                if WhseShipmentNoFilter_L.Length() > 0 then
                    WhseShipmentNoFilter_L.Append('|');

                WhseShipmentNoFilter_L.Append(TempWhseShpmtHeader_PT."No.");
            until TempWhseShpmtHeader_PT.Next() = 0;

        exit(WhseShipmentNoFilter_L.ToText());
    end;

    procedure ShowNotAllocatedFromWhsShip(WhsShipHeader_PT: Record "Warehouse Shipment Header")
    var
        TempSalesHeader_LTT: Record "Sales Header" temporary;
        SalesLine_LT: Record "Sales Line";
        TempSalesLine_LTT: Record "Sales Line" temporary;
        WhsShipLine_LT: Record "Warehouse Shipment Line";
    begin
        WhsShipLine_LT.Reset();
        WhsShipLine_LT.SetCurrentKey("Source Type", "Source Subtype", "Source No.", "Source Line No.");
        WhsShipLine_LT.SetRange("No.", WhsShipHeader_PT."No.");
        WhsShipLine_LT.SetFilter("Source No.", '<>%1', '');
        if not WhsShipLine_LT.Find('-') then
            exit;

        repeat
            if not TempSalesHeader_LTT.Get(TempSalesHeader_LTT."Document Type"::Order, WhsShipLine_LT."Source No.") then begin
                TempSalesHeader_LTT.Init();
                TempSalesHeader_LTT."Document Type" := TempSalesHeader_LTT."Document Type"::Order;
                TempSalesHeader_LTT."No." := WhsShipLine_LT."Source No.";
                TempSalesHeader_LTT.Insert();
            end;
        until WhsShipLine_LT.Next() = 0;

        TempSalesHeader_LTT.Reset();
        TempSalesHeader_LTT.Find('-');
        repeat
            SalesLine_LT.Reset();
            SalesLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
            SalesLine_LT.SetRange("Document Type", TempSalesHeader_LTT."Document Type");
            SalesLine_LT.SetRange("Document No.", TempSalesHeader_LTT."No.");
            SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
            SalesLine_LT.Find('-');
            repeat
                SalesLine_LT.CalcFields("Whse. Outstanding Qty. (Base)");
                if SalesLine_LT."Whse. Outstanding Qty. (Base)" < SalesLine_LT."Outstanding Qty. (Base)" then begin
                    TempSalesLine_LTT.Init();
                    TempSalesLine_LTT.TransferFields(SalesLine_LT);
                    TempSalesLine_LTT.Quantity := SalesLine_LT."Outstanding Qty. (Base)" - SalesLine_LT."Whse. Outstanding Qty. (Base)";
                    TempSalesLine_LTT.Insert();
                end;
            until SalesLine_LT.Next() = 0;
        until TempSalesHeader_LTT.Next() = 0;

        TempSalesLine_LTT.Reset();
        Page.RunModal(Page::"Sales Orders", TempSalesLine_LTT)
    end;

    procedure ToShipAmountInPercent(WhsShipHeader_PT: Record "Warehouse Shipment Header"; var AmountLCY_P: Decimal; var AmountAllocatedLCY_P: Decimal)
    var
        SalesHeader_LT: Record "Sales Header";
        TempSalesHeader_LTT: Record "Sales Header" temporary;
        SalesLine_LT: Record "Sales Line";
        WhsShipLine_LT: Record "Warehouse Shipment Line";
        DecimalBuffer_L: Decimal;
    begin
        WhsShipLine_LT.Reset();
        WhsShipLine_LT.SetCurrentKey("Source Type", "Source Subtype", "Source No.", "Source Line No.");
        WhsShipLine_LT.SetRange("No.", WhsShipHeader_PT."No.");
        WhsShipLine_LT.SetFilter("Source No.", '<>%1', '');
        if not WhsShipLine_LT.Find('-') then
            exit;

        repeat
            if not TempSalesHeader_LTT.Get(TempSalesHeader_LTT."Document Type"::Order, WhsShipLine_LT."Source No.") then begin
                TempSalesHeader_LTT.Init();
                TempSalesHeader_LTT."Document Type" := TempSalesHeader_LTT."Document Type"::Order;
                TempSalesHeader_LTT."No." := WhsShipLine_LT."Source No.";
                TempSalesHeader_LTT.Insert();
            end;
        until WhsShipLine_LT.Next() = 0;

        TempSalesHeader_LTT.Reset();
        TempSalesHeader_LTT.FindSet();
        repeat
            SalesLine_LT.Reset();
            SalesLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
            SalesLine_LT.SetRange("Document Type", TempSalesHeader_LTT."Document Type");
            SalesLine_LT.SetRange("Document No.", TempSalesHeader_LTT."No.");
            SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
            SalesLine_LT.SetFilter(Quantity, '>%1', 0);
            SalesLine_LT.Find('-');
            repeat
                SalesLine_LT.CalcFields("Whse. Outstanding Qty. (Base)");


                if SalesLine_LT."Prepmt. Line Amount" <> 0 then
                    if SalesLine_LT."Currency Code" <> '' then
                        SalesHeader_LT.Get(SalesLine_LT."Document Type", SalesLine_LT."Document No.");
                //DecimalBuffer_L := Round((SalesLine_LT."Amount (LCY)" + PrepaymentAmountLCY_L)  / SalesLine_LT.Quantity);
                DecimalBuffer_L := Round(SalesLine_LT."BET FN Amount LCY" / SalesLine_LT.Quantity);

                AmountLCY_P := AmountLCY_P + DecimalBuffer_L * SalesLine_LT."Outstanding Qty. (Base)";
                AmountAllocatedLCY_P := AmountAllocatedLCY_P + DecimalBuffer_L * SalesLine_LT."Whse. Outstanding Qty. (Base)";
            until SalesLine_LT.Next() = 0;
        until TempSalesHeader_LTT.Next() = 0;
    end;

    procedure PickPropItemPresGetPostedWhsRec(var PickingProposalItemPresel_PT: Record "BET FN Pickg Prpsl Item Presel")
    var
        PickingProposalItemPresel_LT: Record "BET FN Pickg Prpsl Item Presel";
        PostedWhseReceiptHeader_LT: Record "Posted Whse. Receipt Header";
        PostedWhseReceiptLine_LT: Record "Posted Whse. Receipt Line";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        NextLineNo_L: Integer;
        TakeWhseReceiptInPickingProposalInputQst: Label 'Do you want to insert the posted whse. receipt %1 into the picking proposal?', Comment = '%1';
        TransferPostedWhseReceiptLbl: Label 'Transfer posted whs. receipt';
    begin
        if Page.RunModal(0, PostedWhseReceiptHeader_LT) = Action::LookupOK then begin
            if PostedWhseReceiptHeader_LT.IsEmpty() then
                exit;
            if ConfirmManagement.GetResponse(StrSubstNo(TakeWhseReceiptInPickingProposalInputQst, PostedWhseReceiptHeader_LT."No."), false) then begin

                PickingProposalItemPresel_LT.Reset();
                PickingProposalItemPresel_LT.SetRange("Picking Proposal No.", PickingProposalItemPresel_PT."Picking Proposal No.");
                if PickingProposalItemPresel_LT.FindLast() then
                    NextLineNo_L := PickingProposalItemPresel_LT."Line No.";

                PostedWhseReceiptLine_LT.Reset();
                PostedWhseReceiptLine_LT.SetRange("No.", PostedWhseReceiptHeader_LT."No.");
                PostedWhseReceiptLine_LT.FindSet(false);
                DialogMgt_LC.OpenDialog(PostedWhseReceiptLine_LT.Count(), TransferPostedWhseReceiptLbl);
                repeat
                    DialogMgt_LC.UpdateDialog(10);
                    PickingProposalItemPresel_LT.Reset();
                    PickingProposalItemPresel_LT.SetRange("Picking Proposal No.", PickingProposalItemPresel_PT."Picking Proposal No.");
                    PickingProposalItemPresel_LT.SetRange("Item No.", PostedWhseReceiptLine_LT."Item No.");
                    PickingProposalItemPresel_LT.SetRange("Variant Code", PostedWhseReceiptLine_LT."Variant Code");
                    PickingProposalItemPresel_LT.SetRange("Location Code", PostedWhseReceiptLine_LT."Location Code");
                    if PickingProposalItemPresel_LT.IsEmpty() then begin
                        NextLineNo_L := NextLineNo_L + 10000;
                        PickingProposalItemPresel_LT.Init();
                        PickingProposalItemPresel_LT."Picking Proposal No." := PickingProposalItemPresel_PT."Picking Proposal No.";
                        PickingProposalItemPresel_LT."Line No." := NextLineNo_L;
                        PickingProposalItemPresel_LT.Validate("Item No.", PostedWhseReceiptLine_LT."Item No.");
                        PickingProposalItemPresel_LT.Validate("Variant Code", PostedWhseReceiptLine_LT."Variant Code");
                        PickingProposalItemPresel_LT.Validate("Location Code", PostedWhseReceiptLine_LT."Location Code");
                        PickingProposalItemPresel_LT."Source Type" := 7319;
                        PickingProposalItemPresel_LT."Source No." := PostedWhseReceiptLine_LT."No.";
                        PickingProposalItemPresel_LT."Source Line No." := PostedWhseReceiptLine_LT."Line No.";
                        PickingProposalItemPresel_LT.Insert(true);
                    end;
                until PostedWhseReceiptLine_LT.Next() = 0;
                DialogMgt_LC.CloseDialog();
            end;
        end;
    end;

    procedure InventoryQtyWhsEntry(ItemNo_P: Code[20]; Zone_P: Code[250]; Location_P: Code[10]; VariantCode_P: Code[10]): Decimal
    var
        WarehouseEntry_LT: Record "Warehouse Entry";
    begin
        // Fashion WHS...
        WarehouseEntry_LT.Reset();
        WarehouseEntry_LT.SetCurrentKey("Item No.", "Zone Code", "Location Code", "Variant Code", "Unit of Measure Code");
        WarehouseEntry_LT.SetRange("Item No.", ItemNo_P);
        WarehouseEntry_LT.SetFilter("Zone Code", Zone_P);
        WarehouseEntry_LT.SetRange("Location Code", Location_P);
        WarehouseEntry_LT.SetRange("Variant Code", VariantCode_P);
        WarehouseEntry_LT.CalcSums("Qty. (Base)");
        exit(WarehouseEntry_LT."Qty. (Base)");
    end;

    procedure CreatePickingPropFromSalesOrder(SalesHeader_PT: Record "Sales Header"; ShowWhseShipments_P: Boolean; ReleaseWhseShipments_P: Boolean; AskConfirm_P: Boolean)
    begin
        CreatePickingPropFromSalesOrderInternal(SalesHeader_PT, ShowWhseShipments_P, ReleaseWhseShipments_P, AskConfirm_P, false);
    end;

    procedure CreatePickingPropFromSalesOrderFromSalesOrderPage(SalesHeader_PT: Record "Sales Header"; ShowWhseShipments_P: Boolean; ReleaseWhseShipments_P: Boolean; AskConfirm_P: Boolean)
    begin
        CreatePickingPropFromSalesOrderInternal(SalesHeader_PT, ShowWhseShipments_P, ReleaseWhseShipments_P, AskConfirm_P, true);
    end;

    local procedure CreatePickingPropFromSalesOrderInternal(SalesHeader_PT: Record "Sales Header"; ShowWhseShipments_P: Boolean; ReleaseWhseShipments_P: Boolean; AskConfirm_P: Boolean; ApplyShipmentDateWorkDateFilter_P: Boolean)
    var
        ConfirmManagement: Codeunit "Confirm Management";
        CreatePickingListForSalesOrderQst: Label 'Do you want to create a picking list for sales order %1?', Comment = '%1';
        IsHandled: Boolean;
    begin
        OnBeforeStartPickProposalFromSingleOrder(SalesHeader_PT, ShowWhseShipments_P, ReleaseWhseShipments_P, IsHandled);
        if not IsHandled then begin
            if AskConfirm_P then
                if not ConfirmManagement.GetResponse(StrSubstNo(CreatePickingListForSalesOrderQst, SalesHeader_PT."No."), false) then
                    exit;

            PickProposalFromSingleOrderInternal(SalesHeader_PT, ShowWhseShipments_P, ReleaseWhseShipments_P, ApplyShipmentDateWorkDateFilter_P);
        end
    end;

    local procedure ExistsSourceNoInPickingProposal(SourceNo_P: Code[20]; SourceLineNo_P: Integer): Boolean
    var
        ExistsOpenAllocPerSource_LQ: Query "BET FN Exists Open Alloc Src";
    begin
        //Prüfen ob Auftragszeilen bereits in einer Zuteilung ist, die noch nicht abgeschlossen sind.
        Clear(ExistsOpenAllocPerSource_LQ);
        ExistsOpenAllocPerSource_LQ.SetRange(Filter_Source_No, SourceNo_P);
        ExistsOpenAllocPerSource_LQ.SetRange(Filter_Source_Line_No, SourceLineNo_P);
        if ExistsOpenAllocPerSource_LQ.Open() and ExistsOpenAllocPerSource_LQ.Read() then
            exit(true);

        exit(false);
    end;

    local procedure CalculateAllocationSumFields(var BETFNPickingProposalPresel: Record "BET FN Picking Proposal Presel")
    var
        BETFNPickingProposalLine: Record "BET FN Picking Proposal Line";
        PickingProposalHeader: Record "BET FN Picking Proposal Header";

    begin
        BETFNPickingProposalLine.Reset();
        BETFNPickingProposalLine.SetCurrentKey("Document No.", "Source Document", "Source No.", "Sell-to Customer No.");
        BETFNPickingProposalLine.SetRange("Source Document", BETFNPickingProposalLine."Source Document"::"Sales Order");
        BETFNPickingProposalLine.SetRange("Document No.", BETFNPickingProposalPresel."Document No.");
        BETFNPickingProposalLine.SetRange("Source No.", BETFNPickingProposalPresel."No.");
        if PickingProposalHeader.Get(BETFNPickingProposalPresel."Document No.") and PickingProposalHeader."Split by Shipment Date" then
            BETFNPickingProposalLine.SetRange("Shipment Date", BETFNPickingProposalPresel."Shipment Date");
        BETFNPickingProposalLine.CalcSums(Quantity, "Amount (LCY)", "Qty. not allocated", "Amount (LCY) not allocated");

        BETFNPickingProposalPresel."Allocable Amount (LCY)" := BETFNPickingProposalLine."Amount (LCY)";
        BETFNPickingProposalPresel."Allocable Quantity" := BETFNPickingProposalLine.Quantity;
        BETFNPickingProposalPresel."Not Allocable Amount (LCY)" := BETFNPickingProposalLine."Amount (LCY) not allocated";
        BETFNPickingProposalPresel."Not Allocable Quantity" := BETFNPickingProposalLine."Qty. not allocated";
        UpdateCompleteAllocated(BETFNPickingProposalPresel);
    end;

    local procedure CalculateSumFieldsLineTypeCustomer(var BETFNPickingProposalPresel: Record "BET FN Picking Proposal Presel")
    var
        BETFNPickingProposalPreselOrder: Record "BET FN Picking Proposal Presel";
    begin
        BETFNPickingProposalPreselOrder.Reset();
        BETFNPickingProposalPreselOrder.SetCurrentKey("Document No.", "Line Type", "Sell-to Customer No.");
        BETFNPickingProposalPreselOrder.SetRange("Document No.", BETFNPickingProposalPresel."Document No.");
        BETFNPickingProposalPreselOrder.SetRange("Line Type", BETFNPickingProposalPreselOrder."Line Type"::"Sales Order");
        BETFNPickingProposalPreselOrder.SetRange("Sell-to Customer No.", BETFNPickingProposalPresel."Sell-to Customer No.");
        BETFNPickingProposalPreselOrder.SetRange("Ship-to Code", BETFNPickingProposalPresel."Ship-to Code");
        BETFNPickingProposalPreselOrder.SetRange(Allocated, false);
        BETFNPickingProposalPresel.Allocated := BETFNPickingProposalPreselOrder.IsEmpty();

        BETFNPickingProposalPreselOrder.SetRange(Allocated);
        BETFNPickingProposalPreselOrder.CalcSums("Allocable Amount (LCY)", "Allocable Quantity",
                                              "Not Allocable Amount (LCY)", "Not Allocable Quantity");

        BETFNPickingProposalPresel."Allocable Amount (LCY)" := BETFNPickingProposalPreselOrder."Allocable Amount (LCY)";
        BETFNPickingProposalPresel."Allocable Quantity" := BETFNPickingProposalPreselOrder."Allocable Quantity";
        BETFNPickingProposalPresel."Not Allocable Amount (LCY)" := BETFNPickingProposalPreselOrder."Not Allocable Amount (LCY)";
        BETFNPickingProposalPresel."Not Allocable Quantity" := BETFNPickingProposalPreselOrder."Not Allocable Quantity";
        UpdateCompleteAllocated(BETFNPickingProposalPresel);
    end;

    procedure UpdatePreselectionSumFieldsFromPickingProposalLine(BETFNPickingProposalLine: Record "BET FN Picking Proposal Line")

    var
        BETFNPickingProposalPresel: Record "BET FN Picking Proposal Presel";
        xRecBETFNPickingProposalLine: Record "BET FN Picking Proposal Line";
        PickingProposalHeader: Record "BET FN Picking Proposal Header";
    begin
        xRecBETFNPickingProposalLine.Get(BETFNPickingProposalLine."Document No.", BETFNPickingProposalLine."Line No.");

        BETFNPickingProposalPresel.Reset();
        BETFNPickingProposalPresel.SetRange("Document No.", BETFNPickingProposalLine."Document No.");
        BETFNPickingProposalPresel.SetRange("Line Type", BETFNPickingProposalPresel."Line Type"::"Sales Order");
        BETFNPickingProposalPresel.SetRange("No.", BETFNPickingProposalLine."Source No.");
        if PickingProposalHeader.Get(BETFNPickingProposalLine."Document No.") and PickingProposalHeader."Split by Shipment Date" then
            BETFNPickingProposalPresel.SetRange("Shipment Date", BETFNPickingProposalLine."Shipment Date");
        if BETFNPickingProposalPresel.FindSet(true) then
            repeat
                CalculateAllocationSumFields(BETFNPickingProposalPresel);
                BETFNPickingProposalPresel."Allocable Amount (LCY)" += (BETFNPickingProposalLine."Amount (LCY)" - xRecBETFNPickingProposalLine."Amount (LCY)");
                BETFNPickingProposalPresel."Allocable Quantity" += (BETFNPickingProposalLine.Quantity - xRecBETFNPickingProposalLine.Quantity);
                BETFNPickingProposalPresel."Not Allocable Amount (LCY)" += (BETFNPickingProposalLine."Amount (LCY) not allocated" - xRecBETFNPickingProposalLine."Amount (LCY) not allocated");
                BETFNPickingProposalPresel."Not Allocable Quantity" += (BETFNPickingProposalLine."Qty. not allocated" - xRecBETFNPickingProposalLine."Qty. not allocated");
                UpdateCompleteAllocated(BETFNPickingProposalPresel);
                BETFNPickingProposalPresel.Modify();
            until BETFNPickingProposalPresel.Next() = 0;

        BETFNPickingProposalPresel.Reset();
        BETFNPickingProposalPresel.SetRange("Document No.", BETFNPickingProposalLine."Document No.");
        BETFNPickingProposalPresel.SetRange("Line Type", BETFNPickingProposalPresel."Line Type"::Customer);
        BETFNPickingProposalPresel.SetRange("Sell-to Customer No.", BETFNPickingProposalLine."Sell-to Customer No.");
        BETFNPickingProposalPresel.SetRange("Ship-to Code", BETFNPickingProposalLine."Ship-to Code");
        if BETFNPickingProposalPresel.FindSet(true) then
            repeat
                CalculateSumFieldsLineTypeCustomer(BETFNPickingProposalPresel);
                BETFNPickingProposalPresel."Allocable Quantity" += (BETFNPickingProposalLine.Quantity - xRecBETFNPickingProposalLine.Quantity);
                BETFNPickingProposalPresel."Not Allocable Amount (LCY)" += (BETFNPickingProposalLine."Amount (LCY) not allocated" - xRecBETFNPickingProposalLine."Amount (LCY) not allocated");
                BETFNPickingProposalPresel."Not Allocable Quantity" += (BETFNPickingProposalLine."Qty. not allocated" - xRecBETFNPickingProposalLine."Qty. not allocated");
                UpdateCompleteAllocated(BETFNPickingProposalPresel);
                BETFNPickingProposalPresel.Modify();
            until BETFNPickingProposalPresel.Next() = 0;
    end;

    local procedure UpdateCompleteAllocated(var BETFNPickingProposalPresel: Record "BET FN Picking Proposal Presel")
    begin
        BETFNPickingProposalPresel."Completely Allocated" :=
            (BETFNPickingProposalPresel."Allocable Quantity" <> 0) and
            (BETFNPickingProposalPresel."Not Allocable Quantity" = 0);
    end;

    procedure SetSkipAskConfirm(SkipAskConfirm_P: Boolean)
    begin
        SkipAskConfirm_G := SkipAskConfirm_P;
    end;

    procedure SetPercentValueToCreateWarehouseShipment(PercentValueToCreateWhseShipment_P: Decimal)
    begin
        //Prozentwert von aussen mitgeben, wieviel Prozent mind. zugeteilt werden müssen, damit Warenausgang erstellt wird.
        PercentValueToCreateWhseShipment_G := PercentValueToCreateWhseShipment_P;
    end;

    local procedure IsSplitByShipmentDate(PickingProposalPreselection: Record "BET FN Picking Proposal Presel"): Boolean
    var
        PickingProposalHeader: Record "BET FN Picking Proposal Header";
    begin
        if PickingProposalPreselection."Line Type" <> PickingProposalPreselection."Line Type"::"Sales Order" then
            exit(false);

        exit(PickingProposalHeader.Get(PickingProposalPreselection."Document No.") and PickingProposalHeader."Split by Shipment Date");
    end;

    procedure SetPreselectionFilterFromTemplate(var PickingProposalPresFilter_PT: Record "BET FN Picking Prpsl Pres Fltr"; PickPropBatchSetup_PT: Record "BET FN Picking Prpsl Bat Setup")
    begin
        PickingProposalPresFilter_PT.Reset();
        PickingProposalPresFilter_PT.SetFilter("Shipment Date", StrSubstNo('..%1', Format(CalcDate(PickPropBatchSetup_PT."Shipment Date Formula", WorkDate()))));
        PickingProposalPresFilter_PT.SetFilter("Location Code", PickPropBatchSetup_PT."Location Filter");
        PickingProposalPresFilter_PT.SetFilter("Order Type (variable)", PickPropBatchSetup_PT."Order Type (variable) Filter");
        PickingProposalPresFilter_PT.SetFilter("Sell-to Customer No.", PickPropBatchSetup_PT."Sell-to Customer Filter");
        PickingProposalPresFilter_PT.SetFilter("Shipping Agent Code", PickPropBatchSetup_PT."Shipping Agent Code Filter");
        PickingProposalPresFilter_PT.SetFilter("Shipment Method Code", PickPropBatchSetup_PT."Shipment Method Filter");
        PickingProposalPresFilter_PT.SetFilter("Currency Code", PickPropBatchSetup_PT."Currency Code Filter");
        PickingProposalPresFilter_PT.SetFilter("Customer Group", PickPropBatchSetup_PT."Customer Group Filter");
        PickingProposalPresFilter_PT.SetFilter(Priority, PickPropBatchSetup_PT."Order Priority Filter");
        PickingProposalPresFilter_PT.SetFilter("Salesperson Code", PickPropBatchSetup_PT."Salesperson Code Filter");
        PickingProposalPresFilter_PT.SetFilter("Ship-to Country/Region Code", PickPropBatchSetup_PT."Ship-to Country Code Filter");
    end;

    procedure GetMaxQuantityToAllocate(var SalesLine: Record "Sales Line"): Decimal
    var
        ValueEntry_LT: Record "Value Entry";
        WhseShpmtLine_LT: Record "Warehouse Shipment Line";
        PickingProposalLine_LT: Record "BET FN Picking Proposal Line";
        Location_LT: Record Location;
        ZoneGroup_LT: Record "BET FN Zone Group";
        QuantityAvailable_L: Decimal;
        InventoryQuantity_L: Decimal;
        ZoneFilter_L: Text[250];
        IsHandled: Boolean;
    begin
        //Menge die max. zuteilbar ist
        Location_LT.Get(SalesLine."Location Code");
        InventoryQuantity_L := 0;

        // Fashion WHS...
        /*
        //Prüfung auskommentiert, da Lagerorte mit Stellplätzen und Zonen verwendet werden sollen
        
        Location_LT.TestField("Directed Put-away and Pick",false);
        
        // Fashion WHS...
        */

        InventoryQuantity_L := 0;

        // Fashion WHS...
        if not Location_LT."Bin Mandatory" then begin

            ValueEntry_LT.Reset();
            ValueEntry_LT.SetCurrentKey("Item No.", "Variant Code", "BET FN Colour", "BET FN Size Run", "BET FN Size", "Item Ledger Entry Type", "Location Code",
                                        "Entry Type", "BET FN Physical Inventory", "Drop Shipment", "BET FN Item Category Code", "Posting Date");
            ValueEntry_LT.SetRange("Location Code", SalesLine."Location Code");
            ValueEntry_LT.SetRange("Item No.", SalesLine."No.");
            ValueEntry_LT.SetRange("Variant Code", SalesLine."Variant Code");
            OnAfterFilterValueEntry(SalesLine, ValueEntry_LT);
            ValueEntry_LT.CalcSums("Item Ledger Entry Quantity");
            InventoryQuantity_L := ValueEntry_LT."Item Ledger Entry Quantity";

            // Fashion WHS...
        end else begin
            Location_LT.TestField("BET FN Allocation Zone Group");
            ZoneFilter_L := ZoneGroup_LT.GetZoneFilter(Location_LT."BET FN Allocation Zone Group", '');
            OnBeforeGetZoneInventory(SalesLine, ZoneFilter_L, InventoryQuantity_L, IsHandled);
            if not IsHandled then
                InventoryQuantity_L := InventoryQtyWhsEntry(SalesLine."No.",
                                                            ZoneFilter_L,
                                                            SalesLine."Location Code",
                                                            SalesLine."Variant Code");
        end;

        WhseShpmtLine_LT.Reset();
        WhseShpmtLine_LT.SetCurrentKey("Item No.", "Variant Code", "Location Code");

        WhseShpmtLine_LT.SetRange("Location Code", SalesLine."Location Code");
        WhseShpmtLine_LT.SetRange("Item No.", SalesLine."No.");
        WhseShpmtLine_LT.SetRange("Variant Code", SalesLine."Variant Code");
        OnAfterFilterWhseShpmtLineVariants(SalesLine, WhseShpmtLine_LT);
        WhseShpmtLine_LT.CalcSums("Qty. Outstanding (Base)");

        PickingProposalLine_LT.Reset();
        PickingProposalLine_LT.SetCurrentKey("Item No.", "Variant Code", "Location Code", Finished, "To Delete");
        PickingProposalLine_LT.SetRange("Location Code", SalesLine."Location Code");
        PickingProposalLine_LT.SetRange("Item No.", SalesLine."No.");
        PickingProposalLine_LT.SetRange("Variant Code", SalesLine."Variant Code");
        PickingProposalLine_LT.SetRange(Finished, false);
        PickingProposalLine_LT.SetRange("To Delete", false);
        OnAfterFilterPickingProposalLine(SalesLine, PickingProposalLine_LT);
        PickingProposalLine_LT.CalcSums(Quantity);

        QuantityAvailable_L :=
          InventoryQuantity_L - WhseShpmtLine_LT."Qty. Outstanding (Base)" - PickingProposalLine_LT.Quantity;

        if QuantityAvailable_L <= 0 then
            exit(0)
        else
            exit(QuantityAvailable_L);

    end;

    /// <summary>
    /// Fill Item Picking Statistic temporary buffer with unique items or item/colour combinations from picking proposal
    /// </summary>
    /// <param name="TempBETFNItemVariantStatsBuf">Temporary buffer to fill with statistics</param>
    /// <param name="PickingProposalHeader">Header of the picking proposal</param>
    /// <param name="IncludeColour_P">If true, includes colour in grouping; if false, groups only by item</param>
    procedure FillItemPickingStatistic(var TempBETFNItemVariantStatsBuf: Record "BET FN Pick Statistics Buf" temporary; PickingProposalHeader: Record "BET FN Picking Proposal Header"; IncludeColour_P: Boolean)
    var
        PickingProposalLine: Record "BET FN Picking Proposal Line";
        PickingProposalLineCalc: Record "BET FN Picking Proposal Line";
        DialogMgt: Codeunit "BET FN Dialog Mgt";
        ColourCode: Code[35];
        FillingStatisticsLbl: Label 'Filling item statistics...';
        FillingItemColourStatisticsLbl: Label 'Filling item colour statistics...';
    begin
        TempBETFNItemVariantStatsBuf.Reset();
        TempBETFNItemVariantStatsBuf.DeleteAll();

        Clear(DialogMgt);
        if IncludeColour_P then
            DialogMgt.OpenDialog(100, FillingItemColourStatisticsLbl)
        else
            DialogMgt.OpenDialog(100, FillingStatisticsLbl);

        PickingProposalLine.Reset();
        if IncludeColour_P then
            PickingProposalLine.SetCurrentKey("Document No.", "Item No.", "Colour Code")
        else
            PickingProposalLine.SetCurrentKey("Document No.", "Item No.");
        PickingProposalLine.SetRange("Document No.", PickingProposalHeader."No.");
        if PickingProposalLine.FindSet() then
            repeat
                if IncludeColour_P then
                    ColourCode := PickingProposalLine."Colour Code"
                else
                    ColourCode := '';

                if not TempBETFNItemVariantStatsBuf.Get(PickingProposalLine."Item No.", ColourCode, PickingProposalLine."Size Run Code", PickingProposalLine."Document No.") then begin
                    TempBETFNItemVariantStatsBuf.Init();
                    TempBETFNItemVariantStatsBuf."Document No." := PickingProposalLine."Document No.";
                    TempBETFNItemVariantStatsBuf."Item No." := PickingProposalLine."Item No.";
                    TempBETFNItemVariantStatsBuf."Colour Code" := ColourCode;
                    TempBETFNItemVariantStatsBuf."Size Run Code" := PickingProposalLine."Size Run Code";
                    TempBETFNItemVariantStatsBuf."Threshold Value" := PickingProposalHeader."Threshold Value";

                    // Calculate sums directly from Picking Proposal Lines
                    PickingProposalLineCalc.Reset();
                    PickingProposalLineCalc.SetRange("Document No.", PickingProposalHeader."No.");
                    PickingProposalLineCalc.SetRange("Item No.", PickingProposalLine."Item No.");
                    PickingProposalLineCalc.SetRange("Size Run Code", PickingProposalLine."Size Run Code");
                    if ColourCode <> '' then
                        PickingProposalLineCalc.SetRange("Colour Code", ColourCode);

                    if PickingProposalLineCalc.FindSet() then
                        repeat
                            TempBETFNItemVariantStatsBuf."Qty. Order" += PickingProposalLineCalc."Source Quantity";
                            TempBETFNItemVariantStatsBuf."Qty. Whse. Shipment" += PickingProposalLineCalc."Outst. Qty. in Whse. Shipment";
                            TempBETFNItemVariantStatsBuf."Qty. Allocated" += PickingProposalLineCalc.Quantity;
                            TempBETFNItemVariantStatsBuf."Qty. Not Allocated" += PickingProposalLineCalc."Qty. not allocated";
                            if PickingProposalLineCalc."Delivery Accuracy Item/Colour" = 100 then
                                TempBETFNItemVariantStatsBuf."Qty. Allocate 100%" += PickingProposalLineCalc.Quantity;
                            if PickingProposalLineCalc."Delivery Accuracy Item/Colour" >= PickingProposalHeader."Threshold Value" then
                                TempBETFNItemVariantStatsBuf."Qty. Allocate Threshold Value" += PickingProposalLineCalc.Quantity;
                        until PickingProposalLineCalc.Next() = 0;

                    TempBETFNItemVariantStatsBuf.Insert();
                end;
                DialogMgt.UpdateDialog(0);
            until PickingProposalLine.Next() = 0;

        DialogMgt.CloseDialog();
    end;

    /// <summary>
    /// Calculate Delivery Accuracy per Item/Colour/Size Run
    /// </summary>
    /// <param name="PickingProposalLine_PT">Picking proposal line used as the calculation basis.</param>
    local procedure CalculateDeliveryAccuracyItemColour(PickingProposalLine_PT: Record "BET FN Picking Proposal Line")
    var
        PickingProposalLine_LT: Record "BET FN Picking Proposal Line";
        PickingProposalHeader_LT: Record "BET FN Picking Proposal Header";
        DeliveryAccuracyItemColour_L: Decimal;
    begin
        PickingProposalLine_LT.Reset();
        PickingProposalLine_LT.SetRange("Document No.", PickingProposalLine_PT."Document No.");
        PickingProposalLine_LT.SetRange("Source Type", PickingProposalLine_PT."Source Type");
        PickingProposalLine_LT.SetRange("Source Subtype", PickingProposalLine_PT."Source Subtype");
        PickingProposalLine_LT.SetRange("Source No.", PickingProposalLine_PT."Source No.");
        PickingProposalLine_LT.SetRange("Source Document", PickingProposalLine_PT."Source Document");
        PickingProposalLine_LT.SetRange("Ship-to Code", PickingProposalLine_PT."Ship-to Code");
        PickingProposalLine_LT.SetRange("Item No.", PickingProposalLine_PT."Item No.");
        PickingProposalLine_LT.SetRange("Colour Code", PickingProposalLine_PT."Colour Code");
        PickingProposalLine_LT.SetRange("Size Run Code", PickingProposalLine_PT."Size Run Code");
        if PickingProposalHeader_LT.Get(PickingProposalLine_PT."Document No.") and PickingProposalHeader_LT."Split by Shipment Date" then
            PickingProposalLine_LT.SetRange("Shipment Date", PickingProposalLine_PT."Shipment Date");
        if PickingProposalLine_LT.IsEmpty() then
            exit;

        PickingProposalLine_LT.CalcSums("Source Quantity", Quantity);
        if PickingProposalLine_LT."Source Quantity" <> 0 then
            DeliveryAccuracyItemColour_L := PickingProposalLine_LT.Quantity * 100 / PickingProposalLine_LT."Source Quantity";
        PickingProposalLine_LT.ModifyAll("Delivery Accuracy Item/Colour", DeliveryAccuracyItemColour_L);
    end;

    /// <summary>
    /// Calculate Delivery Accuracy and No. of Colours for Preselection
    /// </summary>
    /// <param name="PickingProposalPreselection_PT">Picking proposal preselection line to update.</param>
    /// <param name="BETFNPickingProposalHeader">Picking proposal header that owns the preselection line.</param>
    local procedure CalculateDeliveryAccuracy(var PickingProposalPreselection_PT: Record "BET FN Picking Proposal Presel"; BETFNPickingProposalHeader: Record "BET FN Picking Proposal Header")
    var

        PickingProposalLine_LT: Record "BET FN Picking Proposal Line";
        PickingProposalLine2_LT: Record "BET FN Picking Proposal Line";
        TempPickStatisticsBuf: Record "BET FN Pick Statistics Buf" temporary;
    begin
        PickingProposalLine_LT.Reset();
        PickingProposalLine_LT.SetRange("Document No.", PickingProposalPreselection_PT."Document No.");
        PickingProposalLine_LT.SetRange("Source No.", PickingProposalPreselection_PT."No.");
        PickingProposalLine_LT.SetRange("Ship-to Code", PickingProposalPreselection_PT."Ship-to Code");
        if BETFNPickingProposalHeader."Split by Shipment Date" then
            PickingProposalLine_LT.SetRange("Shipment Date", PickingProposalPreselection_PT."Shipment Date");
        if PickingProposalLine_LT.IsEmpty() then
            exit;

        PickingProposalLine_LT.FindSet(true);
        repeat
            if not TempPickStatisticsBuf.Get(PickingProposalLine_LT."Item No.", PickingProposalLine_LT."Colour Code", PickingProposalLine_LT."Size Run Code", PickingProposalLine_LT."Document No.") then begin
                CalculateDeliveryAccuracyItemColour(PickingProposalLine_LT);
                PickingProposalLine2_LT.Get(PickingProposalLine_LT."Document No.", PickingProposalLine_LT."Line No.");
                TempPickStatisticsBuf.Init();
                TempPickStatisticsBuf."Item No." := PickingProposalLine2_LT."Item No.";
                TempPickStatisticsBuf."Colour Code" := PickingProposalLine2_LT."Colour Code";
                TempPickStatisticsBuf."Size Run Code" := PickingProposalLine2_LT."Size Run Code";
                TempPickStatisticsBuf."Document No." := PickingProposalLine2_LT."Document No.";
                TempPickStatisticsBuf."Temp. Quantity" := PickingProposalLine2_LT."Delivery Accuracy Item/Colour";
                TempPickStatisticsBuf.Insert();
            end;
        until PickingProposalLine_LT.Next() = 0;


        TempPickStatisticsBuf.Reset();
        PickingProposalPreselection_PT."No. of Colours" := TempPickStatisticsBuf.Count();

        TempPickStatisticsBuf.SetRange("Temp. Quantity", 100); //100%
        PickingProposalPreselection_PT."No. of Colours 100 %" := TempPickStatisticsBuf.Count();

        TempPickStatisticsBuf.SetFilter("Temp. Quantity", '>=%1', BETFNPickingProposalHeader."Threshold Value");
        PickingProposalPreselection_PT."No. of Colours Threshold Value" := TempPickStatisticsBuf.Count();
        PickingProposalPreselection_PT.Modify();
    end;

    /// <summary>
    /// Update Delivery Accuracy for all preselection lines per Header
    /// </summary>
    /// <param name="PickingProposalHeader_PT">Picking proposal header for which delivery accuracy is recalculated.</param>
    procedure UpdateDeliveryAccuracyPerHeader(PickingProposalHeader_PT: Record "BET FN Picking Proposal Header")
    var
        PickingProposalPreselection_LT: Record "BET FN Picking Proposal Presel";
    begin
        PickingProposalPreselection_LT.Reset();
        PickingProposalPreselection_LT.SetCurrentKey("Document No.", "Line Type", "Sell-to Customer No.", "Fixed Shipment Date", "Ship-to Code");
        PickingProposalPreselection_LT.SetRange("Document No.", PickingProposalHeader_PT."No.");
        PickingProposalPreselection_LT.SetRange("Line Type", PickingProposalPreselection_LT."Line Type"::"Sales Order");
        PickingProposalPreselection_LT.SetRange(Allocated, true);
        PickingProposalPreselection_LT.SetRange("Block Allocation", false);
        PickingProposalPreselection_LT.SetFilter("Allocable Quantity", '>%1', 0);

        if PickingProposalPreselection_LT.FindSet() then
            repeat
                CalculateDeliveryAccuracy(PickingProposalPreselection_LT, PickingProposalHeader_PT);
            until PickingProposalPreselection_LT.Next() = 0;
    end;

    /// <summary>
    /// Releases all warehouse shipments that are created for the picking proposal header
    /// </summary>
    /// <param name="BETFNPickingProposalHeader">Picking proposal header whose warehouse shipments should be released.</param>
    internal procedure ReleaseCreatedWarehouseShipments(BETFNPickingProposalHeader: Record "BET FN Picking Proposal Header")
    var
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        BETFNWhseShipBatch: Codeunit "BET FN Whse. Ship Batch";
    begin
        Clear(BETFNWhseShipBatch);
        WarehouseShipmentHeader.Reset();
        WarehouseShipmentHeader.SetRange("BET FN Allocation Document No", BETFNPickingProposalHeader."No.");
        WarehouseShipmentHeader.SetRange(Status, WarehouseShipmentHeader.Status::Open);
        Commit(); // We have to commit the previous transactions before releasing the shipments, by using Codeunit.Run
        if WarehouseShipmentHeader.FindSet(false) then
            repeat
                BETFNWhseShipBatch.SetWarehouseShipmentHeader(WarehouseShipmentHeader);
                if not BETFNWhseShipBatch.Run() then
                    BETFNWhseShipBatch.CreateErrorList(WarehouseShipmentHeader."No.", GetLastErrorText());
            until WarehouseShipmentHeader.Next() = 0;
        BETFNWhseShipBatch.BuildBatchReleaseErrorsMessage();
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreatePreselectionOrderOnBeforePickingPropPreselectionInsert(var BETFNPickingProposalPresel: Record "BET FN Picking Proposal Presel"; var SalesHeader: Record "Sales Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePreselection(var PickingProposalPresFilter_PT: Record "BET FN Picking Prpsl Pres Fltr"; var PickingProposalHeader_PT: Record "BET FN Picking Proposal Header"; CalledFromSingleOrder_P: Boolean; OrdersWithItemNo_P: Code[200]; OrdersWithItemNo2_P: Code[200]; OrdersItemCat_P: Code[200]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFilterWhseShpmtLineSource(var SalesLine: Record "Sales Line"; var WarehouseShipmentLine: Record "Warehouse Shipment Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFilterValueEntry(var SalesLine: Record "Sales Line"; var ValueEntry: Record "Value Entry")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetZoneInventory(var SalesLine: Record "Sales Line"; ZoneFilter: Text[250]; var InventoryQuantity: Decimal; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFilterWhseShpmtLineVariants(var SalesLine: Record "Sales Line"; var WarehouseShipmentLine: Record "Warehouse Shipment Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFilterPickingProposalLine(var SalesLine: Record "Sales Line"; var BETFNPickingProposalLine: Record "BET FN Picking Proposal Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure SetNewFunctionMaxQuantity(var NewFunctionMaxQuantity: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFilterWhseShipmentHeader(var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; var SalesLine: Record "Sales Line"; SalesHeader: Record "Sales Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertPickingProposalLine(var BETFNPickingProposalLine: Record "BET FN Picking Proposal Line"; BETFNPickingProposalHeader: Record "BET FN Picking Proposal Header"; var SalesLine: Record "Sales Line"; SalesHeader: Record "Sales Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyWhseShpmtHeader(var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; var SalesLine: Record "Sales Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyWhseShpmtLine(var WarehouseShipmentLine: Record "Warehouse Shipment Line"; WarehouseShipmentHeader: Record "Warehouse Shipment Header"; var SalesLine: Record "Sales Line"; var PickingProposalLine: Record "BET FN Picking Proposal Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFilterQueryPickingProposal(var BETFNPickingProposal: Query "BET FN Picking Proposal"; var BETFNPickingPrpslPresFltr: Record "BET FN Picking Prpsl Pres Fltr")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFilterQueryPickingProposalItem(var BETFNPickingProposal: Query "BET FN Picking Proposal"; var BETFNPickingPrpslPresFltr: Record "BET FN Picking Prpsl Pres Fltr"; var BETFNPickgPrpslItemPresel: Record "BET FN Pickg Prpsl Item Presel")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyPickingProposalPreselDet(var BETFNPickgPrpslPreselDtl: Record "BET FN Pickg Prpsl Presel Dtl"; var SalesLine: Record "Sales Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertPickingProposalPreselection(var BETFNPickingProposalPresel: Record "BET FN Picking Proposal Presel"; SalesHeader: Record "Sales Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyPickingProposalPreselection(var BETFNPickingProposalPresel: Record "BET FN Picking Proposal Presel"; SalesHeader: Record "Sales Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeStartWithQuerry(var BETFNPickingProposalHeader: Record "BET FN Picking Proposal Header"; var BETFNPickingPrpslPresFltr: Record "BET FN Picking Prpsl Pres Fltr"; var TempBETFNPickingPropQtyBuf: Record "BET FN Picking Prop Qty Buf" temporary; var NextLineNo: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterQuantityRequired(var SalesLine_PT: Record "Sales Line"; var QuantityRequired_L: Decimal)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCalcAvailability(var SalesLine_PT: Record "Sales Line"; var WarehouseShipmentLine: Record "Warehouse Shipment Line"; var QuantityRequired_L: Decimal; var IsHandled: Boolean; var ResultQuantity: Decimal)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCalcGetQuantity(var SalesLine_PT: Record "Sales Line"; var WarehouseShipmentLine: Record "Warehouse Shipment Line"; var PickingProposalLine: Record "BET FN Picking Proposal Line"; var InventoryQuantity: Decimal; var QuantityRequired: Decimal; var IsHandled: Boolean; var ResultQuantity: Decimal)
    begin

    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeStartPickProposalFromSingleOrder(var SalesHeader: Record "Sales Header"; var ShowWhseShipments: Boolean; var ReleaseWhseShipments_P: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterStartCreateWhsShpWithPresel(var BETFNPickingProposalHeader: Record "BET FN Picking Proposal Header"; var TempWhsShipHeaderCreated: Record "Warehouse Shipment Header" temporary; var TempCustomerCreated: Record Customer temporary)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeReQtyToAllocate(var SalesLine: Record "Sales Line"; var QuantityToShip: Decimal; var DecimalBuffer: Decimal; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforePickingProposalPreselection(var BETFNPickingProposalPresel: Record "BET FN Picking Proposal Presel"; var BETFNPickingProposalPresel2: Record "BET FN Picking Proposal Presel"; BETFNPickingProposalHeader: Record "BET FN Picking Proposal Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateWhseShipments(var PickingProposalHeader: Record "BET FN Picking Proposal Header"; var CreatedWhseShpmtHeader: Record "Warehouse Shipment Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterPreSelection(var PickingProposalHeader: Record "BET FN Picking Proposal Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFindPickPropPreselection_CreatePreselectionOrder(PickingProposalHeader: Record "BET FN Picking Proposal Header"; var PickingProposalPreselection: Record "BET FN Picking Proposal Presel")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFindPickPropPreselection_StartAllocationWithPreselect(PickingProposalHeader: Record "BET FN Picking Proposal Header"; var PickingProposalPreselection: Record "BET FN Picking Proposal Presel")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterModifyPickPropPreselection_StartAllocationWithPreselect(PickingProposalHeader: Record "BET FN Picking Proposal Header"; var PickingProposalPreselection: Record "BET FN Picking Proposal Presel")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCallAllocationProposalAll(var BETFNPickingProposalHeader: Record "BET FN Picking Proposal Header"; var PickingProposalPreselection: Record "BET FN Picking Proposal Presel"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCallAllocationProposalAll(var BETFNPickingProposalHeader: Record "BET FN Picking Proposal Header"; var PickingProposalPreselection: Record "BET FN Picking Proposal Presel")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCallCreateWhseShipmentAll(var BETFNPickingProposalHeader: Record "BET FN Picking Proposal Header"; var PickingProposalPreselection: Record "BET FN Picking Proposal Presel"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCallCreateWhseShipmentAll(var BETFNPickingProposalHeader: Record "BET FN Picking Proposal Header"; var PickingProposalPreselection: Record "BET FN Picking Proposal Presel")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertPickPropHeader_PickProposalFromSingleOrder(SalesHeader: Record "Sales Header"; var PickingProposalHeader: Record "BET FN Picking Proposal Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnFilterOrderAmountElseCase_PreSelection(var PickingProposalHeader_PT: Record "BET FN Picking Proposal Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreatePreselectionElseCase_PreSelection(var PickingProposalHeader_PT: Record "BET FN Picking Proposal Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateWhseShipmentsOnBeforeFindPickPropLines(var PickingProposalLine_LT: Record "BET FN Picking Proposal Line"; var PickingProposalHeader_PT: Record "BET FN Picking Proposal Header"; PickingProposalAggregation_PT: Record "BET FN Picking Proposal Agg")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFindWhseShipmentHeader(PickingProposalLine_LT: Record "BET FN Picking Proposal Line"; PickingProposalHeader_PT: Record "BET FN Picking Proposal Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyCreatedWhseShpmtHeader(var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; PickingProposalHeader_PT: Record "BET FN Picking Proposal Header"; PickingProposalLine_LT: Record "BET FN Picking Proposal Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFilterSalesLineFromPresel(var SalesLine: Record "Sales Line"; PickingProposalPreselection: Record "BET FN Picking Proposal Presel")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterFilterPickingProposalLineFromPresel(var PickingProposalLine: Record "BET FN Picking Proposal Line"; PickingProposalPreselection: Record "BET FN Picking Proposal Presel")
    begin
    end;
}
