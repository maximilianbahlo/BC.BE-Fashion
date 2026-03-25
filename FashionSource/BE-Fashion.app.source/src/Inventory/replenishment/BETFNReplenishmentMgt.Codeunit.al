/// <summary>
/// [replenishment]
/// Modules: 
/// </summary>
codeunit 5079327 "BET FN Replenishment Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN Colours Assigned" = rm,
                      tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Keep In Stock Qties" = r,
                      tabledata "BET FN Location Group" = r,
                      tabledata "BET FN NOS Correction Factor" = rd,
                      tabledata "BET FN NOS Sales Ent To Rplnsh" = rmi,
                      tabledata "BET FN Replenishment Header" = rm,
                      tabledata "BET FN Replenishment Line" = rmid,
                      tabledata "BET FN Replenishment Locations" = rd,
                      tabledata "BET FN Sizes Assigned" = r,
                      tabledata "Customer" = r,
                      tabledata "Item" = r,
                      tabledata "Item Ledger Entry" = r,
                      tabledata "Item Variant" = r,
                      tabledata "Location" = r,
                      tabledata "Purchase Header" = rim,
                      tabledata "Purchase Line" = rmi,
                      tabledata "Sales Header" = rmi,
                      tabledata "Sales Line" = rmi,
                      tabledata "Transfer Header" = rim,
                      tabledata "Transfer Line" = rmi,
                      tabledata "Value Entry" = r;

    trigger OnRun()
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        NOSSalesEntryToReplenish_LT: Record "BET FN NOS Sales Ent To Rplnsh";
        ReplenishmentLineDummy_LT: Record "BET FN Replenishment Line";
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
        Dialog_LC: Codeunit "BET FN Dialog Mgt";
        InitSalesLbl: Label 'Init Sales';
    begin
        //Initialize entries to replenish from Item Ledger Entries
        ColoursAssigned_LT.Reset();
        ColoursAssigned_LT.SetRange("Restocking by", ColoursAssigned_LT."Restocking by"::Sales);
        if ColoursAssigned_LT.Find('-') then begin
            Dialog_LC.OpenDialog(ColoursAssigned_LT.Count(), InitSalesLbl);
            repeat
                Dialog_LC.UpdateDialog(1);
                ItemLedgerEntry_LT.Reset();
                ItemLedgerEntry_LT.SetCurrentKey("Item No.", "Location Code", "Variant Code");
                ItemLedgerEntry_LT.SetRange("Entry Type", ItemLedgerEntry_LT."Entry Type"::Sale);
                ItemLedgerEntry_LT.SetRange("Item No.", ColoursAssigned_LT."Item No.");
                ItemLedgerEntry_LT.SetRange("BET FN Colour", ColoursAssigned_LT."Colour Code");
                if ItemLedgerEntry_LT.Find('-') then
                    repeat
                        NOSSalesEntryToReplenish_LT.Reset();
                        NOSSalesEntryToReplenish_LT.SetCurrentKey("Item Ledger Entry No.");
                        NOSSalesEntryToReplenish_LT.SetRange("Item Ledger Entry No.", ItemLedgerEntry_LT."Entry No.");

                        if NOSSalesEntryToReplenish_LT.IsEmpty() then
                            InsertSalesQtyToReplenish(true, ItemLedgerEntry_LT, ReplenishmentLineDummy_LT);
                    until ItemLedgerEntry_LT.Next() = 0;
            until ColoursAssigned_LT.Next() = 0;
            Dialog_LC.CloseDialog();
        end;
    end;

    procedure InitProcessing(ReplenishmentHeader_PT: Record "BET FN Replenishment Header"; AskConfirm_P: Boolean)
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        TempInvQtyReplenishmentLocBuffer_LTT: Record "BET FN NOS Sales Ent To Rplnsh" temporary;
        ReplenishmentLine_LT: Record "BET FN Replenishment Line";
        TempReplenishmentLineBuffer_LTT: Record "BET FN Replenishment Line" temporary;
        Location: Record Location;
        TransitLocation_LT: Record Location;
        ReplenishmentFromLocation: Record Location;
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        IsHandled: Boolean;
        AvailQty_L: Decimal;
        CorrFactor_L: Decimal;
        InventoryQty_L: Decimal;
        InventoryQtyReplFromLoc_L: Decimal;
        KeepinStockQtySurcharge_L: Decimal;
        PurchaseOrderQty_L: Decimal;
        Qty_L: Decimal;
        QtyInReplacment_L: Decimal;
        QtyInTransit_L: Decimal;
        QtyNotReplLastDoc_L: Decimal;
        QtyTransferOrder_L: Decimal;
        SalesLineQty: Decimal;
        CalculateReplacementProposalQst: Label 'Would you like to calculate the replacement proposal?';
        CalculateValuesLbl: Label 'Calculate Values';
        CompanyName_L: Text;
        ConsiderAvailability: Boolean;
    begin
        IsHandled := false;
        OnBeforeInitProcessing(ReplenishmentHeader_PT, AskConfirm_P, IsHandled);
        if IsHandled then
            exit;

        ReplenishmentHeader_PT.TestField("Documents Created", false);

        IsHandled := false;
        OnBeforeCheckIfLinesExists(ReplenishmentHeader_PT, IsHandled);
        if not IsHandled then
            ReplenishmentHeader_PT.CheckIfLinesExists(ReplenishmentHeader_PT, true);

        if AskConfirm_P then
            if not ConfirmManagement.GetResponse(CalculateReplacementProposalQst, false) then
                exit;

        if ReplenishmentHeader_PT."Type of Replenishment" = ReplenishmentHeader_PT."Type of Replenishment"::"Create Purchase Order" then begin
            ReplenishmentHeader_PT.TestField("Order Date");
            ReplenishmentHeader_PT.TestField("Expected Receipt Date Order");
            ReplenishmentHeader_PT.TestField("Create Type of Purchase Order");
        end;

        //fill temporary table with necessary values and then loop through the table according to the ranking to calculate the values
        IsHandled := false;

        OnBeforeCalcReplenishmentBuffer(ReplenishmentHeader_PT, TempReplenishmentLineBuffer_LTT, IsHandled);

        if not IsHandled then
            CalcReplenishmentBuffer(ReplenishmentHeader_PT, TempReplenishmentLineBuffer_LTT, ColoursAssigned_LT);

        //Calculate values -> tmp. buffer sorted by ranking of locations --> necessary for replenishment from location and if inventory is not sufficient!
        TempReplenishmentLineBuffer_LTT.Reset();
        TempReplenishmentLineBuffer_LTT.SetCurrentKey("Item No.", Colour, "Size Run", "Size Sequence", Size, "Ranking Location", "Location Code");
        if TempReplenishmentLineBuffer_LTT.Find('-') then begin
            DialogMgt_LC.OpenDialog(TempReplenishmentLineBuffer_LTT.Count(), CalculateValuesLbl);
            repeat
                DialogMgt_LC.UpdateDialog(20);
                Clear(InventoryQty_L);
                Clear(QtyInTransit_L);
                Clear(QtyTransferOrder_L);
                Clear(SalesLineQty);
                Clear(PurchaseOrderQty_L);
                Clear(InventoryQtyReplFromLoc_L);
                Clear(QtyInReplacment_L);
                Clear(AvailQty_L);
                Clear(CorrFactor_L);
                Clear(KeepinStockQtySurcharge_L);
                Clear(QtyNotReplLastDoc_L);
                Clear(Qty_L);


                case TempReplenishmentLineBuffer_LTT."Restocking by" of
                    TempReplenishmentLineBuffer_LTT."Restocking by"::"Keep in Stock Quantities":
                        begin
                            IsHandled := false;

                            OnBeforeCalcValuesReplByKSQ(ReplenishmentHeader_PT, TempReplenishmentLineBuffer_LTT, InventoryQty_L, QtyInTransit_L, QtyTransferOrder_L, SalesLineQty, PurchaseOrderQty_L, CorrFactor_L, KeepinStockQtySurcharge_L, QtyNotReplLastDoc_L, IsHandled);

                            if not IsHandled then begin
                                //Phys. Inventory for Replenishment Location
                                Location.Get(TempReplenishmentLineBuffer_LTT."Location Code");
                                if Location."BET FN Attached To Company" <> '' then
                                    CompanyName_L := Location."BET FN Attached To Company"
                                else
                                    CompanyName_L := CompanyName();

                                ConsiderAvailability := ReplenishmentHeader_PT."Consider Availability" and Location."BET FN Main Warehouse";

                                InventoryQty_L := GetInventoryQtyEx(TempReplenishmentLineBuffer_LTT."Item No.",
                                                                  TempReplenishmentLineBuffer_LTT."Variant Code",
                                                                  TempReplenishmentLineBuffer_LTT."Location Code",
                                                                  CompanyName_L,
                                                                  ConsiderAvailability);

                                TempReplenishmentLineBuffer_LTT."Inventory Quantity" := InventoryQty_L;

                                if InventoryQty_L < 0 then
                                    InventoryQty_L := 0;

                                //Phys. Inventory In-Transit for Replenishment Location
                                TransitLocation_LT.Get(TempReplenishmentLineBuffer_LTT."Location Code");
                                if TransitLocation_LT."BET FN Allocated Transtloc" <> '' then begin
                                    if TransitLocation_LT."BET FN Attached To Company" <> '' then
                                        CompanyName_L := TransitLocation_LT."BET FN Attached To Company"
                                    else
                                        CompanyName_L := CompanyName();

                                    ConsiderAvailability := ReplenishmentHeader_PT."Consider Availability" and TransitLocation_LT."BET FN Main Warehouse";

                                    QtyInTransit_L := GetInventoryQtyEx(TempReplenishmentLineBuffer_LTT."Item No.",
                                                                      TempReplenishmentLineBuffer_LTT."Variant Code",
                                                                      TransitLocation_LT."BET FN Allocated Transtloc",
                                                                      CompanyName_L,
                                                                      ConsiderAvailability);

                                    TempReplenishmentLineBuffer_LTT."Quantity in Transit Location" := QtyInTransit_L;

                                    if QtyInTransit_L < 0 then
                                        QtyInTransit_L := 0;
                                end;

                                //Transfer Order Qty. for Replenishment Location
                                QtyTransferOrder_L := GetQtyTransferOrder(TempReplenishmentLineBuffer_LTT."Item No.",
                                                                          TempReplenishmentLineBuffer_LTT."Variant Code",
                                                                          TempReplenishmentLineBuffer_LTT."Location Code");
                                TempReplenishmentLineBuffer_LTT."Quantity in Transfer Order" := QtyTransferOrder_L;

                                // Sales Order Qty. for Transfer and Shadow Customer
                                SalesLineQty := CalcSalesOrderQtyForTransferCust(TempReplenishmentLineBuffer_LTT);
                                TempReplenishmentLineBuffer_LTT."Sales Quantity" := SalesLineQty;


                                //Purch. Order Qty. for Replenishment Location
                                PurchaseOrderQty_L := GetPurchOrderQty(ReplenishmentHeader_PT,
                                                                       TempReplenishmentLineBuffer_LTT."Item No.",
                                                                       TempReplenishmentLineBuffer_LTT."Variant Code",
                                                                       TempReplenishmentLineBuffer_LTT."Location Code");
                                TempReplenishmentLineBuffer_LTT."Purchase Order Quantity" := PurchaseOrderQty_L;


                                //Correction Factor
                                CorrFactor_L := GetCorrectionFactor(TempReplenishmentLineBuffer_LTT."Item No.",
                                                                    TempReplenishmentLineBuffer_LTT.Colour,
                                                                    TempReplenishmentLineBuffer_LTT."Location Code");
                                if (CorrFactor_L <> 1) and (CorrFactor_L <> 0) then
                                    KeepinStockQtySurcharge_L := Round((TempReplenishmentLineBuffer_LTT."Keep in Stock / Sales Quantity" * CorrFactor_L) -
                                                                        TempReplenishmentLineBuffer_LTT."Keep in Stock / Sales Quantity", 1);
                                TempReplenishmentLineBuffer_LTT."Correction Factor" := CorrFactor_L;
                            end;
                        end;

                    TempReplenishmentLineBuffer_LTT."Restocking by"::Sales:
                        begin
                            IsHandled := false;

                            OnBeforeCalcValuesReplBySales(ReplenishmentHeader_PT, TempReplenishmentLineBuffer_LTT, InventoryQty_L, QtyInTransit_L, QtyTransferOrder_L, SalesLineQty, PurchaseOrderQty_L, CorrFactor_L, KeepinStockQtySurcharge_L, QtyNotReplLastDoc_L, IsHandled);

                            if not IsHandled then begin
                                //Get Qty. not replenished from last document
                                QtyNotReplLastDoc_L := GetQtyNotReplLastDoc(TempReplenishmentLineBuffer_LTT,
                                                                            TempReplenishmentLineBuffer_LTT."Item No.",
                                                                            TempReplenishmentLineBuffer_LTT."Variant Code",
                                                                            TempReplenishmentLineBuffer_LTT."Location Code");

                                TempReplenishmentLineBuffer_LTT."Qty. Not repl. from Last Doc." := QtyNotReplLastDoc_L;
                                TempReplenishmentLineBuffer_LTT."Keep in Stock / Sales Quantity" := TempReplenishmentLineBuffer_LTT."Keep in Stock / Sales Quantity" +
                                                                                                TempReplenishmentLineBuffer_LTT."Qty. Not repl. from Last Doc.";
                            end;
                        end;

                    else
                        OnCalcValuesRepl(ReplenishmentHeader_PT, TempReplenishmentLineBuffer_LTT, InventoryQty_L, QtyInTransit_L, QtyTransferOrder_L, SalesLineQty, PurchaseOrderQty_L, CorrFactor_L, KeepinStockQtySurcharge_L, QtyNotReplLastDoc_L);
                end;

                case ReplenishmentHeader_PT."Type of Replenishment" of
                    ReplenishmentHeader_PT."Type of Replenishment"::"From Location":
                        begin
                            ConsiderAvailability := false;

                            if ReplenishmentHeader_PT."Consider Availability" then begin
                                ReplenishmentFromLocation.Reset();
                                ReplenishmentFromLocation.SetRange("Code", TempReplenishmentLineBuffer_LTT."Replenishment from Location");
                                ReplenishmentFromLocation.SetLoadFields("BET FN Main Warehouse");
                                ReplenishmentFromLocation.FindFirst();   // must exist

                                ConsiderAvailability := ReplenishmentFromLocation."BET FN Main Warehouse";
                            end;

                            //Phys. Inventory for Replenishment From Location
                            InventoryQtyReplFromLoc_L := GetInvQtyReplenishmentLocationEx(TempInvQtyReplenishmentLocBuffer_LTT,
                                                                                        TempReplenishmentLineBuffer_LTT."Item No.",
                                                                                        TempReplenishmentLineBuffer_LTT."Variant Code",
                                                                                        TempReplenishmentLineBuffer_LTT."Replenishment from Location",
                                                                                        TempReplenishmentLineBuffer_LTT."Line No.",
                                                                                        ConsiderAvailability);

                            TempReplenishmentLineBuffer_LTT."Intentory Qty. Repl. Loc." := InventoryQtyReplFromLoc_L;

                            // Get Qty. already in Replenishment Documents
                            QtyInReplacment_L := GetQtyInReplenishmentDocument(ReplenishmentHeader_PT,
                                                                               TempReplenishmentLineBuffer_LTT."Item No.",
                                                                               TempReplenishmentLineBuffer_LTT."Variant Code",
                                                                               TempReplenishmentLineBuffer_LTT."Replenishment from Location");

                            //Calculate available quantity
                            AvailQty_L := InventoryQtyReplFromLoc_L - QtyInReplacment_L;
                            OnAfterCalcAvailableQty_ReplFromLocation(ReplenishmentHeader_PT, TempReplenishmentLineBuffer_LTT, AvailQty_L);
                        end;
                end;


                // calculate actual requirement quantity             
                case TempReplenishmentLineBuffer_LTT."Restocking by" of
                    TempReplenishmentLineBuffer_LTT."Restocking by"::"Keep in Stock Quantities":
                        begin
                            IsHandled := false;

                            OnBeforeCalcQtyReplByKSQ(TempReplenishmentLineBuffer_LTT, Qty_L, InventoryQty_L, QtyInTransit_L, QtyTransferOrder_L, SalesLineQty, PurchaseOrderQty_L, KeepinStockQtySurcharge_L, QtyNotReplLastDoc_L, IsHandled);

                            if not IsHandled then
                                Qty_L := TempReplenishmentLineBuffer_LTT."Keep in Stock / Sales Quantity" + KeepinStockQtySurcharge_L - InventoryQty_L - QtyInTransit_L - QtyTransferOrder_L - SalesLineQty - PurchaseOrderQty_L;
                        end;

                    TempReplenishmentLineBuffer_LTT."Restocking by"::Sales:
                        begin
                            IsHandled := false;

                            OnBeforeCalcQtyReplBySales(TempReplenishmentLineBuffer_LTT, Qty_L, InventoryQty_L, QtyInTransit_L, QtyTransferOrder_L, SalesLineQty, PurchaseOrderQty_L, KeepinStockQtySurcharge_L, QtyNotReplLastDoc_L, IsHandled);

                            if not IsHandled then
                                Qty_L := TempReplenishmentLineBuffer_LTT."Keep in Stock / Sales Quantity" + KeepinStockQtySurcharge_L;
                        end;

                    else
                        OnCalcQtyRepl(TempReplenishmentLineBuffer_LTT, Qty_L, InventoryQty_L, QtyInTransit_L, QtyTransferOrder_L, SalesLineQty, PurchaseOrderQty_L, KeepinStockQtySurcharge_L, QtyNotReplLastDoc_L);
                end;

                //Handling Unit
                if TempReplenishmentLineBuffer_LTT."NOS Pick Quantity" > 0 then
                    Qty_L := Round(Qty_L / TempReplenishmentLineBuffer_LTT."NOS Pick Quantity", 1, '>') * TempReplenishmentLineBuffer_LTT."NOS Pick Quantity";

                case ReplenishmentHeader_PT."Type of Replenishment" of
                    ReplenishmentHeader_PT."Type of Replenishment"::"Create Purchase Order":
                        AvailQty_L := Qty_L;
                end;

                if Qty_L > 0 then begin
                    if AvailQty_L >= 0 then begin
                        if Qty_L > AvailQty_L then begin
                            TempReplenishmentLineBuffer_LTT."Quantity not possible to repl." := Qty_L - AvailQty_L;
                            Qty_L := AvailQty_L;
                        end;
                    end else begin
                        TempReplenishmentLineBuffer_LTT."Quantity not possible to repl." := Qty_L;
                        Qty_L := 0;
                    end;

                    //Recognize the NOS Order Limit Quantity
                    if ((TempReplenishmentLineBuffer_LTT."NOS Order Limit Quantity" > 0) and (Qty_L >= TempReplenishmentLineBuffer_LTT."NOS Order Limit Quantity")) or
                       (TempReplenishmentLineBuffer_LTT."NOS Order Limit Quantity" = 0)
                    then begin
                        TempReplenishmentLineBuffer_LTT.Quantity := Qty_L;
                        TempReplenishmentLineBuffer_LTT."Source Quantity" := TempReplenishmentLineBuffer_LTT.Quantity;
                        TempReplenishmentLineBuffer_LTT."Qty. Surcharge Corr.Fact." := KeepinStockQtySurcharge_L;

                        ReplenishmentLine_LT.Init();
                        ReplenishmentLine_LT.TransferFields(TempReplenishmentLineBuffer_LTT);
                        this.OnInitBeforeInsertReplenishmentLineBuffer(ReplenishmentHeader_PT, TempReplenishmentLineBuffer_LTT, ReplenishmentLine_LT);
                        ReplenishmentLine_LT.Insert();
                    end else
                        TempReplenishmentLineBuffer_LTT.Delete(true);
                end;
            until TempReplenishmentLineBuffer_LTT.Next() = 0;
            DialogMgt_LC.CloseDialog();
        end;
    end;

    procedure CalcReplenishmentBuffer(ReplenishmentHeader_PT: Record "BET FN Replenishment Header"; var ReplenishmentLineBuffer_PT: Record "BET FN Replenishment Line"; var ColoursAssigned_PT: Record "BET FN Colours Assigned")
    var
        KeepInStockQuantities_LT: Record "BET FN Keep In Stock Qties";
        LocationGroup_LT: Record "BET FN Location Group";
        NOSSalesEntryToReplenish_LT: Record "BET FN NOS Sales Ent To Rplnsh";
        ReplenishmentLocations_LT: Record "BET FN Replenishment Locations";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        FeatureKey: Codeunit "Feature Key Facade";
        IsHandled: Boolean;
        LocationFilter_L: Text;
        NextLineNo_L: Integer;
        GetItemColoursAndLocationsLbl: Label 'Get item colours and locations';
    begin
        LocationFilter_L := '';

        if ReplenishmentHeader_PT."Location Group Filter" <> '' then
            LocationFilter_L := LocationGroup_LT.GetLocationFilter(ReplenishmentHeader_PT."Location Group Filter", '');

        if ReplenishmentHeader_PT."Location Filter" <> '' then
            LocationFilter_L := ReplenishmentHeader_PT."Location Filter";

        ReplenishmentLocations_LT.Reset();
        ReplenishmentLocations_LT.SetCurrentKey("Starting Date");
        ReplenishmentLocations_LT.SetFilter("Starting Date", '..%1|%2', WorkDate(), 0D);
        ReplenishmentLocations_LT.SetFilter("Ending Date", '%1..|%2', WorkDate(), 0D);
        ReplenishmentLocations_LT.SetFilter("Location Code", LocationFilter_L);

        IsHandled := false;
        OnBeforeAssignColors_CalcReplenishmentBuffer(ReplenishmentHeader_PT, ReplenishmentLineBuffer_PT, ColoursAssigned_PT, IsHandled);
        if not IsHandled then begin
            if FeatureKey.IsFeatureEnabled(Enum::"Feature Key"::"BET FN Use Active For Replenishment") then
                ColoursAssigned_PT.SetRange("Active For Replenishment", true)
            else
                ColoursAssigned_PT.SetRange(NOS, true);
            if ReplenishmentHeader_PT."Item No. Filter" <> '' then
                ColoursAssigned_PT.SetRange("Item No.", ReplenishmentHeader_PT."Item No. Filter");
            if ReplenishmentHeader_PT."Colour Filter" <> '' then
                ColoursAssigned_PT.SetRange("Colour Code", ReplenishmentHeader_PT."Colour Filter");
            ColoursAssigned_PT.SetFilter("Restocking by", '<>%1', ColoursAssigned_PT."Restocking by"::" ");
            ColoursAssigned_PT.SetFilter("NOS Starting Date", '..%1|%2', WorkDate(), 0D);
            ColoursAssigned_PT.SetFilter("NOS Ending Date", '%1..|%2', WorkDate(), 0D);
        end;
        if ColoursAssigned_PT.Find('-') then begin
            DialogMgt_LC.OpenDialog(ColoursAssigned_PT.Count(), GetItemColoursAndLocationsLbl);
            repeat
                DialogMgt_LC.UpdateDialog(10);
                if ReplenishmentLocations_LT.Find('-') then
                    repeat
                        IsHandled := false;

                        OnBeforeHandleColoursAssigned_CalcReplenishmentBuffer(ReplenishmentHeader_PT, ColoursAssigned_PT, ReplenishmentLocations_LT, ReplenishmentLineBuffer_PT, NextLineNo_L, IsHandled);

                        if not IsHandled then
                            case ColoursAssigned_PT."Restocking by" of

                                //Keep in Stock Quantities
                                ColoursAssigned_PT."Restocking by"::"Keep in Stock Quantities":
                                    begin
                                        KeepInStockQuantities_LT.Reset();
                                        KeepInStockQuantities_LT.SetCurrentKey("Item No.", Colour, "Location Code");
                                        KeepInStockQuantities_LT.SetRange("Item No.", ColoursAssigned_PT."Item No.");
                                        KeepInStockQuantities_LT.SetRange(Colour, ColoursAssigned_PT."Colour Code");
                                        KeepInStockQuantities_LT.SetRange("Location Code", ReplenishmentLocations_LT."Location Code");
                                        KeepInStockQuantities_LT.SetFilter("Keep in Stock Quantity", '>%1', 0);
                                        KeepInStockQuantities_LT.SetFilter("Starting Date", '..%1|%2', WorkDate(), 0D);
                                        KeepInStockQuantities_LT.SetFilter("Ending Date", '%1..|%2', WorkDate(), 0D);
                                        if not KeepInStockQuantities_LT.IsEmpty() then begin
                                            KeepInStockQuantities_LT.Find('-');
                                            repeat
                                                NextLineNo_L := NextLineNo_L + 10000;
                                                CreateReplenishmentBufferLine(ReplenishmentHeader_PT,
                                                                              ReplenishmentLineBuffer_PT,
                                                                              KeepInStockQuantities_LT."Item No.",
                                                                              KeepInStockQuantities_LT."Variant Code",
                                                                              ReplenishmentLocations_LT."Location Code",
                                                                              KeepInStockQuantities_LT."Keep in Stock Quantity",
                                                                              ColoursAssigned_PT."Restocking by",
                                                                              NextLineNo_L);

                                            until KeepInStockQuantities_LT.Next() = 0;
                                        end;
                                    end;
                                //Sales
                                ColoursAssigned_PT."Restocking by"::Sales:
                                    begin
                                        ReplenishmentHeader_PT.TestField("Turnover Time Calc. Formula");

                                        NOSSalesEntryToReplenish_LT.Reset();
                                        NOSSalesEntryToReplenish_LT.SetCurrentKey("Posting Date", "Location Code", "Item No.", Colour);
                                        NOSSalesEntryToReplenish_LT.SetFilter("Posting Date", '%1..%2',
                                                                  CalcDate(ReplenishmentHeader_PT."Turnover Time Calc. Formula", WorkDate()), WorkDate());
                                        NOSSalesEntryToReplenish_LT.SetRange("Entry Type", NOSSalesEntryToReplenish_LT."Entry Type"::Sale);
                                        NOSSalesEntryToReplenish_LT.SetRange("Item No.", ColoursAssigned_PT."Item No.");
                                        NOSSalesEntryToReplenish_LT.SetRange(Colour, ColoursAssigned_PT."Colour Code");
                                        NOSSalesEntryToReplenish_LT.SetRange("Location Code", ReplenishmentLocations_LT."Location Code");
                                        NOSSalesEntryToReplenish_LT.SetRange("In Replenishment No.", '');
                                        if not NOSSalesEntryToReplenish_LT.IsEmpty() then begin
                                            NOSSalesEntryToReplenish_LT.FindSet(true);
                                            repeat
                                                NextLineNo_L := NextLineNo_L + 10000;
                                                CreateReplenishmentBufferLine(ReplenishmentHeader_PT,
                                                                              ReplenishmentLineBuffer_PT,
                                                                              NOSSalesEntryToReplenish_LT."Item No.",
                                                                              NOSSalesEntryToReplenish_LT."Variant Code",
                                                                              ReplenishmentLocations_LT."Location Code",
                                                                              NOSSalesEntryToReplenish_LT.Quantity,
                                                                              ColoursAssigned_PT."Restocking by",
                                                                              NextLineNo_L);

                                                NOSSalesEntryToReplenish_LT."In Replenishment No." := ReplenishmentLineBuffer_PT."Document No.";
                                                NOSSalesEntryToReplenish_LT."In Replenishment Line No." := ReplenishmentLineBuffer_PT."Line No.";
                                                NOSSalesEntryToReplenish_LT.Modify();
                                            until NOSSalesEntryToReplenish_LT.Next() = 0;
                                        end;
                                    end;
                            end;
                    until ReplenishmentLocations_LT.Next() = 0;
            until ColoursAssigned_PT.Next() = 0;
            DialogMgt_LC.CloseDialog();
        end;
    end;

