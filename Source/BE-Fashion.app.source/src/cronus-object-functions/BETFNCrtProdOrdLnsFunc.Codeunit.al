/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5138713 "BET FN Crt Prod Ord Lns Func"
{
    // beterna CLI 26.07.19 Code-Isolierung: - COD99000787 "Create Prod. Order Lines" kopiert

    Permissions = TableData Item = r,
                  TableData "Sales Header" = r,
                  TableData "Sales Line" = r,
                  TableData "Prod. Order Line" = rimd,
                  TableData "Prod. Order Component" = rimd,
                  TableData "Manufacturing Setup" = rim,
                  TableData "Family Line" = r,
                  TableData "Production Order" = r;

    trigger OnRun()
    begin
    end;

    var
        SalesLineGlobal: Record "Sales Line";
        MfgSetup: Record "Manufacturing Setup";
        ProdOrder: Record "Production Order";
        ProdOrderLineGlobal: Record "Prod. Order Line";
        ProdOrderComp: Record "Prod. Order Component";
        TempOldProdOrderComp: Record "Prod. Order Component" temporary;
        CalcProdOrder: Codeunit "Calculate Prod. Order";
        NextProdOrderLineNo: Integer;
        InsertNew: Boolean;
        SalesLineIsSet: Boolean;

    procedure CheckStructure(Status: Option; ProdOrderNo: Code[20]; Direction: Option Forward,Backward; MultiLevel: Boolean; LetDueDateDecrease: Boolean)
    begin
        // beterna CLI 26.07.19 aus COD99000787
        ProdOrder.Get(Status, ProdOrderNo);
        ProdOrderLineGlobal.SetRange(Status, Status);
        ProdOrderLineGlobal.SetRange("Prod. Order No.", ProdOrderNo);
        if ProdOrderLineGlobal.Find('+') then
            NextProdOrderLineNo := ProdOrderLineGlobal."Line No." + 10000
        else
            NextProdOrderLineNo := 10000;

        CheckMultiLevelStructure(Direction, MultiLevel, LetDueDateDecrease);
    end;

    procedure Copy(var ProdOrder2_PT: Record "Production Order"; Direction_P: Option Forward,Backward; VariantCode_P: Code[10]; LetDueDateDecrease_P: Boolean; var ErrorOccured_P: Boolean; var IsHandled_P: Boolean): Boolean
    var
        SalesHeader: Record "Sales Header";
        ErrorOccured: Boolean;
    begin
        // beterna CLI 26.07.19 aus COD99000787
        MfgSetup.Get();

        ProdOrder2_PT.TestField("Source No.");
        ProdOrder2_PT.TestField("Starting Date-Time");
        ProdOrder2_PT.TestField("Ending Date-Time");
        if Direction_P = Direction_P::Backward then
            ProdOrder2_PT.TestField("Due Date");

        ProdOrder := ProdOrder2_PT;

        ProdOrderLineGlobal.LockTable();
        ProdOrderLineGlobal.SetRange(Status, ProdOrder.Status);
        ProdOrderLineGlobal.SetRange("Prod. Order No.", ProdOrder."No.");
        ProdOrderLineGlobal.DeleteAll(true);

        NextProdOrderLineNo := 10000;

        InsertNew := false;
        case ProdOrder."Source Type" of
            ProdOrder."Source Type"::Item:
                begin
                    InitProdOrderLine(ProdOrder."Source No.", VariantCode_P, ProdOrder."Location Code");
                    ProdOrderLineGlobal.Description := ProdOrder.Description;
                    ProdOrderLineGlobal."Description 2" := ProdOrder."Description 2";
                    ProdOrderLineGlobal.Validate(Quantity, ProdOrder.Quantity);
                    ProdOrderLineGlobal.UpdateDatetime();
                    if SalesLineIsSet then
                        CopyDimFromSalesLine(SalesLineGlobal, ProdOrderLineGlobal);
                    OnBeforeProdOrderLineInsert(ProdOrderLineGlobal, ProdOrder, SalesLineIsSet, SalesLineGlobal);
                    ProdOrderLineGlobal.Insert();
                    if ProdOrderLineGlobal.HasErrorOccured() then
                        ErrorOccured := true;

                    OnAfterProdOrderLineInsert(ProdOrder, ProdOrderLineGlobal);
                end;
            ProdOrder."Source Type"::Family:
                if not CopyFromFamily() then
                    ErrorOccured := true;
            ProdOrder."Source Type"::"Sales Header":
                begin
                    InsertNew := true;
                    if ProdOrder.Status <> ProdOrder.Status::Simulated then
                        SalesHeader.Get(SalesHeader."Document Type"::Order, ProdOrder."Source No.")
                    else
                        SalesHeader.Get(SalesHeader."Document Type"::Quote, ProdOrder."Source No.");
                    if not CopyFromSalesOrder(SalesHeader) then
                        ErrorOccured := true;
                end;
            ProdOrder."Source Type"::"BET FN Item Group":
                begin
                    InsertNew := true;
                    if ProdOrder.Status <> ProdOrder.Status::Simulated then
                        SalesHeader.Get(SalesHeader."Document Type"::Order, ProdOrder."Source No.")
                    else
                        SalesHeader.Get(SalesHeader."Document Type"::Quote, ProdOrder."Source No.");
                    CopyFromSalesOrder(SalesHeader);
                end;
        end;

        if not ProcessProdOrderLines(Direction_P, LetDueDateDecrease_P) then
            ErrorOccured := true;
        CheckMultiLevelStructure(Direction_P, true, LetDueDateDecrease_P);
        // beterna CLI 26.07.19...
        // exit(not ErrorOccured);
        ErrorOccured_P := not ErrorOccured;
        IsHandled_P := true;
        // ...beterna CLI 26.07.19
    end;

    local procedure CopyFromFamily(): Boolean
    var
        Family: Record Family;
        FamilyLine: Record "Family Line";
        ErrorOccured: Boolean;
    begin
        // beterna CLI 26.07.19 aus COD99000787
        Family.Get(ProdOrder."Source No.");
        FamilyLine.SetCurrentKey("Low-Level Code");
        FamilyLine.SetRange("Family No.", ProdOrder."Source No.");

        if FamilyLine.FindSet() then
            repeat
                if FamilyLine."Item No." <> '' then begin
                    InitProdOrderLine(FamilyLine."Item No.", '', ProdOrder."Location Code");
                    ProdOrderLineGlobal.Description := FamilyLine.Description;
                    ProdOrderLineGlobal."Description 2" := FamilyLine."Description 2";
                    ProdOrderLineGlobal.Validate("Unit of Measure Code", FamilyLine."Unit of Measure Code");
                    ProdOrderLineGlobal.Validate(Quantity, FamilyLine.Quantity * ProdOrder.Quantity);
                    ProdOrderLineGlobal."Routing No." := Family."Routing No.";
                    ProdOrderLineGlobal."Routing Reference No." := 0;
                    ProdOrderLineGlobal.UpdateDatetime();
                    OnCopyFromFamilyOnBeforeInsertProdOrderLine(ProdOrderLineGlobal, FamilyLine);
                    InsertProdOrderLine();
                    if ProdOrderLineGlobal.HasErrorOccured() then
                        ErrorOccured := true;
                end;
            until FamilyLine.Next() = 0;
        exit(not ErrorOccured);
    end;

    local procedure CopyFromSalesOrder(SalesHeader: Record "Sales Header"): Boolean
    var
        TempSalesPlanLine_LTT: Record "Sales Planning Line" temporary;
        Location: Record Location;
        LeadTimeMgt: Codeunit "Lead-Time Management";
        ItemTrackingMgt: Codeunit "Item Tracking Management";
        SalesLineReserve: Codeunit "Sales Line-Reserve";
        ErrorOccured: Boolean;
    begin
        // beterna CLI 26.07.19 aus COD99000787
        SalesLineGlobal.SetRange("Document Type", SalesHeader."Document Type");
        SalesLineGlobal.SetRange("Document No.", SalesHeader."No.");
        if ProdOrder."Source Type" = ProdOrder."Source Type"::"BET FN Item Group" then
            SalesLineGlobal.SetRange("No.", ProdOrder."BET FN Source No Fashion");

        if SalesLineGlobal.FindSet() then
            repeat
                SalesLineGlobal.CalcFields("Reserved Quantity");
                if (SalesLineGlobal.Type = SalesLineGlobal.Type::Item) and
                   (SalesLineGlobal."No." <> '') and
                   ((SalesLineGlobal."Outstanding Quantity" - SalesLineGlobal."Reserved Quantity") <> 0)
                then
                    if IsReplSystemProdOrder(SalesLineGlobal."No.", SalesLineGlobal."Variant Code", SalesLineGlobal."Location Code") then begin
                        TempSalesPlanLine_LTT.Init();
                        TempSalesPlanLine_LTT."Sales Order No." := SalesLineGlobal."Document No.";
                        TempSalesPlanLine_LTT."Sales Order Line No." := SalesLineGlobal."Line No.";
                        TempSalesPlanLine_LTT.Validate("Item No.", SalesLineGlobal."No.");
                        OnCopyFromSalesOrderOnBeforeTempSalesPlanLine_LTTInsert(SalesLineGlobal, TempSalesPlanLine_LTT);
                        TempSalesPlanLine_LTT.Insert();
                    end;
            until SalesLineGlobal.Next() = 0;

        TempSalesPlanLine_LTT.SetCurrentKey("Low-Level Code");
        if TempSalesPlanLine_LTT.FindSet() then
            repeat
                SalesLineGlobal.Get(SalesHeader."Document Type", TempSalesPlanLine_LTT."Sales Order No.", TempSalesPlanLine_LTT."Sales Order Line No.");
                SalesLineGlobal.CalcFields("Reserved Quantity");

                InitProdOrderLine(SalesLineGlobal."No.", SalesLineGlobal."Variant Code", SalesLineGlobal."Location Code");
                ProdOrderLineGlobal."BET FN Source Type" := ProdOrder."Source Type";
                ProdOrderLineGlobal."BET FN Source No" := ProdOrder."Source No.";
                ProdOrderLineGlobal."BET FN Source Reference No" := SalesLineGlobal."Line No.";
                ProdOrderLineGlobal.Validate("Variant Code", SalesLineGlobal."Variant Code");
                ProdOrderLineGlobal.Description := SalesLineGlobal.Description;
                ProdOrderLineGlobal."Description 2" := SalesLineGlobal."Description 2";
                SalesLineGlobal.CalcFields("Reserved Qty. (Base)");
                ProdOrderLineGlobal.Validate("Quantity (Base)", SalesLineGlobal."Outstanding Qty. (Base)" - SalesLineGlobal."Reserved Qty. (Base)");
                if Location.Get(ProdOrderLineGlobal."Location Code") and not Location."Require Pick" and (SalesLineGlobal."Bin Code" <> '') then
                    ProdOrderLineGlobal."Bin Code" := SalesLineGlobal."Bin Code";
                ProdOrderLineGlobal."BET FN Colour" := SalesLineGlobal."BET FN Colour";
                ProdOrderLineGlobal."BET FN Size Run" := SalesLineGlobal."BET FN Size Run";
                ProdOrderLineGlobal."BET FN Size" := SalesLineGlobal."BET FN Size";
                ProdOrderLineGlobal."Due Date" := SalesLineGlobal."Shipment Date";
                ProdOrderLineGlobal."Ending Date" :=
                  LeadTimeMgt.PlannedEndingDate(ProdOrderLineGlobal."Item No.", ProdOrderLineGlobal."Location Code", '', ProdOrderLineGlobal."Due Date", '', 2);
                ProdOrderLineGlobal.Validate("Ending Date");

                OnBeforeProdOrderLineInsert(ProdOrderLineGlobal, ProdOrder, true, SalesLineGlobal);
                InsertProdOrderLine();
                if ProdOrderLineGlobal.HasErrorOccured() then
                    ErrorOccured := true;
                ItemTrackingMgt.CopyItemTracking(SalesLineGlobal.RowID1(), ProdOrderLineGlobal.RowID1(), true, true);

                if SalesLineGlobal."Document Type" = SalesLineGlobal."Document Type"::Order then begin // Not simulated
                    ProdOrderLineGlobal.CalcFields("Reserved Quantity", "Reserved Qty. (Base)");
                    SalesLineReserve.BindToProdOrder(SalesLineGlobal, ProdOrderLineGlobal,
                      ProdOrderLineGlobal."Remaining Quantity" - ProdOrderLineGlobal."Reserved Quantity",
                      ProdOrderLineGlobal."Remaining Qty. (Base)" - ProdOrderLineGlobal."Reserved Qty. (Base)");
                end;
                CopyDimFromSalesLine(SalesLineGlobal, ProdOrderLineGlobal);
                OnCopyFromSalesOrderOnBeforeProdOrderLineModify(ProdOrderLineGlobal, SalesLineGlobal, TempSalesPlanLine_LTT);
                ProdOrderLineGlobal.Modify();
            until (TempSalesPlanLine_LTT.Next() = 0);
        exit(not ErrorOccured);
    end;

    local procedure InitProdOrderLine(ItemNo: Code[20]; VariantCode: Code[10]; LocationCode: Code[10])
    var
        Item: Record Item;
    begin
        // beterna CLI 26.07.19 aus COD99000787
        ProdOrderLineGlobal.Init();
        ProdOrderLineGlobal.SetIgnoreErrors();
        ProdOrderLineGlobal.Status := ProdOrder.Status;
        ProdOrderLineGlobal."Prod. Order No." := ProdOrder."No.";
        ProdOrderLineGlobal."Line No." := NextProdOrderLineNo;
        ProdOrderLineGlobal."Routing Reference No." := ProdOrderLineGlobal."Line No.";
        OnInitProdOrderLineBeforeAssignItemNo(ProdOrderLineGlobal, ItemNo, VariantCode, LocationCode);
        ProdOrderLineGlobal.Validate("Item No.", ItemNo);
        ProdOrderLineGlobal."Location Code" := LocationCode;
        // Fashion: ProdOrderLine."Variant Code" := VariantCode;
        ProdOrderLineGlobal.Validate("Variant Code", VariantCode);
        OnInitProdOrderLineAfterVariantCode(ProdOrderLineGlobal, VariantCode);
        if (LocationCode = ProdOrder."Location Code") and (ProdOrder."Bin Code" <> '') then
            ProdOrderLineGlobal.Validate("Bin Code", ProdOrder."Bin Code")
        else
            CalcProdOrder.SetProdOrderLineBinCodeFromRoute(ProdOrderLineGlobal, ProdOrderLineGlobal."Location Code", ProdOrderLineGlobal."Routing No.");

        Item.Get(ItemNo);
        ProdOrderLineGlobal."Scrap %" := Item."Scrap %";
        OnInitProdOrderLineAfterScrap(ProdOrderLineGlobal, ProdOrder);
        ProdOrderLineGlobal."Due Date" := ProdOrder."Due Date";
        ProdOrderLineGlobal."Starting Date-Time" := ProdOrder."Starting Date-Time";
        ProdOrderLineGlobal."Ending Date-Time" := ProdOrder."Ending Date-Time";
        ProdOrderLineGlobal."Planning Level Code" := 0;
        ProdOrderLineGlobal."Inventory Posting Group" := Item."Inventory Posting Group";
        ProdOrderLineGlobal.UpdateDatetime();
        ProdOrderLineGlobal.Validate("Unit Cost");

        OnAfterInitProdOrderLine(ProdOrderLineGlobal, ProdOrder);

        NextProdOrderLineNo := NextProdOrderLineNo + 10000;
    end;

    local procedure InsertProdOrderLine(): Boolean
    var
        ProdOrderLine3: Record "Prod. Order Line";
        IsHandled: Boolean;
    begin
        // beterna CLI 26.07.19 aus COD99000787
        ProdOrderLine3 := ProdOrderLineGlobal;
        ProdOrderLine3.SetRange(Status, ProdOrderLineGlobal.Status);
        ProdOrderLine3.SetRange("Prod. Order No.", ProdOrderLineGlobal."Prod. Order No.");
        ProdOrderLine3.SetRange("Item No.", ProdOrderLineGlobal."Item No.");
        ProdOrderLine3.SetRange("Variant Code", ProdOrderLineGlobal."Variant Code");
        ProdOrderLine3.SetRange("Location Code", ProdOrderLineGlobal."Location Code");
        ProdOrderLine3.SetRange("Planning Level Code", ProdOrderLineGlobal."Planning Level Code");
        IsHandled := false;
        OnBeforeInsertProdOrderLine(ProdOrderLineGlobal, ProdOrderLine3, InsertNew, IsHandled);
        if not IsHandled then
            if (not InsertNew) and ProdOrderLine3.FindFirst() then begin
                CopyProdOrderCompToTemp(ProdOrderLine3);
                ProdOrderLine3.Validate(Quantity, ProdOrderLine3.Quantity + ProdOrderLineGlobal.Quantity);
                AdjustDateAndTime(ProdOrderLine3, ProdOrderLineGlobal."Due Date", ProdOrderLineGlobal."Ending Date", ProdOrderLineGlobal."Ending Time");

                if ProdOrderLine3."Planning Level Code" < ProdOrderLineGlobal."Planning Level Code" then begin
                    ProdOrderLine3."Planning Level Code" := ProdOrderLineGlobal."Planning Level Code";
                    UpdateCompPlanningLevel(ProdOrderLine3);
                end;
                OnBeforeProdOrderLine3Modify(ProdOrderLine3, ProdOrderLineGlobal);
                ProdOrderLine3.Modify();
                ProdOrderLineGlobal := ProdOrderLine3;
                exit(false);
            end;
        ProdOrderLineGlobal.Insert();
        OnAfterProdOrderLineInsert(ProdOrder, ProdOrderLineGlobal);
        exit(true);
    end;

    local procedure ProcessProdOrderLines(Direction: Option Forward,Backward; LetDueDateDecrease: Boolean): Boolean
    var
        ErrorOccured: Boolean;
        IsHandled: Boolean;
    begin
        // beterna CLI 26.07.19 aus COD99000787
        ProdOrderLineGlobal.SetRange(Status, ProdOrder.Status);
        ProdOrderLineGlobal.SetRange("Prod. Order No.", ProdOrder."No.");
        if ProdOrderLineGlobal.FindSet(true) then
            repeat
                IsHandled := false;
                OnBeforeProcessProdOrderLine(ProdOrderLineGlobal, ProdOrder, Direction, LetDueDateDecrease, ErrorOccured, IsHandled);
                if not IsHandled then begin
                    CalcProdOrder.SetParameter(true);
                    if not CalcProdOrder.Calculate(ProdOrderLineGlobal, Direction, true, true, true, LetDueDateDecrease) then
                        ErrorOccured := true;
                end;
                OnAfterProcessProdOrderLine(ProdOrderLineGlobal, Direction, LetDueDateDecrease);
            until ProdOrderLineGlobal.Next() = 0;
        ProdOrder.AdjustStartEndingDate();
        ProdOrder.Modify();

        exit(not ErrorOccured);
    end;

    local procedure CheckMultiLevelStructure(Direction: Option Forward,Backward; MultiLevel: Boolean; LetDueDateDecrease: Boolean)
    var
        Item: Record Item;
        MultiLevelStructureCreated: Boolean;
    begin
        // beterna CLI 26.07.19 aus COD99000787
        ProdOrderComp.SetCurrentKey(Status, "Prod. Order No.", "Prod. Order Line No.", "Item Low-Level Code");
        ProdOrderComp.SetRange(Status, ProdOrder.Status);
        ProdOrderComp.SetRange("Prod. Order No.", ProdOrder."No.");
        ProdOrderComp.SetFilter("Item No.", '<>%1', '');
        if ProdOrderComp.FindSet(true) then
            repeat
                if ProdOrderComp."Planning Level Code" = 0 then begin
                    Item.Get(ProdOrderComp."Item No.");
                    if Item.IsMfgItem() and (Item."Manufacturing Policy" = Item."Manufacturing Policy"::"Make-to-Order") then begin
                        ProdOrderComp."Planning Level Code" := 1;
                        ProdOrderComp.Modify(true);
                    end;
                end;
                if ProdOrderComp."Planning Level Code" > 0 then
                    MultiLevelStructureCreated :=
                      MultiLevelStructureCreated or
                      CheckMakeOrderLine(ProdOrderComp, ProdOrderLineGlobal, Direction, MultiLevel, LetDueDateDecrease);
            until ProdOrderComp.Next() = 0;
        if MultiLevelStructureCreated then
            ReserveMultiLevelStructure(ProdOrderComp);
    end;

    local procedure CheckMakeOrderLine(var ProdOrderComponent: Record "Prod. Order Component"; var ProdOrderLine: Record "Prod. Order Line"; Direction: Option Forward,Backward; MultiLevel: Boolean; LetDueDateDecrease: Boolean): Boolean
    var
        Item: Record Item;
        ParentItem: Record Item;
        ParentSKU: Record "Stockkeeping Unit";
        SKU: Record "Stockkeeping Unit";
        ProdOrderLine2: Record "Prod. Order Line";
        MakeProdOrder: Boolean;
        Description2: Text[50];
        Inserted: Boolean;
    begin
        // beterna CLI 26.07.19 aus COD99000787
        ProdOrderLine2.Get(ProdOrderComponent.Status, ProdOrderComponent."Prod. Order No.", ProdOrderComponent."Prod. Order Line No.");
        if ParentSKU.Get(ProdOrderLine2."Location Code", ProdOrderLine2."Item No.", ProdOrderLine2."Variant Code") then
            MakeProdOrder := ParentSKU."Manufacturing Policy" = ParentSKU."Manufacturing Policy"::"Make-to-Order"
        else begin
            ParentItem.Get(ProdOrderLine2."Item No.");
            MakeProdOrder := ParentItem."Manufacturing Policy" = ParentItem."Manufacturing Policy"::"Make-to-Order";
        end;

        OnCheckMakeOrderLineBeforeIf(ProdOrder, ProdOrderLine2, ProdOrderComponent, MakeProdOrder);

        if not MakeProdOrder then
            exit(false);

        Item.Get(ProdOrderComponent."Item No.");

        if SKU.Get(ProdOrderComponent."Location Code", ProdOrderComponent."Item No.", ProdOrderComponent."Variant Code") then begin
            Description2 := SKU."Description 2";
            MakeProdOrder :=
              (SKU."Replenishment System" = SKU."Replenishment System"::"Prod. Order") and
              (SKU."Manufacturing Policy" = SKU."Manufacturing Policy"::"Make-to-Order");
        end else begin
            Description2 := Item."Description 2";
            MakeProdOrder :=
              (Item."Replenishment System" = Item."Replenishment System"::"Prod. Order") and
              (Item."Manufacturing Policy" = Item."Manufacturing Policy"::"Make-to-Order");
        end;

        OnCheckMakeOrderLineBeforeIf(ProdOrder, ProdOrderLine2, ProdOrderComponent, MakeProdOrder);

        if not MakeProdOrder then
            exit(false);

        InitProdOrderLine(ProdOrderComponent."Item No.", ProdOrderComponent."Variant Code", ProdOrderComponent."Location Code");
        ProdOrderLine.Validate("Unit of Measure Code", ProdOrderComponent."Unit of Measure Code");
        ProdOrderLine."Qty. per Unit of Measure" := ProdOrderComponent."Qty. per Unit of Measure";
        ProdOrderLine."Bin Code" := ProdOrderComponent."Bin Code";
        ProdOrderLine.Description := ProdOrderComponent.Description;
        ProdOrderLine."Description 2" := Description2;
        ProdOrderComponent.CalcFields("Reserved Quantity");
        ProdOrderLine.Validate(Quantity, ProdOrderComponent."Expected Quantity" - ProdOrderComponent."Reserved Quantity");
        if ProdOrderLine."Quantity (Base)" = 0 then
            exit(false);
        ProdOrderLine."Planning Level Code" := ProdOrderComponent."Planning Level Code";
        ProdOrderLine."Due Date" := ProdOrderComponent."Due Date";
        ProdOrderLine."Ending Date" := ProdOrderComponent."Due Date";
        ProdOrderLine."Ending Time" := ProdOrderComponent."Due Time";
        ProdOrderLine.UpdateDatetime();
        // this InsertNew is responsible for controlling if same POLine is added up or new POLine is created
        InsertNew := InsertNew and (ProdOrderComponent."Planning Level Code" > 1);

        OnCheckMakeOrderLineBeforeInsert(ProdOrderLine, ProdOrderComponent);
        Inserted := InsertProdOrderLine();
        if MultiLevel then
            if Inserted then
                CalcProdOrder.Calculate(ProdOrderLine, Direction::Backward, true, true, true, LetDueDateDecrease)
            else begin
                CalcProdOrder.Recalculate(ProdOrderLine, Direction::Backward, LetDueDateDecrease);
                if ProdOrderLine."Line No." < ProdOrderComponent."Prod. Order Line No." then
                    UpdateProdOrderLine(ProdOrderLine, Direction, LetDueDateDecrease);
            end
        else
            exit(false);
        ProdOrderComponent."Supplied-by Line No." := ProdOrderLine."Line No.";
        ProdOrderComponent.Modify();
        exit(true);
    end;

    local procedure ReserveMultiLevelStructure(var ProdOrderComp2: Record "Prod. Order Component")
    var
        ProdOrderComp3: Record "Prod. Order Component";
        ProdOrderLine3: Record "Prod. Order Line";
        ProdOrderCompReserve: Codeunit "Prod. Order Comp.-Reserve";
    begin
        // beterna CLI 26.07.19 aus COD99000787
        ProdOrderComp3.Copy(ProdOrderComp2);
        ProdOrderComp3.SetCurrentKey(Status, "Prod. Order No.", "Prod. Order Line No.", "Due Date");
        ProdOrderComp3.SetFilter("Supplied-by Line No.", '<>0');
        if ProdOrderComp3.Find('+') then
            repeat
                if ProdOrderLine3.Get(
                     ProdOrderComp3.Status, ProdOrderComp3."Prod. Order No.", ProdOrderComp3."Supplied-by Line No.")
                then begin
                    ProdOrderComp3.CalcFields("Reserved Quantity", "Reserved Qty. (Base)");
                    ProdOrderCompReserve.BindToProdOrder(ProdOrderComp3, ProdOrderLine3,
                      ProdOrderComp3."Remaining Quantity" - ProdOrderComp3."Reserved Quantity",
                      ProdOrderComp3."Remaining Qty. (Base)" - ProdOrderComp3."Reserved Qty. (Base)");
                    OnAfterReserveMultiLevelStructureComp(ProdOrderLine3, ProdOrderComp3);
                end;
            until ProdOrderComp3.Next(-1) = 0;
    end;

    procedure CopyDimFromSalesLine(SalesLine: Record "Sales Line"; var ProdOrderLine: Record "Prod. Order Line")
    begin
        // beterna CLI 26.07.19 aus COD99000787
        ProdOrderLine."Shortcut Dimension 1 Code" := SalesLine."Shortcut Dimension 1 Code";
        ProdOrderLine."Shortcut Dimension 2 Code" := SalesLine."Shortcut Dimension 2 Code";
        ProdOrderLine."Dimension Set ID" := SalesLine."Dimension Set ID";
    end;

    procedure SetSalesLine(SalesLine2: Record "Sales Line")
    begin
        // beterna CLI 26.07.19 aus COD99000787
        SalesLineGlobal := SalesLine2;
        SalesLineIsSet := true;
    end;

    local procedure AdjustDateAndTime(var ProdOrderLine3: Record "Prod. Order Line"; DueDate: Date; EndingDate: Date; EndingTime: Time)
    begin
        // beterna CLI 26.07.19 aus COD99000787
        if ProdOrderLine3."Due Date" > DueDate then
            ProdOrderLine3."Due Date" := DueDate;

        if ProdOrderLine3."Ending Date" > EndingDate then begin
            ProdOrderLine3."Ending Date" := EndingDate;
            ProdOrderLine3."Ending Time" := EndingTime;
        end else
            if (ProdOrderLine3."Ending Date" = EndingDate) and
               (ProdOrderLine3."Ending Time" > EndingTime)
            then
                ProdOrderLine3."Ending Time" := EndingTime;
        ProdOrderLine3.UpdateDatetime();
    end;

    local procedure UpdateCompPlanningLevel(ProdOrderLine3: Record "Prod. Order Line")
    var
        ProdOrderComp3: Record "Prod. Order Component";
    begin
        // beterna CLI 26.07.19 aus COD99000787
        // update planning level code of component
        ProdOrderComp3.SetRange(Status, ProdOrderLine3.Status);
        ProdOrderComp3.SetRange("Prod. Order No.", ProdOrderLine3."Prod. Order No.");
        ProdOrderComp3.SetRange("Prod. Order Line No.", ProdOrderLine3."Line No.");
        ProdOrderComp3.SetFilter("Planning Level Code", '>0');
        if ProdOrderComp3.FindSet(true) then
            repeat
                ProdOrderComp3."Planning Level Code" := ProdOrderLine3."Planning Level Code" + 1;
                ProdOrderComp3.Modify();
            until ProdOrderComp3.Next() = 0;
    end;

    local procedure UpdateProdOrderLine(var ProdOrderLine: Record "Prod. Order Line"; Direction: Option Forward,Backward; LetDueDateDecrease: Boolean)
    var
        ProdOrderLine3: Record "Prod. Order Line";
        ProdOrderComp3: Record "Prod. Order Component";
    begin
        // beterna CLI 26.07.19 aus COD99000787
        ProdOrderComp3.SetRange(Status, ProdOrderLine.Status);
        ProdOrderComp3.SetRange("Prod. Order No.", ProdOrderLine."Prod. Order No.");
        ProdOrderComp3.SetRange("Prod. Order Line No.", ProdOrderLine."Line No.");
        if ProdOrderComp3.FindSet() then
            repeat
                ProdOrderLine3.CopyFilters(ProdOrderLine);
                ProdOrderLine3.SetRange("Item No.", ProdOrderComp3."Item No.");
                ProdOrderLine3.SetRange("Variant Code", ProdOrderComp3."Variant Code");
                if ProdOrderLine3.FindFirst() then begin
                    ProdOrderComp3.CalcFields("Reserved Quantity");
                    TempOldProdOrderComp.Get(ProdOrderComp3.Status, ProdOrderComp3."Prod. Order No.",
                      ProdOrderComp3."Prod. Order Line No.", ProdOrderComp3."Line No.");
                    ProdOrderLine3.Validate(Quantity,
                      ProdOrderLine3.Quantity - TempOldProdOrderComp."Expected Quantity" +
                      ProdOrderComp3."Expected Quantity" - ProdOrderComp3."Reserved Quantity");
                    if ProdOrderLine3."Planning Level Code" < ProdOrderComp3."Planning Level Code" then
                        ProdOrderLine3."Planning Level Code" := ProdOrderComp3."Planning Level Code";
                    AdjustDateAndTime(ProdOrderLine3, ProdOrderComp3."Due Date", ProdOrderComp3."Due Date", ProdOrderComp3."Due Time");
                    UpdateCompPlanningLevel(ProdOrderLine3);
                    CalcProdOrder.Recalculate(ProdOrderLine3, Direction::Backward, LetDueDateDecrease);
                    ProdOrderLine3.Modify();
                end;
            until ProdOrderComp3.Next() = 0;
        TempOldProdOrderComp.DeleteAll();

        OnAfterUpdateProdOrderLine(ProdOrderLine, Direction, LetDueDateDecrease);
    end;

    local procedure CopyProdOrderCompToTemp(ProdOrderLine3: Record "Prod. Order Line")
    var
        ProdOrderComp2: Record "Prod. Order Component";
    begin
        // beterna CLI 26.07.19 aus COD99000787
        TempOldProdOrderComp.DeleteAll();
        ProdOrderComp2.SetRange(Status, ProdOrderLine3.Status);
        ProdOrderComp2.SetRange("Prod. Order No.", ProdOrderLine3."Prod. Order No.");
        ProdOrderComp2.SetRange("Prod. Order Line No.", ProdOrderLine3."Line No.");
        if ProdOrderComp2.FindSet() then
            repeat
                TempOldProdOrderComp := ProdOrderComp2;
                TempOldProdOrderComp.Insert();
            until ProdOrderComp2.Next() = 0;
    end;

    local procedure IsReplSystemProdOrder(ItemNo: Code[20]; VariantCode: Code[10]; LocationCode: Code[10]): Boolean
    var
        SKU: Record "Stockkeeping Unit";
        Item: Record Item;
    begin
        // beterna CLI 26.07.19 aus COD99000787
        if SKU.Get(LocationCode, ItemNo, VariantCode) then
            exit(SKU."Replenishment System" = SKU."Replenishment System"::"Prod. Order");

        Item.Get(ItemNo);
        exit(Item."Replenishment System" = Item."Replenishment System"::"Prod. Order");
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInitProdOrderLine(var ProdOrderLine: Record "Prod. Order Line"; ProdOrder: Record "Production Order")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterProdOrderLineInsert(var ProdOrder: Record "Production Order"; var ProdOrderLine: Record "Prod. Order Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterProcessProdOrderLine(var ProdOrderLine: Record "Prod. Order Line"; Direction: Option Forward,Backward; LetDueDateDecrease: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterReserveMultiLevelStructureComp(var ProdOrderLine: Record "Prod. Order Line"; var ProdOrderComponent: Record "Prod. Order Component")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterUpdateProdOrderLine(var ProdOrderLine: Record "Prod. Order Line"; Direction: Option Forward,Backward; LetDueDateDecrease: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInsertProdOrderLine(var ProdOrderLine: Record "Prod. Order Line"; var ProdOrderLine3: Record "Prod. Order Line"; InsertNew: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeProcessProdOrderLine(var ProdOrderLine: Record "Prod. Order Line"; ProductionOrder: Record "Production Order"; Direction: Option Forward,Backward; LetDueDateDecrease: Boolean; var ErrorOccured: Boolean; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeProdOrderLineInsert(var ProdOrderLine: Record "Prod. Order Line"; var ProductionOrder: Record "Production Order"; SalesLineIsSet: Boolean; var SalesLine: Record "Sales Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeProdOrderLine3Modify(var ProdOrderLine3: Record "Prod. Order Line"; ProdOrderLine: Record "Prod. Order Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCopyFromFamilyOnBeforeInsertProdOrderLine(var ProdOrderLine: Record "Prod. Order Line"; FamilyLine: Record "Family Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCopyFromSalesOrderOnBeforeTempSalesPlanLine_LTTInsert(var SalesLine: Record "Sales Line"; SalesPlanningLine: Record "Sales Planning Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCopyFromSalesOrderOnBeforeProdOrderLineModify(var ProdOrderLine: Record "Prod. Order Line"; SalesLine: Record "Sales Line"; SalesPlanningLine: Record "Sales Planning Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInitProdOrderLineAfterVariantCode(var ProdOrderLine: Record "Prod. Order Line"; VariantCode: Code[10])
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInitProdOrderLineAfterScrap(var ProdOrderLine: Record "Prod. Order Line"; var ProductionOrder: Record "Production Order")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnInitProdOrderLineBeforeAssignItemNo(var ProdOrderLine: Record "Prod. Order Line"; ItemNo: Code[20]; VariantCode: Code[10]; LocationCode: Code[10])
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCheckMakeOrderLineBeforeIf(var ProductionOrder: Record "Production Order"; var ProdOrderLine: Record "Prod. Order Line"; var ProdOrderComponent: Record "Prod. Order Component"; var MakeProdOrder: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCheckMakeOrderLineBeforeInsert(var ProdOrderLine: Record "Prod. Order Line"; var ProdOrderComponent: Record "Prod. Order Component")
    begin
    end;
}