#pragma warning disable AA0150
    procedure CreateReplenishmentBufferLine(ReplenishmentHeader_PT: Record "BET FN Replenishment Header"; var ReplenishmentLineBuffer_PT: Record "BET FN Replenishment Line"; ItemNo_P: Code[20]; VariantCode_P: Code[10]; Location_P: Code[10]; Qty_P: Decimal; ReplenishBy_P: Enum "BET FN Replenishment By"; var NextLineNo_P: Integer)
#pragma warning restore AA0150
    var
        SizesAssigned_LT: Record "BET FN Sizes Assigned";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        Location_LT: Record Location;
        CreateNewLine_L: Boolean;
        IsHandled: Boolean;
    begin
        IsHandled := false;
        CreateNewLine_L := false;

        OnBeforeSetCreateNewLine_CreateReplenishmentBufferLine(ReplenishmentHeader_PT, ReplenishmentLineBuffer_PT, ItemNo_P, VariantCode_P, Location_P, Qty_P, ReplenishBy_P, CreateNewLine_L, IsHandled);

        if not IsHandled then
            if ReplenishBy_P = ReplenishBy_P::Sales then begin
                ReplenishmentLineBuffer_PT.Reset();
                ReplenishmentLineBuffer_PT.SetRange("Document No.", ReplenishmentHeader_PT."No.");
                ReplenishmentLineBuffer_PT.SetRange("Item No.", ItemNo_P);
                ReplenishmentLineBuffer_PT.SetRange("Variant Code", VariantCode_P);
                ReplenishmentLineBuffer_PT.SetRange("Location Code", Location_P);
                if ReplenishmentLineBuffer_PT.Find('-') then begin
                    ReplenishmentLineBuffer_PT."Keep in Stock / Sales Quantity" := ReplenishmentLineBuffer_PT."Keep in Stock / Sales Quantity" + Qty_P;
                    ReplenishmentLineBuffer_PT.Modify();
                end else
                    CreateNewLine_L := true;
            end else
                CreateNewLine_L := true;

        if CreateNewLine_L then begin
            ItemVariant_LT.Get(ItemNo_P, VariantCode_P);
            SizesAssigned_LT.Get(ItemVariant_LT."BET FN Size Run", ItemVariant_LT."BET FN Size");
            Location_LT.Get(Location_P);
            if ReplenishmentHeader_PT."Type of Replenishment" = ReplenishmentHeader_PT."Type of Replenishment"::"From Location" then
                Location_LT.TestField("BET FN Replenishment From Loc");

            Item_LT.Get(ItemNo_P);

            ReplenishmentLineBuffer_PT.Init();
            ReplenishmentLineBuffer_PT."Document No." := ReplenishmentHeader_PT."No.";
            ReplenishmentLineBuffer_PT."Line No." := NextLineNo_P;
            ReplenishmentLineBuffer_PT."Item No." := ItemNo_P;
            ReplenishmentLineBuffer_PT."Item No. 2" := Item_LT."No. 2";
            ReplenishmentLineBuffer_PT."Size Run" := ItemVariant_LT."BET FN Size Run";
            ReplenishmentLineBuffer_PT.Size := ItemVariant_LT."BET FN Size";
            ReplenishmentLineBuffer_PT.Colour := ItemVariant_LT."BET FN Colour";
            ReplenishmentLineBuffer_PT."Item Description" := Item_LT.Description;
            if ItemVariant_LT."BET FN NOS Order Limit Qty" <> 0 then
                ReplenishmentLineBuffer_PT."NOS Order Limit Quantity" := ItemVariant_LT."BET FN NOS Order Limit Qty"
            else
                ReplenishmentLineBuffer_PT."NOS Order Limit Quantity" := Item_LT."BET FN NOS Order Limit Qty";
            ReplenishmentLineBuffer_PT."NOS Pick Quantity" := Item_LT."BET FN NOS Pick Quantity";
            ReplenishmentLineBuffer_PT."Location Code" := Location_P;
            ReplenishmentLineBuffer_PT."Variant Code" := VariantCode_P;
            ReplenishmentLineBuffer_PT."Size Sequence" := SizesAssigned_LT.Sequence;
            ReplenishmentLineBuffer_PT."Replenishment from Location" := Location_LT."BET FN Replenishment From Loc";
            ReplenishmentLineBuffer_PT."Ranking Location" := Location_LT."BET FN Sequence For Distrn";
            ReplenishmentLineBuffer_PT."Restocking by" := ReplenishBy_P;
            ReplenishmentLineBuffer_PT."Keep in Stock / Sales Quantity" := Qty_P;

            OnBeforeInsertReplenishmentLineBuffer(ReplenishmentHeader_PT, ReplenishmentLineBuffer_PT);
            ReplenishmentLineBuffer_PT.Insert(true);
        end;
    end;

    #region CalcValues

    [Obsolete('replaced by GetInventoryQtyEx', '25.2')]
    procedure GetInventoryQty(ItemNo_P: Code[20]; VariantCode_P: Code[10]; LocationCode_P: Code[10]; Company_P: Text): Decimal
    var
        ValueEntry_LT: Record "Value Entry";
    begin
        ValueEntry_LT.Reset();
        ValueEntry_LT.ChangeCompany(Company_P);
        ValueEntry_LT.SetCurrentKey("Item No.", "Variant Code", "BET FN Colour", "BET FN Size Run", "BET FN Size", "Item Ledger Entry Type", "Location Code");
        ValueEntry_LT.SetRange("Item No.", ItemNo_P);
        ValueEntry_LT.SetRange("Variant Code", VariantCode_P);
        ValueEntry_LT.SetRange("Location Code", LocationCode_P);
        ValueEntry_LT.CalcSums("Item Ledger Entry Quantity");
        exit(ValueEntry_LT."Item Ledger Entry Quantity");
    end;

    procedure GetInventoryQtyEx(ItemNo: Code[20]; VariantCode: Code[10]; LocationCode: Code[10]; Company: Text; ConsiderAvailability: Boolean): Decimal
    var
        ValueEntry: Record "Value Entry";
        ItemVariant: Record "Item Variant";
        BETFNAvailabilityCalcMgt: Codeunit "BET FN Availability Calc Mgt";
        IsHandled: Boolean;
        Result: Decimal;
    begin
        IsHandled := false;
        OnBeforeGetInventoryQtyEx(ItemNo, VariantCode, LocationCode, Company, ConsiderAvailability, IsHandled, Result);

        if IsHandled then
            exit(Result);

        if ConsiderAvailability then begin
            ItemVariant.Get(ItemNo, VariantCode);   // must exist
            exit(BETFNAvailabilityCalcMgt.GetVariantAvailability(ItemVariant, WorkDate(), LocationCode));
        end else begin
            ValueEntry.Reset();
            ValueEntry.ChangeCompany(Company);
            ValueEntry.SetCurrentKey("Item No.", "Location Code", "Item Ledger Entry Type", "Variant Code", "Posting Date");
            ValueEntry.SetRange("Item No.", ItemNo);
            ValueEntry.SetRange("Variant Code", VariantCode);
            ValueEntry.SetRange("Location Code", LocationCode);

            ValueEntry.CalcSums("Item Ledger Entry Quantity");

            exit(ValueEntry."Item Ledger Entry Quantity");
        end;
    end;

    procedure GetQtyTransferOrder(ItemNo_P: Code[20]; VariantCode_P: Code[10]; LocationCode_P: Code[10]): Decimal
    var
        TransferLine_LT: Record "Transfer Line";
        Location: Record Location;
        CompanyName_L: Text;
    begin

        Location.Get(LocationCode_P);
        if Location."BET FN Attached To Company" <> '' then
            CompanyName_L := Location."BET FN Attached To Company"
        else
            CompanyName_L := CompanyName();

        TransferLine_LT.Reset();
        if CompanyName_L <> CompanyName() then
            TransferLine_LT.ChangeCompany(CompanyName_L);
        TransferLine_LT.SetCurrentKey("Item No.", "Variant Code", "Transfer-to Code", "Derived From Line No.", "Shipment Date");
        TransferLine_LT.SetRange("Item No.", ItemNo_P);
        TransferLine_LT.SetRange("Variant Code", VariantCode_P);
        TransferLine_LT.SetFilter("Transfer-to Code", LocationCode_P);
        TransferLine_LT.SetRange("Derived From Line No.", 0);
        TransferLine_LT.CalcSums("Outstanding Quantity");
        exit(TransferLine_LT."Outstanding Quantity");
    end;

    procedure CalcSalesOrderQtyForTransferCust(BETFNReplenishmentLine: Record "BET FN Replenishment Line"): Decimal
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        Customer: Record Customer;
        Location: Record Location;
        SalesLine: Record "Sales Line";
        SalesOrderQtyForTransferCust: Decimal;
        IsHandled: Boolean;
    begin
        SalesOrderQtyForTransferCust := 0;
        IsHandled := false;
        this.OnBeforeCalcSalesOrderQtyForTransferCust(BETFNReplenishmentLine, SalesOrderQtyForTransferCust, IsHandled);
        if IsHandled then
            exit(SalesOrderQtyForTransferCust);

        BETFNFashionSetup.Get();
        BETFNFashionSetup.TestField("Sales Reorder Order Type");

        if not Location.Get(BETFNReplenishmentLine."Location Code") then
            exit;

        Customer.Reset();
        // Handle transfer for Consignment and Shadow Locations
        case true of
            Location."BET FN Consignment Location":
                Customer.SetRange("BET FN Transfer Cust Loc Code", BETFNReplenishmentLine."Location Code");
            Location."BET FN Shadow Location":
                Customer.SetRange("BET FN Shadow Location Code", BETFNReplenishmentLine."Location Code");
            else
                exit;
        end;
        this.OnBeforeFindTransferCustomer_CalcSalesOrderQtyForTransferCust(Customer, BETFNReplenishmentLine);

        if not Customer.Find('-') then
            exit;

        if not (Customer.Next() = 0) then
            exit;

        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesLine."Document Type"::Order);
        SalesLine.SetRange("Sell-to Customer No.", Customer."No.");
        SalesLine.SetRange(Type, SalesLine.Type::Item);
        SalesLine.SetRange("No.", BETFNReplenishmentLine."Item No.");
        SalesLine.SetRange("Variant Code", BETFNReplenishmentLine."Variant Code");
        SalesLine.SetRange("BET FN Order Type Variable", BETFNFashionSetup."Sales Reorder Order Type");
        OnBeforeCalcOutstQty_CalcSalesOrderQtyForTransferCust(SalesLine, BETFNReplenishmentLine, Location, Customer);
        if not SalesLine.IsEmpty() then
            SalesLine.CalcSums("Outstanding Quantity");
        exit(SalesLine."Outstanding Quantity");
    end;

    procedure GetPurchOrderQty(ReplenishmentHeader_PT: Record "BET FN Replenishment Header"; ItemNo_P: Code[20]; VariantCode_P: Code[10]; LocationCode_P: Code[10]): Decimal
    var
        PurchLine_LT: Record "Purchase Line";
        Location: Record Location;
        CompanyName_L: Text;
        IsHandled: Boolean;
    begin
        IsHandled := false;
        this.OnBeforeGetPurchOrderQty(ReplenishmentHeader_PT, ItemNo_P, VariantCode_P, LocationCode_P, PurchLine_LT, IsHandled);
        if IsHandled then
            exit(PurchLine_LT."Outstanding Quantity");

        if (ReplenishmentHeader_PT."Order Time Calc. Formula" = '') then
            exit(0);

        Location.Get(LocationCode_P);
        if Location."BET FN Attached To Company" <> '' then
            CompanyName_L := Location."BET FN Attached To Company"
        else
            CompanyName_L := CompanyName();

        PurchLine_LT.Reset();
        if CompanyName_L <> CompanyName() then
            PurchLine_LT.ChangeCompany(CompanyName_L);
        PurchLine_LT.SetCurrentKey("No.", "Variant Code", "Document Type", Type, "Location Code", "Expected Receipt Date");
        PurchLine_LT.SetRange("Document Type", PurchLine_LT."Document Type"::Order);
        PurchLine_LT.SetRange(Type, PurchLine_LT.Type::Item);
        PurchLine_LT.SetRange("No.", ItemNo_P);
        PurchLine_LT.SetRange("Variant Code", VariantCode_P);
        PurchLine_LT.SetFilter("Expected Receipt Date", '..%1', CalcDate(ReplenishmentHeader_PT."Order Time Calc. Formula", WorkDate()));
        PurchLine_LT.SetRange("Location Code", LocationCode_P);
        PurchLine_LT.CalcSums("Outstanding Quantity");
        exit(PurchLine_LT."Outstanding Quantity");
    end;

    [Obsolete('replaced by GetInvQtyReplenishmentLocationEx', '25.2')]
    procedure GetInvQtyReplenishmentLocation(var InvQtyReplacmentLocBuffer_PT: Record "BET FN NOS Sales Ent To Rplnsh"; ItemNo_P: Code[20]; VariantCode_P: Code[10]; LocationCode_P: Code[10]; EntryNo_P: Integer): Decimal
    begin
        InvQtyReplacmentLocBuffer_PT.Reset();
        InvQtyReplacmentLocBuffer_PT.SetRange("Item No.", ItemNo_P);
        InvQtyReplacmentLocBuffer_PT.SetRange("Variant Code", VariantCode_P);
        InvQtyReplacmentLocBuffer_PT.SetRange("Location Code", LocationCode_P);
        if InvQtyReplacmentLocBuffer_PT.FindFirst() then
            exit(InvQtyReplacmentLocBuffer_PT.Quantity);

        InvQtyReplacmentLocBuffer_PT.Init();
        InvQtyReplacmentLocBuffer_PT."Entry No." := EntryNo_P;
        InvQtyReplacmentLocBuffer_PT."Item No." := ItemNo_P;
        InvQtyReplacmentLocBuffer_PT."Variant Code" := VariantCode_P;
        InvQtyReplacmentLocBuffer_PT."Location Code" := LocationCode_P;
        InvQtyReplacmentLocBuffer_PT.Quantity := GetInventoryQtyEx(ItemNo_P, VariantCode_P, LocationCode_P, CompanyName(), false);
        InvQtyReplacmentLocBuffer_PT.Insert();

        exit(InvQtyReplacmentLocBuffer_PT.Quantity);
    end;

    procedure GetInvQtyReplenishmentLocationEx(var TempBETFNNOSSalesEntToRplnsh: Record "BET FN NOS Sales Ent To Rplnsh" temporary; ItemNo: Code[20]; VariantCode: Code[10]; LocationCode: Code[10]; EntryNo: Integer; ConsiderAvailability: Boolean): Decimal
    begin
        TempBETFNNOSSalesEntToRplnsh.Reset();
        TempBETFNNOSSalesEntToRplnsh.SetRange("Item No.", ItemNo);
        TempBETFNNOSSalesEntToRplnsh.SetRange("Variant Code", VariantCode);
        TempBETFNNOSSalesEntToRplnsh.SetRange("Location Code", LocationCode);

        if TempBETFNNOSSalesEntToRplnsh.FindFirst() then
            exit(TempBETFNNOSSalesEntToRplnsh.Quantity);

        TempBETFNNOSSalesEntToRplnsh.Init();
        TempBETFNNOSSalesEntToRplnsh."Entry No." := EntryNo;
        TempBETFNNOSSalesEntToRplnsh."Item No." := ItemNo;
        TempBETFNNOSSalesEntToRplnsh."Variant Code" := VariantCode;
        TempBETFNNOSSalesEntToRplnsh."Location Code" := LocationCode;
        TempBETFNNOSSalesEntToRplnsh.Quantity := GetInventoryQtyEx(ItemNo, VariantCode, LocationCode, CompanyName(), ConsiderAvailability);
        TempBETFNNOSSalesEntToRplnsh.Insert();

        exit(TempBETFNNOSSalesEntToRplnsh.Quantity);
    end;

    procedure GetQtyInReplenishmentDocument(ReplenishmentHeader_PT: Record "BET FN Replenishment Header"; ItemNo_P: Code[20]; VariantCode_P: Code[10]; Location_P: Code[10]): Decimal
    var
        ReplenishmentLine_LT: Record "BET FN Replenishment Line";
    begin
        //Menge Artikelvariante die bereits im Beleg auf gleichen Nachsortierlagerort ist ermitteln (vom Bestand abziehen)
        ReplenishmentLine_LT.Reset();
        ReplenishmentLine_LT.SetCurrentKey("Document No.", "Item No.", "Variant Code", "Location Code", "Document Created", "Replenishment from Location");
        ReplenishmentLine_LT.SetRange("Document No.", ReplenishmentHeader_PT."No.");
        ReplenishmentLine_LT.SetRange("Item No.", ItemNo_P);
        ReplenishmentLine_LT.SetRange("Variant Code", VariantCode_P);
        ReplenishmentLine_LT.SetRange("Document Created", false);
        ReplenishmentLine_LT.SetRange("Replenishment from Location", Location_P);
        ReplenishmentLine_LT.CalcSums(Quantity);

        exit(ReplenishmentLine_LT.Quantity);
    end;

    procedure GetCorrectionFactor(ItemNo_P: Code[20]; Colour_P: Code[35]; Location_P: Code[10]): Decimal
    var
        NOSCorrectionFactor_LT: Record "BET FN NOS Correction Factor";
        Item_LT: Record Item;
    begin

        //Suche MIT Lagerort
        NOSCorrectionFactor_LT.Reset();
        NOSCorrectionFactor_LT.SetRange("Item No.", ItemNo_P);
        NOSCorrectionFactor_LT.SetRange("Colour Code", Colour_P);
        NOSCorrectionFactor_LT.SetRange("Location Code", Location_P);
        NOSCorrectionFactor_LT.SetFilter("Starting Date", '..%1|%2', WorkDate(), 0D);
        NOSCorrectionFactor_LT.SetFilter("Ending Date", '%1..|%2', WorkDate(), 0D);
        if NOSCorrectionFactor_LT.FindFirst() then
            exit(NOSCorrectionFactor_LT."Correction Factor");


        NOSCorrectionFactor_LT.SetRange("Colour Code", '');
        if NOSCorrectionFactor_LT.FindFirst() then
            exit(NOSCorrectionFactor_LT."Correction Factor");

        Item_LT.Get(ItemNo_P);
        NOSCorrectionFactor_LT.SetRange("Item No.", '');
        NOSCorrectionFactor_LT.SetRange(Division, Item_LT."BET FN Division");
        NOSCorrectionFactor_LT.SetRange("Main Waregroup", Item_LT."BET FN Main Waregroup");
        NOSCorrectionFactor_LT.SetRange("Item Category Code", Item_LT."Item Category Code");
        if NOSCorrectionFactor_LT.FindFirst() then
            exit(NOSCorrectionFactor_LT."Correction Factor");

        NOSCorrectionFactor_LT.SetRange("Item Category Code", '');
        if NOSCorrectionFactor_LT.FindFirst() then
            exit(NOSCorrectionFactor_LT."Correction Factor");

        NOSCorrectionFactor_LT.SetRange("Main Waregroup", '');
        if NOSCorrectionFactor_LT.FindFirst() then
            exit(NOSCorrectionFactor_LT."Correction Factor");

        NOSCorrectionFactor_LT.SetRange(Division, '');
        if NOSCorrectionFactor_LT.FindFirst() then
            exit(NOSCorrectionFactor_LT."Correction Factor");

        //Suche OHNE Lagerort
        NOSCorrectionFactor_LT.SetRange("Location Code", '');
        NOSCorrectionFactor_LT.SetRange("Item No.", ItemNo_P);
        NOSCorrectionFactor_LT.SetRange("Colour Code", Colour_P);
        if NOSCorrectionFactor_LT.FindFirst() then
            exit(NOSCorrectionFactor_LT."Correction Factor");

        NOSCorrectionFactor_LT.SetRange("Colour Code", '');
        if NOSCorrectionFactor_LT.FindFirst() then
            exit(NOSCorrectionFactor_LT."Correction Factor");

        NOSCorrectionFactor_LT.SetRange("Item No.", '');
        NOSCorrectionFactor_LT.SetRange(Division, Item_LT."BET FN Division");
        NOSCorrectionFactor_LT.SetRange("Main Waregroup", Item_LT."BET FN Main Waregroup");
        NOSCorrectionFactor_LT.SetRange("Item Category Code", Item_LT."Item Category Code");
        if NOSCorrectionFactor_LT.FindFirst() then
            exit(NOSCorrectionFactor_LT."Correction Factor");

        NOSCorrectionFactor_LT.SetRange("Item Category Code", '');
        if NOSCorrectionFactor_LT.FindFirst() then
            exit(NOSCorrectionFactor_LT."Correction Factor");

        NOSCorrectionFactor_LT.SetRange("Main Waregroup", '');
        if NOSCorrectionFactor_LT.FindFirst() then
            exit(NOSCorrectionFactor_LT."Correction Factor");

        NOSCorrectionFactor_LT.SetRange(Division, '');
        if NOSCorrectionFactor_LT.FindFirst() then
            exit(NOSCorrectionFactor_LT."Correction Factor");
    end;

    procedure DeleteNOSCorrectionFactors(var ItemCategory_PT: Record "Item Category")
    var
        NOSCorrectionFactor_LT: Record "BET FN NOS Correction Factor";
    begin
        NOSCorrectionFactor_LT.Reset();
        NOSCorrectionFactor_LT.SetRange("Item Category Code", ItemCategory_PT.Code);
        if not NOSCorrectionFactor_LT.IsEmpty() then
            NOSCorrectionFactor_LT.DeleteAll();
    end;

    procedure GetQtyNotReplLastDoc(var ReplenishmentLine_PT: Record "BET FN Replenishment Line" temporary; ItemNo_P: Code[20]; VariantCode_P: Code[10]; LocationCode_P: Code[10]): Decimal
    var
        NOSSalesEntryToReplenish_LT: Record "BET FN NOS Sales Ent To Rplnsh";
    begin
        NOSSalesEntryToReplenish_LT.Reset();
        NOSSalesEntryToReplenish_LT.SetCurrentKey("Source Type", "Item No.", "Variant Code", "Location Code");
        NOSSalesEntryToReplenish_LT.SetRange("Source Type", NOSSalesEntryToReplenish_LT."Source Type"::Replenishment);
        NOSSalesEntryToReplenish_LT.SetRange("Item No.", ItemNo_P);
        NOSSalesEntryToReplenish_LT.SetRange("Variant Code", VariantCode_P);
        NOSSalesEntryToReplenish_LT.SetRange("Location Code", LocationCode_P);
        NOSSalesEntryToReplenish_LT.ReadIsolation(IsolationLevel::UpdLock);
        //nur wenn letzte Mengen nicht bereits in Beleg übernommen worden, diese Mengen berücksichtigen
        if NOSSalesEntryToReplenish_LT.FindLast() then
            if NOSSalesEntryToReplenish_LT."In Replenishment No." = '' then begin
                NOSSalesEntryToReplenish_LT."In Replenishment No." := ReplenishmentLine_PT."Document No.";
                NOSSalesEntryToReplenish_LT."In Replenishment Line No." := ReplenishmentLine_PT."Line No.";
                NOSSalesEntryToReplenish_LT.Modify();
                exit(NOSSalesEntryToReplenish_LT.Quantity);
            end;
    end;

    #endregion
    #region CreateDocuments

    procedure CreateDocuments(var ReplenishmentHeader_PT: Record "BET FN Replenishment Header"; AskConfirm_P: Boolean)
    var
        ReplenishmentLine_LT: Record "BET FN Replenishment Line";
        ItemLedgerEntryDummy_LT: Record "Item Ledger Entry";
        Location_LT: Record Location;
        PurchHeader_LT: Record "Purchase Header";
        TempPurchHeaderToRelease_LTT: Record "Purchase Header" temporary;
        SalesHeader: Record "Sales Header";
        TempSalesHeaderToRelease: Record "Sales Header" temporary;
        TempTransferHeaderToRelease_LTT: Record "Transfer Header" temporary;
        TransferHeader_LT: Record "Transfer Header";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        ConfirmManagement: Codeunit "Confirm Management";
        ReleasePurchOrder_LC: Codeunit "Release Purchase Document";
        ReleaseSalesDocument: Codeunit "Release Sales Document";
        ReleaseTransferDocument_LC: Codeunit "Release Transfer Document";
        IsHandled: Boolean;
        LocationIsDirectShipment_L: Boolean;
        CreateDocumentsLbl: Label 'Create Documents';
        CreateDocumentsQst: Label 'Would you like to create the documents?';
        NoReplenishmentLinesErr: Label 'Cannot create documents because no Replenishment Lines were found.';
    begin
        if ReplenishmentHeader_PT."Type of Replenishment" = ReplenishmentHeader_PT."Type of Replenishment"::"From Location" then
            if AskConfirm_P then
                if not ConfirmManagement.GetResponse(CreateDocumentsQst, false) then
                    exit;

        case ReplenishmentHeader_PT."Type of Replenishment" of
            ReplenishmentHeader_PT."Type of Replenishment"::"Create Purchase Order":
                begin
                    ReplenishmentHeader_PT.TestField("Create Type of Purchase Order");
                    ReplenishmentHeader_PT.TestField("Expected Receipt Date Order");
                    ReplenishmentHeader_PT.TestField("Order Date");
                end;
        end;

        ReplenishmentLine_LT.Reset();
        ReplenishmentLine_LT.SetRange("Document No.", ReplenishmentHeader_PT."No.");
        ReplenishmentLine_LT.SetRange("Document Created", false);
        ReplenishmentLine_LT.SetRange("Not to Replenish", false);
        if ReplenishmentLine_LT.FindSet(true) then begin
            DialogMgt_LC.OpenDialog(ReplenishmentLine_LT.Count(), CreateDocumentsLbl);
            repeat
                DialogMgt_LC.UpdateDialog(20);
                if ReplenishmentLine_LT.Quantity > 0 then begin
                    IsHandled := false;
                    this.OnCreateDocuments_BeforeCreateDocuments(ReplenishmentHeader_PT, ReplenishmentLine_LT, TempPurchHeaderToRelease_LTT, TempSalesHeaderToRelease, TempTransferHeaderToRelease_LTT, IsHandled);

                    if not IsHandled then
                        case ReplenishmentHeader_PT."Type of Replenishment" of
                            ReplenishmentHeader_PT."Type of Replenishment"::"Create Purchase Order":
                                begin
                                    //Bestellungen
                                    Location_LT.Get(ReplenishmentLine_LT."Location Code");
                                    LocationIsDirectShipment_L := Location_LT."BET FN Direct Shipment";
                                    if not LocationIsDirectShipment_L then
                                        ReplenishmentHeader_PT.TestField("Purch. Order to Location");

                                    this.CreatePurchHeader(ReplenishmentHeader_PT,
                                                            ReplenishmentLine_LT,
                                                            PurchHeader_LT,
                                                            LocationIsDirectShipment_L);

                                    if not TempPurchHeaderToRelease_LTT.Get(PurchHeader_LT."Document Type", PurchHeader_LT."No.") then begin
                                        TempPurchHeaderToRelease_LTT.Init();
                                        TempPurchHeaderToRelease_LTT."Document Type" := PurchHeader_LT."Document Type";
                                        TempPurchHeaderToRelease_LTT."No." := PurchHeader_LT."No.";
                                        TempPurchHeaderToRelease_LTT.Insert();
                                    end;
                                    CreatePurchLine(PurchHeader_LT, ReplenishmentLine_LT);
                                end;
                            ReplenishmentHeader_PT."Type of Replenishment"::"From Location":
                                begin
                                    Location_LT.Get(ReplenishmentLine_LT."Location Code");
                                    if Location_LT."BET FN Shadow Location" or Location_LT."BET FN Consignment Location" then begin
                                        //Aufträge
                                        this.CreateSalesHeader(ReplenishmentLine_LT, ReplenishmentHeader_PT, SalesHeader);
                                        if not TempSalesHeaderToRelease.Get(SalesHeader."Document Type", SalesHeader."No.") then begin
                                            TempSalesHeaderToRelease.Init();
                                            TempSalesHeaderToRelease."Document Type" := SalesHeader."Document Type";
                                            TempSalesHeaderToRelease."No." := SalesHeader."No.";
                                            TempSalesHeaderToRelease.Insert();
                                        end;
                                        CreateSalesLine(SalesHeader, ReplenishmentLine_LT);
                                    end
                                    else begin
                                        //Umlagerungsaufträge
                                        this.CreateTransferHeader(ReplenishmentLine_LT, ReplenishmentHeader_PT, TransferHeader_LT);
                                        if not TempTransferHeaderToRelease_LTT.Get(TransferHeader_LT."No.") then begin
                                            TempTransferHeaderToRelease_LTT.Init();
                                            TempTransferHeaderToRelease_LTT."No." := TransferHeader_LT."No.";
                                            TempTransferHeaderToRelease_LTT.Insert();
                                        end;
                                        this.CreateTransferLine(TransferHeader_LT, ReplenishmentLine_LT);
                                    end;
                                end;
                        end;
                end;

                ReplenishmentLine_LT."Document Created" := true;
                OnBeforeModifyReplenishmentLine(ReplenishmentLine_LT, SalesHeader, TransferHeader_LT);
                ReplenishmentLine_LT.Modify();
            until ReplenishmentLine_LT.Next() = 0;
            DialogMgt_LC.CloseDialog();
        end else
            Error(NoReplenishmentLinesErr);

        //nicht nachsortierte Mengen bei Art = Abverkauf speichern
        ReplenishmentLine_LT.Reset();
        ReplenishmentLine_LT.SetRange("Document No.", ReplenishmentHeader_PT."No.");
        ReplenishmentLine_LT.SetRange("Document Created", true);
        ReplenishmentLine_LT.SetRange("Restocking by", ReplenishmentLine_LT."Restocking by"::Sales);
        ReplenishmentLine_LT.SetFilter("Quantity not possible to repl.", '>%1', 0);
        if ReplenishmentLine_LT.Find('-') then
            repeat
                InsertSalesQtyToReplenish(false, ItemLedgerEntryDummy_LT, ReplenishmentLine_LT);
            until ReplenishmentLine_LT.Next() = 0;

        //Bestellungen freigeben
        IsHandled := false;
        OnBeforeReleasePurchHeaders_CreateDocuments(TempPurchHeaderToRelease_LTT, IsHandled);
        if not IsHandled then begin
            TempPurchHeaderToRelease_LTT.Reset();
            if TempPurchHeaderToRelease_LTT.FindSet() then
                repeat
                    PurchHeader_LT.Reset();
                    PurchHeader_LT.Get(TempPurchHeaderToRelease_LTT."Document Type", TempPurchHeaderToRelease_LTT."No.");
                    Clear(ReleasePurchOrder_LC);
                    ReleasePurchOrder_LC.PerformManualRelease(PurchHeader_LT);
                until TempPurchHeaderToRelease_LTT.Next() = 0;
        end;

        //Umlagerungsaufträge freigeben
        IsHandled := false;
        OnBeforeReleaseTransferHeaders_CreateDocuments(TempTransferHeaderToRelease_LTT, IsHandled);
        if not IsHandled then begin
            TempTransferHeaderToRelease_LTT.Reset();
            if TempTransferHeaderToRelease_LTT.FindSet() then
                repeat
                    TransferHeader_LT.Reset();
                    TransferHeader_LT.Get(TempTransferHeaderToRelease_LTT."No.");
                    Clear(ReleaseTransferDocument_LC);
                    ReleaseTransferDocument_LC.Run(TransferHeader_LT);
                until TempTransferHeaderToRelease_LTT.Next() = 0;
        end;

        //Aufträge freigeben
        IsHandled := false;
        OnBeforeReleaseSalesHeaders_CreateDocuments(TempSalesHeaderToRelease, IsHandled);
        if not IsHandled then begin
            TempSalesHeaderToRelease.Reset();
            if TempSalesHeaderToRelease.FindSet(false) then
                repeat
                    SalesHeader.Reset();
                    SalesHeader.Get(TempSalesHeaderToRelease."Document Type", TempSalesHeaderToRelease."No.");
                    Clear(ReleaseSalesDocument);
                    ReleaseSalesDocument.PerformManualRelease(SalesHeader);
                until TempSalesHeaderToRelease.Next() = 0;
        end;

        OnAfterReleaseDocuments_CreateDocuments(ReplenishmentHeader_PT);

        if ReplenishmentHeader_PT."Delete after Processing" then begin
            ReplenishmentLine_LT.Reset();
            ReplenishmentLine_LT.SetRange("Document No.", ReplenishmentHeader_PT."No.");
            if not ReplenishmentLine_LT.IsEmpty then
                ReplenishmentLine_LT.DeleteAll();
        end else begin
            ReplenishmentHeader_PT.Validate("Documents Created", true);
            ReplenishmentHeader_PT.Modify();
        end;
    end;

    procedure CreatePurchHeader(ReplenishmentHeader_PT: Record "BET FN Replenishment Header"; ReplenishmentLine_PT: Record "BET FN Replenishment Line"; var PurchHeader_PT: Record "Purchase Header"; LocationIsDirectShipment_P: Boolean)
    var
        Item_LT: Record Item;
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeCreatePurchHeaderEx(ReplenishmentHeader_PT, ReplenishmentLine_PT, PurchHeader_PT, LocationIsDirectShipment_P, IsHandled);

        if IsHandled then
            exit;

        Item_LT.Get(ReplenishmentLine_PT."Item No.");
        Item_LT.TestField("Vendor No.");

        PurchHeader_PT.Reset();
        PurchHeader_PT.SetCurrentKey("BET FN Replenishment No", "Buy-from Vendor No.", "Location Code", "Document Type");
        PurchHeader_PT.SetRange("Document Type", PurchHeader_PT."Document Type"::Order);
        PurchHeader_PT.SetRange("BET FN Replenishment No", ReplenishmentLine_PT."Document No.");
        PurchHeader_PT.SetRange("Buy-from Vendor No.", Item_LT."Vendor No.");
        if LocationIsDirectShipment_P then
            PurchHeader_PT.SetRange("Location Code", ReplenishmentLine_PT."Location Code")
        else
            PurchHeader_PT.SetRange("Location Code", ReplenishmentHeader_PT."Purch. Order to Location");
        if PurchHeader_PT.FindFirst() then
            exit;

        PurchHeader_PT.Init();
        PurchHeader_PT."Document Type" := PurchHeader_PT."Document Type"::Order;
        PurchHeader_PT."No." := '';

        OnBeforeInsertPurchaseHeader(ReplenishmentHeader_PT, ReplenishmentLine_PT, PurchHeader_PT, LocationIsDirectShipment_P);

        PurchHeader_PT.Insert(true);

        PurchHeader_PT.Validate("BET FN Order Type Variable", ReplenishmentHeader_PT."Create Type of Purchase Order");
        if ReplenishmentHeader_PT."Order Date" <> 0D then
            PurchHeader_PT.Validate("Order Date", ReplenishmentHeader_PT."Order Date");

        if ReplenishmentHeader_PT."Expected Receipt Date Order" <> 0D then
            PurchHeader_PT.Validate("Expected Receipt Date", ReplenishmentHeader_PT."Expected Receipt Date Order");


        PurchHeader_PT.Validate("Buy-from Vendor No.", Item_LT."Vendor No.");

        if LocationIsDirectShipment_P then
            PurchHeader_PT.Validate("Location Code", ReplenishmentLine_PT."Location Code")
        else
            PurchHeader_PT.Validate("Location Code", ReplenishmentHeader_PT."Purch. Order to Location");

        if ReplenishmentHeader_PT."Purchaser Code" <> '' then
            PurchHeader_PT."Purchaser Code" := ReplenishmentHeader_PT."Purchaser Code";

        PurchHeader_PT."BET FN Replenishment No" := ReplenishmentLine_PT."Document No.";
        PurchHeader_PT."BET FN NOS Order" := true;

        OnBeforeModifyPurchaseHeader(ReplenishmentHeader_PT, ReplenishmentLine_PT, PurchHeader_PT, LocationIsDirectShipment_P);

        PurchHeader_PT.Modify();

        OnAfterModifyPurchaseHeader(ReplenishmentHeader_PT, ReplenishmentLine_PT, PurchHeader_PT, LocationIsDirectShipment_P);
    end;

    procedure CreatePurchLine(PurchHeader_PT: Record "Purchase Header"; ReplenishmentLine_PT: Record "BET FN Replenishment Line")
    var
        PurchLine_LT: Record "Purchase Line";
        IsHandled: Boolean;
        NextLine_L: Integer;
    begin
        IsHandled := false;
        OnBeforeCreatePurchaseLine(PurchHeader_PT, ReplenishmentLine_PT, IsHandled);
        if IsHandled then
            exit;

        PurchLine_LT.Reset();
        PurchLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
        PurchLine_LT.SetRange("Document Type", PurchHeader_PT."Document Type");
        PurchLine_LT.SetRange("Document No.", PurchHeader_PT."No.");
        PurchLine_LT.SetRange(Type, PurchLine_LT.Type::Item);
        PurchLine_LT.SetRange("No.", ReplenishmentLine_PT."Item No.");
        PurchLine_LT.SetRange("Variant Code", ReplenishmentLine_PT."Variant Code");

        if not PurchLine_LT.FindSet(true) then begin
            PurchLine_LT.Reset();
            PurchLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
            PurchLine_LT.SetRange("Document Type", PurchHeader_PT."Document Type");
            PurchLine_LT.SetRange("Document No.", PurchHeader_PT."No.");
            if PurchLine_LT.FindLast() then
                NextLine_L := PurchLine_LT."Line No." + 10000
            else
                NextLine_L := 10000;

            PurchLine_LT.Init();
            PurchLine_LT."Document Type" := PurchHeader_PT."Document Type";
            PurchLine_LT."Document No." := PurchHeader_PT."No.";
            PurchLine_LT."Line No." := NextLine_L;

            OnBeforeInsertPurchaseLine(ReplenishmentLine_PT, PurchHeader_PT, PurchLine_LT);

            PurchLine_LT.Insert(true);

            PurchLine_LT.Validate(Type, PurchLine_LT.Type::Item);
            PurchLine_LT.Validate("No.", ReplenishmentLine_PT."Item No.");
            PurchLine_LT.Validate("Variant Code", ReplenishmentLine_PT."Variant Code");
            PurchLine_LT.Modify();
        end;
        PurchLine_LT.Validate(Quantity, PurchLine_LT.Quantity + ReplenishmentLine_PT.Quantity);

        OnBeforeModifyPurchaseLine(ReplenishmentLine_PT, PurchHeader_PT, PurchLine_LT);

        PurchLine_LT.Modify();

        OnAfterModifyPurchaseLine(ReplenishmentLine_PT, PurchHeader_PT, PurchLine_LT);
    end;

    procedure CreateTransferHeader(ReplenishmentLine_PT: Record "BET FN Replenishment Line"; ReplenishmentHeader_PT: Record "BET FN Replenishment Header"; var TransferHeader_PT: Record "Transfer Header")
    begin
        TransferHeader_PT.Reset();
        TransferHeader_PT.SetCurrentKey("BET FN Source No", "BET FN Source Subtype", "Transfer-from Code", "Transfer-to Code", Status);
        TransferHeader_PT.SetRange("BET FN Source Type", Database::"BET FN Replenishment Header");
        TransferHeader_PT.SetRange("BET FN Source No", ReplenishmentLine_PT."Document No.");
        // statt:
        //!!TransferHeader_PT.SetRange("From Replenishment Doc.-No.",ReplenishmentLine_PT."Document No.");

        TransferHeader_PT.SetRange("Transfer-from Code", ReplenishmentLine_PT."Replenishment from Location");
        TransferHeader_PT.SetRange("Transfer-to Code", ReplenishmentLine_PT."Location Code");
        if TransferHeader_PT.FindFirst() then
            exit;

        TransferHeader_PT.Init();
        TransferHeader_PT."No." := '';

        OnBeforeInsertTransferHeader(ReplenishmentHeader_PT, ReplenishmentLine_PT, TransferHeader_PT);

        TransferHeader_PT.Insert(true);

        TransferHeader_PT.Validate("Transfer-from Code", ReplenishmentLine_PT."Replenishment from Location");
        TransferHeader_PT.Validate("Transfer-to Code", ReplenishmentLine_PT."Location Code");
        TransferHeader_PT."BET FN Source Type" := Database::"BET FN Replenishment Header";
        TransferHeader_PT."BET FN Source No" := ReplenishmentLine_PT."Document No.";

        OnBeforeModifyTransferHeader(ReplenishmentHeader_PT, ReplenishmentLine_PT, TransferHeader_PT);

        TransferHeader_PT.Modify();

        OnAfterModifyTransferHeader(ReplenishmentHeader_PT, ReplenishmentLine_PT, TransferHeader_PT);
    end;

    procedure CreateTransferLine(TransferHeader_PT: Record "Transfer Header"; OrderProposalLine_PT: Record "BET FN Replenishment Line")
    var
        TransferLine_LT: Record "Transfer Line";
        NextLineNo_L: Integer;
    begin
        TransferLine_LT.Reset();
        TransferLine_LT.SetRange("Document No.", TransferHeader_PT."No.");
        if TransferLine_LT.FindLast() then
            NextLineNo_L := TransferLine_LT."Line No." + 10000
        else
            NextLineNo_L := 10000;

        TransferLine_LT.Init();
        TransferLine_LT."Document No." := TransferHeader_PT."No.";
        TransferLine_LT."Line No." := NextLineNo_L;

        OnBeforeInsertTransferLine(OrderProposalLine_PT, TransferHeader_PT, TransferLine_LT);

        TransferLine_LT.Insert(true);

        TransferLine_LT.Validate("Item No.", OrderProposalLine_PT."Item No.");
        TransferLine_LT.Validate("Variant Code", OrderProposalLine_PT."Variant Code");
        TransferLine_LT.Validate(Quantity, OrderProposalLine_PT.Quantity);
        TransferLine_LT.Validate("Qty. to Ship", OrderProposalLine_PT.Quantity);
        TransferLine_LT."BET FN From Rplnsht Doc No" := OrderProposalLine_PT."Document No.";

        OnBeforeModifyTransferLine(OrderProposalLine_PT, TransferHeader_PT, TransferLine_LT);

        TransferLine_LT.Modify();

        OnAfterModifyTransferLine(OrderProposalLine_PT, TransferHeader_PT, TransferLine_LT);
    end;

    /// <summary>
    /// Find or create a Sales Header for a Replenishment Line.
    /// </summary>
    /// <param name="BETFNReplenishmentLine">Record "BET FN Replenishment Line".</param>
    /// <param name="BETFNReplenishmentHeader">Record "BET FN Replenishment Header".</param>
    /// <param name="SalesHeader">The found or created Sales Header is returned.</param>
    procedure CreateSalesHeader(BETFNReplenishmentLine: Record "BET FN Replenishment Line"; BETFNReplenishmentHeader: Record "BET FN Replenishment Header"; var SalesHeader: Record "Sales Header")
    var
        Customer: Record Customer;
        NoCustomerErr: Label 'There is no Related Customer for location %1.', Comment = '%1: location code';
        customerFound: Boolean;
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeCreateSalesHeader(BETFNReplenishmentLine, BETFNReplenishmentHeader, SalesHeader, IsHandled);
        if IsHandled then
            exit;

        customerFound := false;
        //  Find or create a Sales Header with a Transfer Customer for a Replenishment Line.
        Customer.Reset();
        Customer.SetRange("BET FN Transfer Customer", true);
        Customer.SetRange("BET FN Transfer Cust Loc Code", BETFNReplenishmentLine."Location Code");
        if not Customer.IsEmpty() then begin
            this.CreateSalesHeaderTransferCustomer(BETFNReplenishmentLine, BETFNReplenishmentHeader, SalesHeader);
            customerFound := true;
            exit;
        end;

        //  Find or create a Sales Header with a Shadow Location Customer for a Replenishment Line.
        Customer.Reset();
        Customer.SetRange("BET FN Shadow Loc Customer", true);
        Customer.SetRange("BET FN Shadow Location Code", BETFNReplenishmentLine."Location Code");
        if Customer.Find('-') then begin
            this.CreateSalesHeaderShadowLocationCustomer(BETFNReplenishmentLine, BETFNReplenishmentHeader, Customer, SalesHeader);
            customerFound := true;
        end;
        if not customerFound then
            Error(NoCustomerErr, BETFNReplenishmentLine."Location Code");
    end;

    /// <summary>
    /// Find or create a Sales Header with a Shadow Location Customer for a Replenishment Line.
    /// </summary>
    /// <param name="BETFNReplenishmentLine">Record "BET FN Replenishment Line".</param>
    /// <param name="BETFNReplenishmentHeader">Record "BET FN Replenishment Header".</param>
    /// <param name="SalesHeader">The found or created Sales Header is returned.</param>
    procedure CreateSalesHeaderShadowLocationCustomer(BETFNReplenishmentLine: Record "BET FN Replenishment Line"; BETFNReplenishmentHeader: Record "BET FN Replenishment Header"; var Customer: Record Customer; var SalesHeader: Record "Sales Header")
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        IsHandled: Boolean;
        MultipleTransferCustomersErr: Label 'There are multiple Shadow Location Customers for location %1.', Comment = '%1: location code';
    begin
        BETFNFashionSetup.Get();
        BETFNFashionSetup.TestField("Sales Reorder Order Type");

        OnBeforeFindShadowLocationCustomer_CreateSalesHeaderShadowLocationCustomer(Customer, BETFNReplenishmentLine);

        if not (Customer.Next() = 0) then
            Error(MultipleTransferCustomersErr, BETFNReplenishmentLine."Location Code");

        IsHandled := false;
        OnBeforeCreateSalesOrder_CreateSalesHeaderShadowLocationCustomer(Customer, BETFNReplenishmentLine, SalesHeader, IsHandled);
        if not IsHandled then begin
            SalesHeader.Reset();
            SalesHeader.SetRange("Document Type", SalesHeader."Document Type"::Order);
            SalesHeader.SetRange("BET FN Source Type", Database::"BET FN Replenishment Header");
            SalesHeader.SetRange("BET FN Source No", BETFNReplenishmentHeader."No.");
            SalesHeader.SetRange("Sell-to Customer No.", Customer."No.");
            SalesHeader.SetRange("Location Code", BETFNReplenishmentLine."Replenishment from Location");

            if SalesHeader.FindFirst() then
                exit;

            SalesHeader.Init();
            SalesHeader."Document Type" := SalesHeader."Document Type"::Order;
            SalesHeader."No." := '';

            OnBeforeInsertSalesHeader(BETFNReplenishmentHeader, BETFNReplenishmentLine, SalesHeader);

            SalesHeader.Insert(true);

            SalesHeader.SetHideValidationDialog(true);

            SalesHeader.Validate("Sell-to Customer No.", Customer."No.");
            SalesHeader.Validate("Location Code", BETFNReplenishmentLine."Replenishment from Location");
            SalesHeader.Validate("Order Date", WorkDate());
            SalesHeader.Validate("Shipment Date", WorkDate());
            SalesHeader.Validate("BET FN Order Type Variable", BETFNFashionSetup."Sales Reorder Order Type");
            SalesHeader.Validate("BET FN Shadow Location Code", BETFNReplenishmentLine."Location Code");
            SalesHeader.Validate("BET FN Shadow Loc Customer", true);
            SalesHeader."BET FN Source Type" := Database::"BET FN Replenishment Header";
            SalesHeader."BET FN Source No" := BETFNReplenishmentHeader."No.";

            OnBeforeModifySalesHeader(BETFNReplenishmentHeader, BETFNReplenishmentLine, SalesHeader);

            SalesHeader.Modify();

            OnAfterModifySalesHeader(BETFNReplenishmentHeader, BETFNReplenishmentLine, SalesHeader);
        end;
    end;

    /// <summary>
    /// Find or create a Sales Header with a Transfer Customer for a Replenishment Line.
    /// </summary>
    /// <param name="BETFNReplenishmentLine">Record "BET FN Replenishment Line".</param>
    /// <param name="BETFNReplenishmentHeader">Record "BET FN Replenishment Header".</param>
    /// <param name="Customer">The Transfer Customer.</param>
    /// <param name="SalesHeader">The found or created Sales Header is returned.</param>
    procedure CreateSalesHeaderTransferCustomer(BETFNReplenishmentLine: Record "BET FN Replenishment Line"; BETFNReplenishmentHeader: Record "BET FN Replenishment Header"; var SalesHeader: Record "Sales Header")
    var
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        Customer: Record Customer;
        IsHandled: Boolean;
        MultipleTransferCustomersErr: Label 'There are multiple Transfer Customers for location %1.', Comment = '%1: location code';
        NoTransferCustomerErr: Label 'There is no Transfer Customer for location %1.', Comment = '%1: location code';
    begin
        BETFNFashionSetup.Get();
        BETFNFashionSetup.TestField("Sales Reorder Order Type");

        Customer.Reset();
        Customer.SetRange("BET FN Transfer Cust Loc Code", BETFNReplenishmentLine."Location Code");

        OnBeforeFindTransferCustomer_CreateSalesHeaderTransferCustomer(Customer, BETFNReplenishmentLine);

        if not Customer.Find('-') then
            Error(NoTransferCustomerErr, BETFNReplenishmentLine."Location Code");

        if not (Customer.Next() = 0) then
            Error(MultipleTransferCustomersErr, BETFNReplenishmentLine."Location Code");

        IsHandled := false;
        OnBeforeCreateSalesOrder_CreateSalesHeaderTransferCustomer(Customer, BETFNReplenishmentLine, SalesHeader, IsHandled);
        if not IsHandled then begin
            SalesHeader.Reset();
            SalesHeader.SetRange("Document Type", SalesHeader."Document Type"::Order);
            SalesHeader.SetRange("BET FN Source Type", Database::"BET FN Replenishment Header");
            SalesHeader.SetRange("BET FN Source No", BETFNReplenishmentHeader."No.");
            SalesHeader.SetRange("Sell-to Customer No.", Customer."No.");
            SalesHeader.SetRange("Location Code", BETFNReplenishmentLine."Replenishment from Location");

            if SalesHeader.FindFirst() then
                exit;

            SalesHeader.Init();
            SalesHeader."Document Type" := SalesHeader."Document Type"::Order;
            SalesHeader."No." := '';

            OnBeforeInsertSalesHeader(BETFNReplenishmentHeader, BETFNReplenishmentLine, SalesHeader);

            SalesHeader.Insert(true);

            SalesHeader.SetHideValidationDialog(true);

            SalesHeader.Validate("Sell-to Customer No.", Customer."No.");
            SalesHeader.Validate("Location Code", BETFNReplenishmentLine."Replenishment from Location");
            SalesHeader.Validate("Order Date", WorkDate());
            SalesHeader.Validate("Shipment Date", WorkDate());
            SalesHeader.Validate("BET FN Order Type Variable", BETFNFashionSetup."Sales Reorder Order Type");
            SalesHeader.Validate("BET FN Transfer Cust Loc Code", BETFNReplenishmentLine."Location Code");

            SalesHeader."BET FN Source Type" := Database::"BET FN Replenishment Header";
            SalesHeader."BET FN Source No" := BETFNReplenishmentHeader."No.";

            OnBeforeModifySalesHeader(BETFNReplenishmentHeader, BETFNReplenishmentLine, SalesHeader);

            SalesHeader.Modify();

            OnAfterModifySalesHeader(BETFNReplenishmentHeader, BETFNReplenishmentLine, SalesHeader);
        end;
    end;

    /// <summary>
    /// Create a Sales Line for a given Sales Header and Replenishment Line.
    /// </summary>
    /// <param name="SalesHeader">Record "Sales Header".</param>
    /// <param name="BETFNReplenishmentLine">Record "BET FN Replenishment Line".</param>
    procedure CreateSalesLine(SalesHeader: Record "Sales Header"; BETFNReplenishmentLine: Record "BET FN Replenishment Line")
    var
        SalesLine: Record "Sales Line";
        NextLine: Integer;
    begin
        SalesLine.Reset();
        SalesLine.SetRange("Document Type", SalesHeader."Document Type");
        SalesLine.SetRange("Document No.", SalesHeader."No.");
        SalesLine.SetRange(Type, SalesLine.Type::Item);
        SalesLine.SetRange("No.", BETFNReplenishmentLine."Item No.");
        SalesLine.SetRange("Variant Code", BETFNReplenishmentLine."Variant Code");
        if not SalesLine.FindFirst() then begin
            SalesLine.Reset();
            SalesLine.ReadIsolation(IsolationLevel::UpdLock);
            SalesLine.SetRange("Document Type", SalesHeader."Document Type");
            SalesLine.SetRange("Document No.", SalesHeader."No.");
            if SalesLine.FindLast() then
                NextLine := SalesLine."Line No." + 10000
            else
                NextLine := 10000;

            SalesLine.SetHideValidationDialog(true);

            SalesLine.Init();
            SalesLine."Document Type" := SalesHeader."Document Type";
            SalesLine."Document No." := SalesHeader."No.";
            SalesLine."Line No." := NextLine;

            OnBeforeInsertSalesLine(BETFNReplenishmentLine, SalesHeader, SalesLine);

            SalesLine.Insert(true);

            SalesLine.Validate(Type, SalesLine.Type::Item);
            SalesLine.Validate("No.", BETFNReplenishmentLine."Item No.");
            SalesLine.Validate("Variant Code", BETFNReplenishmentLine."Variant Code");
        end;

        SalesLine.Validate(Quantity, SalesLine.Quantity + BETFNReplenishmentLine.Quantity);

        OnBeforeModifySalesLine(BETFNReplenishmentLine, SalesHeader, SalesLine);

        SalesLine.Modify(true);

        OnAfterModifySalesLine(BETFNReplenishmentLine, SalesHeader, SalesLine);
    end;

    #endregion
    #region General

    procedure CheckStartEndDate(StartingDate_P: Date; EndingDate_P: Date)
    var
        EndingDateLessThanStartingDateErr: Label 'Ending Date is less than Starting Date.';
    begin
        if EndingDate_P = 0D then
            exit;

        if EndingDate_P < StartingDate_P then
            Error(EndingDateLessThanStartingDateErr);
    end;

    procedure UpdateColourAssignedFromItem(Item_PT: Record Item; FieldNo_P: Integer)
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        ConfirmManagement: Codeunit "Confirm Management";
        UpdateColoursAssignedQst: Label 'Would you like to update the colours assigned?';
    begin
        ColoursAssigned_LT.Reset();
        ColoursAssigned_LT.SetRange("Item No.", Item_PT."No.");
        if ColoursAssigned_LT.IsEmpty() then
            exit;
        if GuiAllowed() then
            if not ConfirmManagement.GetResponse(UpdateColoursAssignedQst, false) then
                exit;

        case FieldNo_P of
            Item_PT.FieldNo("BET FN NOS"):
                ColoursAssigned_LT.ModifyAll(NOS, Item_PT."BET FN NOS", true);

            Item_PT.FieldNo("BET FN Replenishment By"):
                ColoursAssigned_LT.ModifyAll("Restocking by", Item_PT."BET FN Replenishment By", true);

            Item_PT.FieldNo("BET FN NOS Starting Date"):
                ColoursAssigned_LT.ModifyAll("NOS Starting Date", Item_PT."BET FN NOS Starting Date", true);

            Item_PT.FieldNo("BET FN NOS Ending Date"):
                ColoursAssigned_LT.ModifyAll("NOS Ending Date", Item_PT."BET FN NOS Ending Date", true);
        end;
    end;

    procedure InsertSalesQtyToReplenish(CallFromItemLedgerEntry_P: Boolean; ItemLedgerEntry_PT: Record "Item Ledger Entry"; ReplenishmentLine_PT: Record "BET FN Replenishment Line")
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        BETFNFashionSetup: Record "BET FN Fashion Setup";
        NOSSalesEntryToReplenish_LT: Record "BET FN NOS Sales Ent To Rplnsh";
        SequenceNoMgt: Codeunit "Sequence No. Mgt.";
        NextEntryNo_L: Integer;
        ResultExit: Boolean;
        IsHandled: Boolean;
    begin
        if CallFromItemLedgerEntry_P then begin
            if ItemLedgerEntry_PT."Entry Type" <> ItemLedgerEntry_PT."Entry Type"::Sale then
                exit;

            if not BETFNFashionSetup.Get() then
                exit;

            if (ItemLedgerEntry_PT.Quantity > 0) and (not BETFNFashionSetup."CsdrRets in SalesEntrsToRplnsh") then
                exit;

            if ItemLedgerEntry_PT."BET FN Colour" = '' then // Buchung ohne FN Artikelvariante (Einrichtung in Fashion Setup)
                exit;

            ColoursAssigned_LT.Get(ItemLedgerEntry_PT."Item No.", ItemLedgerEntry_PT."BET FN Colour");
            IsHandled := false;
            OnBeforeCheckColoursAssigned_InsertSalesQtyToReplenish(ColoursAssigned_LT, ItemLedgerEntry_PT, ReplenishmentLine_PT, ResultExit, IsHandled);
            if not IsHandled then begin
                if not (ColoursAssigned_LT.NOS and (ColoursAssigned_LT."Restocking by" = ColoursAssigned_LT."Restocking by"::Sales)) then
                    exit;
            end else
                if ResultExit then
                    exit;
        end;

        NextEntryNo_L := SequenceNoMgt.GetNextSeqNo(Database::"BET FN NOS Sales Ent To Rplnsh");

        NOSSalesEntryToReplenish_LT.Init();
        NOSSalesEntryToReplenish_LT."Entry No." := NextEntryNo_L;
        NOSSalesEntryToReplenish_LT."Item Ledger Entry No." := ItemLedgerEntry_PT."Entry No.";

        if CallFromItemLedgerEntry_P then begin
            NOSSalesEntryToReplenish_LT."Posting Date" := ItemLedgerEntry_PT."Posting Date";
            NOSSalesEntryToReplenish_LT."Entry Type" := ItemLedgerEntry_PT."Entry Type";
            NOSSalesEntryToReplenish_LT."Item No." := ItemLedgerEntry_PT."Item No.";
            NOSSalesEntryToReplenish_LT."Variant Code" := ItemLedgerEntry_PT."Variant Code";
            NOSSalesEntryToReplenish_LT."Size Run" := ItemLedgerEntry_PT."BET FN Size Run";
            NOSSalesEntryToReplenish_LT.Size := ItemLedgerEntry_PT."BET FN Size";
            NOSSalesEntryToReplenish_LT.Colour := ItemLedgerEntry_PT."BET FN Colour";
            NOSSalesEntryToReplenish_LT."Location Code" := ItemLedgerEntry_PT."Location Code";
            NOSSalesEntryToReplenish_LT.Quantity := ItemLedgerEntry_PT.Quantity * -1;
            NOSSalesEntryToReplenish_LT."Source Type" := NOSSalesEntryToReplenish_LT."Source Type"::"Item Ledger Entry";
        end else begin
            NOSSalesEntryToReplenish_LT."Posting Date" := WorkDate();
            NOSSalesEntryToReplenish_LT."Entry Type" := NOSSalesEntryToReplenish_LT."Entry Type"::Sale;
            NOSSalesEntryToReplenish_LT."Item No." := ReplenishmentLine_PT."Item No.";
            NOSSalesEntryToReplenish_LT."Variant Code" := ReplenishmentLine_PT."Variant Code";
            NOSSalesEntryToReplenish_LT."Size Run" := ReplenishmentLine_PT."Size Run";
            NOSSalesEntryToReplenish_LT.Size := ReplenishmentLine_PT.Size;
            NOSSalesEntryToReplenish_LT.Colour := ReplenishmentLine_PT.Colour;
            NOSSalesEntryToReplenish_LT."Location Code" := ReplenishmentLine_PT."Location Code";
            NOSSalesEntryToReplenish_LT.Quantity := ReplenishmentLine_PT."Quantity not possible to repl.";
            NOSSalesEntryToReplenish_LT."Source Type" := NOSSalesEntryToReplenish_LT."Source Type"::Replenishment;
        end;

        NOSSalesEntryToReplenish_LT.Insert(true);
    end;

    procedure CalcReplenishmentStatistic(ReplenishmentHeader_PT: Record "BET FN Replenishment Header"; var QtyToReplenish_P: Decimal; var QtyNotToReplenish_P: Decimal)
    var
        ReplenishmentLine_LT: Record "BET FN Replenishment Line";
    begin
        ReplenishmentLine_LT.Reset();
        ReplenishmentLine_LT.SetRange("Document No.", ReplenishmentHeader_PT."No.");
        ReplenishmentLine_LT.CalcSums(Quantity, "Quantity not possible to repl.");
        QtyNotToReplenish_P := ReplenishmentLine_LT."Quantity not possible to repl.";
        QtyToReplenish_P := ReplenishmentLine_LT.Quantity;
    end;

    procedure DeleteReplenishmentLocations(var Location_PT: Record Location)
    var
        ReplenishmentLocations_LT: Record "BET FN Replenishment Locations";
    begin
        // Delete Replenishment Locations
        ReplenishmentLocations_LT.Reset();
        ReplenishmentLocations_LT.SetRange("Location Code", Location_PT.Code);
        if not ReplenishmentLocations_LT.IsEmpty then
            ReplenishmentLocations_LT.DeleteAll(true);
    end;

    procedure DeleteNOSCorrectionFactors(var Location_PT: Record Location)
    var
        NOSCorrectionFactor_LT: Record "BET FN NOS Correction Factor";
    begin
        // Delete NOS Correction Factors
        NOSCorrectionFactor_LT.Reset();
        NOSCorrectionFactor_LT.SetRange("Location Code", Location_PT.Code);
        if not NOSCorrectionFactor_LT.IsEmpty then
            NOSCorrectionFactor_LT.DeleteAll();
    end;

    #endregion
    #region events

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFindTransferCustomer_CreateSalesHeaderTransferCustomer(var Customer: Record Customer;
                                                                                   BETFNReplenishmentLine: Record "BET FN Replenishment Line");
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFindTransferCustomer_CalcSalesOrderQtyForTransferCust(var Customer: Record Customer; BETFNReplenishmentLine: Record "BET FN Replenishment Line");
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateSalesOrder_CreateSalesHeaderTransferCustomer(var Customer: Record Customer;
                                                                               BETFNReplenishmentLine: Record "BET FN Replenishment Line";
                                                                               var SalesHeader: Record "Sales Header";
                                                                               var IsHandled: Boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeReleaseSalesHeaders_CreateDocuments(var TempSalesHeaderToRelease: Record "Sales Header" temporary;
                                                                var IsHandled: Boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeAssignColors_CalcReplenishmentBuffer(ReplenishmentHeader_PT: Record "BET FN Replenishment Header";
                                                                var ReplenishmentLineBuffer_PT: Record "BET FN Replenishment Line";
                                                                var ColoursAssigned_PT: Record "BET FN Colours Assigned";
                                                                var IsHandled: Boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInitProcessing(ReplenishmentHeader_PT: Record "BET FN Replenishment Header"; AskConfirm_P: Boolean; var IsHandled: Boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyReplenishmentLine(var BETFNReplenishmentLine: Record "BET FN Replenishment Line"; var SalesHeader: Record "Sales Header"; var TransferHeader: Record "Transfer Header");
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeReleasePurchHeaders_CreateDocuments(var TempPurchHeaderToRelease: Record "Purchase Header" temporary; var IsHandled: Boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeReleaseTransferHeaders_CreateDocuments(var TempTransferHeaderToRelease: Record "Transfer Header" temporary; var IsHandled: Boolean);
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCalcValuesReplByKSQ(BETFNReplenishmentHeader: Record "BET FN Replenishment Header"; var TempBETFNReplenishmentLine: Record "BET FN Replenishment Line" temporary; var InventoryQty: Decimal; var QtyInTransit: Decimal; var QtyTransferOrder: Decimal; var SalesLineQty: Decimal; var PurchaseOrderQty: Decimal; var CorrFactor: Decimal; var KeepInStockQtySurcharge: Decimal; var QtyNotReplLastDoc: Decimal; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCalcValuesReplBySales(BETFNReplenishmentHeader: Record "BET FN Replenishment Header"; var TempBETFNReplenishmentLine: Record "BET FN Replenishment Line" temporary; var InventoryQty: Decimal; var QtyInTransit: Decimal; var QtyTransferOrder: Decimal; var SalesLineQty: Decimal; var PurchaseOrderQty: Decimal; var CorrFactor: Decimal; var KeepInStockQtySurcharge: Decimal; var QtyNotReplLastDoc: Decimal; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCalcValuesRepl(BETFNReplenishmentHeader: Record "BET FN Replenishment Header"; var TempBETFNReplenishmentLine: Record "BET FN Replenishment Line" temporary; var InventoryQty: Decimal; var QtyInTransit: Decimal; var QtyTransferOrder: Decimal; var SalesLineQty: Decimal; var PurchaseOrderQty: Decimal; var CorrFactor: Decimal; var KeepInStockQtySurcharge: Decimal; var QtyNotReplLastDoc: Decimal)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCalcQtyReplByKSQ(var TempBETFNReplenishmentLine: Record "BET FN Replenishment Line" temporary; var Qty: Decimal; InventoryQty: Decimal; QtyInTransit: Decimal; QtyTransferOrder: Decimal; SalesLineQty: Decimal; PurchaseOrderOty: Decimal; KeepInStockQtySurcharge: Decimal; QtyNotReplLastDoc: Decimal; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCalcQtyReplBySales(var TempBETFNReplenishmentLine: Record "BET FN Replenishment Line" temporary; var Qty: Decimal; InventoryQty: Decimal; QtyInTransit: Decimal; QtyTransferOrder: Decimal; SalesLineQty: Decimal; PurchaseOrderOty: Decimal; KeepInStockQtySurcharge: Decimal; QtyNotReplLastDoc: Decimal; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCalcQtyRepl(var TempBETFNReplenishmentLine: Record "BET FN Replenishment Line" temporary; var Qty: Decimal; InventoryQty: Decimal; QtyInTransit: Decimal; QtyTransferOrder: Decimal; SalesLineQty: Decimal; PurchaseOrderOty: Decimal; KeepInStockQtySurcharge: Decimal; QtyNotReplLastDoc: Decimal)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeHandleColoursAssigned_CalcReplenishmentBuffer(BETFNReplenishmentHeader: Record "BET FN Replenishment Header"; BETFNColoursAssigned: Record "BET FN Colours Assigned"; BETFNReplenishmentLocations: Record "BET FN Replenishment Locations"; var BETFNReplenishmentLine: Record "BET FN Replenishment Line"; var NextLineNo: Integer; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeSetCreateNewLine_CreateReplenishmentBufferLine(BETFNReplenishmentHeader: Record "BET FN Replenishment Header"; var BETFNReplenishmentLine: Record "BET FN Replenishment Line"; ItemNo: Code[20]; VariantCode: Code[10]; LocationCode: Code[10]; Qty: Decimal; ReplenishBy: Enum "BET FN Replenishment By"; var CreateNewLine: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCalcReplenishmentBuffer(BETFNReplenishmentHeader: Record "BET FN Replenishment Header"; var TempBETFNReplenishmentLineBuffer: Record "BET FN Replenishment Line" temporary; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertReplenishmentLineBuffer(BETFNReplenishmentHeader: Record "BET FN Replenishment Header"; var BETFNReplenishmentLineBuffer: Record "BET FN Replenishment Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetPurchOrderQty(BETFNReplenishmentHeader: Record "BET FN Replenishment Header"; ItemNo: Code[20]; VariantCode: Code[10]; LocationCode: Code[10]; var PurchLine: Record "Purchase Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreatePurchHeaderEx(BETFNReplenishmentHeader: Record "BET FN Replenishment Header"; BETFNReplenishmentLine: Record "BET FN Replenishment Line"; var PurchaseHeader: Record "Purchase Header"; var LocationIsDirectShipment: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertPurchaseHeader(BETFNReplenishmentHeader: Record "BET FN Replenishment Header"; BETFNReplenishmentLine: Record "BET FN Replenishment Line"; var PurchaseHeader: Record "Purchase Header"; LocationIsDirectShipment: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyPurchaseHeader(BETFNReplenishmentHeader: Record "BET FN Replenishment Header"; BETFNReplenishmentLine: Record "BET FN Replenishment Line"; var PurchaseHeader: Record "Purchase Header"; LocationIsDirectShipment: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterModifyPurchaseHeader(BETFNReplenishmentHeader: Record "BET FN Replenishment Header"; BETFNReplenishmentLine: Record "BET FN Replenishment Line"; var PurchaseHeader: Record "Purchase Header"; LocationIsDirectShipment: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertPurchaseLine(BETFNReplenishmentLine: Record "BET FN Replenishment Line"; PurchaseHeader: Record "Purchase Header"; var PurchaseLine: Record "Purchase Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyPurchaseLine(BETFNReplenishmentLine: Record "BET FN Replenishment Line"; PurchaseHeader: Record "Purchase Header"; var PurchaseLine: Record "Purchase Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterModifyPurchaseLine(BETFNReplenishmentLine: Record "BET FN Replenishment Line"; PurchaseHeader: Record "Purchase Header"; var PurchaseLine: Record "Purchase Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertTransferHeader(BETFNReplenishmentHeader: Record "BET FN Replenishment Header"; BETFNReplenishmentLine: Record "BET FN Replenishment Line"; var TransferHeader: Record "Transfer Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyTransferHeader(BETFNReplenishmentHeader: Record "BET FN Replenishment Header"; BETFNReplenishmentLine: Record "BET FN Replenishment Line"; var TransferHeader: Record "Transfer Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterModifyTransferHeader(BETFNReplenishmentHeader: Record "BET FN Replenishment Header"; BETFNReplenishmentLine: Record "BET FN Replenishment Line"; var TransferHeader: Record "Transfer Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertTransferLine(BETFNReplenishmentLine: Record "BET FN Replenishment Line"; TransferHeader: Record "Transfer Header"; var TransferLine: Record "Transfer Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyTransferLine(BETFNReplenishmentLine: Record "BET FN Replenishment Line"; TransferHeader: Record "Transfer Header"; var TransferLine: Record "Transfer Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterModifyTransferLine(BETFNReplenishmentLine: Record "BET FN Replenishment Line"; TransferHeader: Record "Transfer Header"; var TransferLine: Record "Transfer Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertSalesHeader(BETFNReplenishmentHeader: Record "BET FN Replenishment Header"; BETFNReplenishmentLine: Record "BET FN Replenishment Line"; var SalesHeader: Record "Sales Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifySalesHeader(BETFNReplenishmentHeader: Record "BET FN Replenishment Header"; BETFNReplenishmentLine: Record "BET FN Replenishment Line"; var SalesHeader: Record "Sales Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterModifySalesHeader(BETFNReplenishmentHeader: Record "BET FN Replenishment Header"; BETFNReplenishmentLine: Record "BET FN Replenishment Line"; var SalesHeader: Record "Sales Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertSalesLine(BETFNReplenishmentLine: Record "BET FN Replenishment Line"; SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifySalesLine(BETFNReplenishmentLine: Record "BET FN Replenishment Line"; SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterModifySalesLine(BETFNReplenishmentLine: Record "BET FN Replenishment Line"; SalesHeader: Record "Sales Header"; var SalesLine: Record "Sales Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreatePurchaseLine(PurchaseHeader: Record "Purchase Header"; BETFNReplenishmentLine: Record "BET FN Replenishment Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetInventoryQtyEx(ItemNo: Code[20]; VariantCode: Code[10]; LocationCode: Code[10]; Company: Text; ConsiderAvailability: Boolean; var IsHandled: Boolean; var Result: Decimal)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeFindShadowLocationCustomer_CreateSalesHeaderShadowLocationCustomer(var Customer: Record Customer; BETFNReplenishmentLine: Record "BET FN Replenishment Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateSalesOrder_CreateSalesHeaderShadowLocationCustomer(var Customer: Record Customer; BETFNReplenishmentLine: Record "BET FN Replenishment Line"; var SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCalcOutstQty_CalcSalesOrderQtyForTransferCust(var SalesLine: Record "Sales Line"; BETFNReplenishmentLine: Record "BET FN Replenishment Line"; Location: Record Location; Customer: Record Customer)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckIfLinesExists(ReplenishmentHeader_PT: Record "BET FN Replenishment Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterReleaseDocuments_CreateDocuments(ReplenishmentHeader_PT: Record "BET FN Replenishment Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckColoursAssigned_InsertSalesQtyToReplenish(ColoursAssigned_LT: Record "BET FN Colours Assigned"; ItemLedgerEntry_PT: Record "Item Ledger Entry"; ReplenishmentLine_PT: Record "BET FN Replenishment Line"; var ResultExit: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateDocuments_BeforeCreateDocuments(BETFNReplenishmentHeader: Record "BET FN Replenishment Header"; BETFNReplenishmentLine: Record "BET FN Replenishment Line"; var TempPurchHeaderToRelease: Record "Purchase Header" temporary; var TempSalesHeaderToRelease: Record "Sales Header" temporary; var TempTransferHeaderToRelease: Record "Transfer Header" temporary; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInitBeforeInsertReplenishmentLineBuffer(ReplenishmentHeader: Record "BET FN Replenishment Header"; var TempReplenishmentLineBuffer: Record "BET FN Replenishment Line" temporary; var ReplenishmentLine: Record "BET FN Replenishment Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCalcSalesOrderQtyForTransferCust(BETFNReplenishmentLine: Record "BET FN Replenishment Line"; var SalesOrderQtyForTransferCust: Decimal; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCalcAvailableQty_ReplFromLocation(ReplenishmentHeader_PT: Record "BET FN Replenishment Header"; var TempReplenishmentLineBuffer_LTT: Record "BET FN Replenishment Line" temporary; var AvailQty_L: Decimal)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateSalesHeader(BETFNReplenishmentLine: Record "BET FN Replenishment Line"; BETFNReplenishmentHeader: Record "BET FN Replenishment Header"; var SalesHeader: Record "Sales Header"; var IsHandled: Boolean)
    begin
    end;
    #endregion
}