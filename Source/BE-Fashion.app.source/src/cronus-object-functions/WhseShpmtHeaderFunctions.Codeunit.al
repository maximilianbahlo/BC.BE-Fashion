codeunit 5079426 "Whse. Shpmt. Header Functions"
{
    // beterna CLI 05.03.19 Objekt angelegt, Code-Isolierung: Code aus COD12 ausgelagert
    // beterna CLI 30.07.19 Code-Isolierung: - FN-Funktionen aus TAB7320 "Warehouse Shipment Header" eingefügt:
    //                                             - FillWhseShpmtHeaderFields_FN
    //                                             - DeletePackages_FN
    //                                             - CalcDeliveryStatus_FN
    //                                             - FillWhseShpmtHeaderFieldsTrans_FN
    //                                             - UpdateWhsShptLines_FN
    //                                             - DeleteWhseShipFreightCost_FN
    //                                             - GetPickingZone_FN
    //                                       - Kommentare aus TAB7320 "Warehouse Shipment Header" eingefügt:
    //                                             - BEDAV LT 18.07.14 FillWhseShpmtHeaderFields_FN: Zusteller/-transport von Auftragskopf, da bei Zuteilung Suche nach WA Kopf mit diesen Feldern
    //                                             - BEDAV FL 24.06.15 Feld 5079201, inkl. Zuweisung
    //                                             - Fashion WHS 14.03.16 Fkt. GetPickingZone(rec);
    //                                             - BEDAV SF 26.02.16 DeleteWhseShipFreightCost_FN  + Aufruf Delete Trigger
    //                                             - BEDAV SF 15.03.16 new fields 5079300..5079307, Vorauszahlung
    // beterna CLI 23.08.19 Code-Isolierung: FN-Code aus TAB7320 "Warehouse Shipment Header" ausgelagert
    // beterna KWE 26.08.2019 - "OnAfterValidateShippingAgentCode_FN", "OnBeforeValidateShippingAgentServiceCode_FN",
    //                          "OnAfterDelete_FN" aus TAB7320 ausgelagert


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure FindAndSetWhsShipFromCustLedgerEntry(var DtldCustLedgEntry_PT: Record "Detailed Cust. Ledg. Entry")
    var
        PrepaymentFNMgt_LC: Codeunit "Prepayment FN Mgt.";
    begin
        // beterna CLI 05.03.19
        PrepaymentFNMgt_LC.FindAndSetWhsShipFromCustLedgerEntry(DtldCustLedgEntry_PT."Cust. Ledger Entry No.");  // Fashion BEDAV SF 16.03.16
    end;

    [Scope('OnPrem')]
    procedure FillWhseShpmtHeaderFields_FN(var WhseShpmtHeader_PT: Record "Warehouse Shipment Header"; SalesLine_PT: Record "Sales Line")
    var
        SalesHeader_LT: Record "Sales Header";
        PaymentMethod_LT: Record "Payment Method";
    begin
        // beterna CLI 30.07.19
        SalesHeader_LT.Get(SalesLine_PT."Document Type", SalesLine_PT."Document No.");

        WhseShpmtHeader_PT."Payment Terms Code" := SalesHeader_LT."Payment Terms Code";
        WhseShpmtHeader_PT."Payment Method Code" := SalesHeader_LT."Payment Method Code";
        WhseShpmtHeader_PT."Currency Code" := SalesHeader_LT."Currency Code";
        WhseShpmtHeader_PT."Ship-to Code" := SalesHeader_LT."Ship-to Code";

        WhseShpmtHeader_PT."Shipping Agent Code" := SalesHeader_LT."Shipping Agent Code";  //BEDAV LT 18.07.14 SalesHeader_LT statt SalesLine_PT
        WhseShpmtHeader_PT."Shipping Agent Service Code" := SalesHeader_LT."Shipping Agent Service Code";  //BEDAV LT 18.07.14 SalesHeader_LT statt SalesLine_PT
        WhseShpmtHeader_PT."Shipment Date" := SalesLine_PT."Shipment Date";
        WhseShpmtHeader_PT."Shipment Method Code" := SalesHeader_LT."Shipment Method Code";

        WhseShpmtHeader_PT."Source Type" := Database::"Sales Line";
        WhseShpmtHeader_PT."Source Subtype" := SalesLine_PT."Document Type".AsInteger();
        WhseShpmtHeader_PT."Source Document" := WhseShpmtHeader_PT."Source Document"::"Sales Order";
        WhseShpmtHeader_PT."Source No." := SalesLine_PT."Document No.";

        WhseShpmtHeader_PT."Ship-to Code" := SalesHeader_LT."Ship-to Code";
        WhseShpmtHeader_PT."Ship-to Name" := SalesHeader_LT."Ship-to Name";
        WhseShpmtHeader_PT."Ship-to Name 2" := SalesHeader_LT."Ship-to Name 2";
        WhseShpmtHeader_PT."Ship-to Address" := SalesHeader_LT."Ship-to Address";
        WhseShpmtHeader_PT."Ship-to Address 2" := SalesHeader_LT."Ship-to Address 2";
        WhseShpmtHeader_PT."Ship-to City" := SalesHeader_LT."Ship-to City";
        WhseShpmtHeader_PT."Ship-to Contact" := SalesHeader_LT."Ship-to Contact";
        WhseShpmtHeader_PT."Ship-to Post Code" := SalesHeader_LT."Ship-to Post Code";
        WhseShpmtHeader_PT."Ship-to County" := SalesHeader_LT."Ship-to County";
        WhseShpmtHeader_PT."Ship-to Country/Region Code" := SalesHeader_LT."Ship-to Country/Region Code";

        WhseShpmtHeader_PT."Per Order one Whs.Shipment" := SalesHeader_LT."Per Order one Whs.Shipment";  // BEDAV LT 27.04.15
        WhseShpmtHeader_PT."Prepayment Necessary" := SalesHeader_LT."Prepayment %" > 0;  // BEDAV SF 15.03.16


        // BEDAV FL 24.03.16...
        if SalesHeader_LT."Payment Method Code" <> '' then begin
            PaymentMethod_LT.Reset();
            PaymentMethod_LT.Get(SalesHeader_LT."Payment Method Code");
            WhseShpmtHeader_PT."Charge forward" := PaymentMethod_LT."Is COD";
        end;
        // ...BEDAV FL 24.03.16
    end;

    [Scope('OnPrem')]
    procedure DeletePackages_FN(WhseShpmtHeader_PT: Record "Warehouse Shipment Header")
    var
        PackageHeader_LT: Record "Package Header";
    begin
        // beterna CLI 30.07.19
        PackageHeader_LT.Reset();
        PackageHeader_LT.SetCurrentKey("Shipment No.");
        PackageHeader_LT.SetRange("Shipment No.", WhseShpmtHeader_PT."No.");
        if not PackageHeader_LT.IsEmpty() then
            PackageHeader_LT.DeleteAll(true);
    end;

    [Scope('OnPrem')]
    procedure CalcDeliveryStatus_FN(WhseShipmentHeader_PT: Record "Warehouse Shipment Header"; var TotalOrderAmtLCY_P: Decimal; var TotalOrderAmtWorkdateLCY_P: Decimal; var OtherAllocatedAmtLCY_P: Decimal; var NotAllocOrdersDueLCY_P: Decimal) DeliveryStatus_R: Decimal
    var
        SalesLine_LT: Record "Sales Line";
        WhseShipmentLine_LT: Record "Warehouse Shipment Line";
        DeliveryAmountLCY_L: Decimal;
    begin
        // beterna CLI 30.07.19
        DeliveryStatus_R := 0;

        // Total Outstanding Order Amount
        TotalOrderAmtLCY_P := 0;
        SalesLine_LT.Reset();
        SalesLine_LT.SetCurrentKey("Sell-to Customer No.", Type, "Shipment Date", "Order Date", "Document Type");
        SalesLine_LT.SetRange("Document Type", SalesLine_LT."Document Type"::Order);
        SalesLine_LT.SetRange("Sell-to Customer No.", WhseShipmentHeader_PT."Destination No.");
        SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
        if not SalesLine_LT.IsEmpty() then begin
            SalesLine_LT.CalcSums("Net Outstanding Amount (LCY)");
            TotalOrderAmtLCY_P := SalesLine_LT."Net Outstanding Amount (LCY)";
        end;

        // Total Outstanding Order Amount upto workdate
        TotalOrderAmtWorkdateLCY_P := 0;
        SalesLine_LT.SetRange("Shipment Date", 0D, WorkDate());
        if not SalesLine_LT.IsEmpty() then begin
            SalesLine_LT.CalcSums("Net Outstanding Amount (LCY)");
            TotalOrderAmtWorkdateLCY_P := SalesLine_LT."Net Outstanding Amount (LCY)";
        end;

        // This shipment
        DeliveryAmountLCY_L := 0;
        WhseShipmentHeader_PT.CalcFields("Total Amount (LCY)");
        DeliveryAmountLCY_L := WhseShipmentHeader_PT."Total Amount (LCY)";

        // All Shipments include this
        OtherAllocatedAmtLCY_P := 0;
        WhseShipmentLine_LT.Reset();
        WhseShipmentLine_LT.SetCurrentKey("Destination No.", "Destination Type", "Source Type", "Source Subtype");
        WhseShipmentLine_LT.SetRange("Source Type", WhseShipmentHeader_PT."Source Type");
        WhseShipmentLine_LT.SetRange("Source Subtype", WhseShipmentHeader_PT."Source Subtype");
        WhseShipmentLine_LT.SetRange("Destination Type", WhseShipmentHeader_PT."Destination Type");
        WhseShipmentLine_LT.SetRange("Destination No.", WhseShipmentHeader_PT."Destination No.");
        if not WhseShipmentLine_LT.IsEmpty() then begin
            WhseShipmentLine_LT.CalcSums("Amount (LCY)");
            OtherAllocatedAmtLCY_P := WhseShipmentLine_LT."Amount (LCY)" - DeliveryAmountLCY_L;
        end;

        // Not allocated shipments
        NotAllocOrdersDueLCY_P := TotalOrderAmtWorkdateLCY_P - OtherAllocatedAmtLCY_P;
        if NotAllocOrdersDueLCY_P <> 0 then
            DeliveryStatus_R := DeliveryAmountLCY_L / NotAllocOrdersDueLCY_P
        else
            if DeliveryAmountLCY_L > 0 then
                DeliveryStatus_R := 1;
    end;

    [Scope('OnPrem')]
    procedure FillWhseShpmtHeaderFieldsTrans_FN(var WhseShpmtHeader_PT: Record "Warehouse Shipment Header"; TransferLine_PT: Record "Transfer Line")
    var
        TransferHeader_LT: Record "Transfer Header";
    begin
        // beterna CLI 30.07.19
        TransferHeader_LT.Get(TransferLine_PT."Document No.");

        WhseShpmtHeader_PT."Shipping Agent Code" := TransferLine_PT."Shipping Agent Code";
        WhseShpmtHeader_PT."Shipping Agent Service Code" := TransferLine_PT."Shipping Agent Service Code";
        WhseShpmtHeader_PT."Shipment Date" := TransferLine_PT."Shipment Date";
        WhseShpmtHeader_PT."Shipment Method Code" := TransferHeader_LT."Shipment Method Code";

        WhseShpmtHeader_PT."Source Type" := Database::"Transfer Line";
        WhseShpmtHeader_PT."Source Subtype" := 0;
        WhseShpmtHeader_PT."Source Document" := WhseShpmtHeader_PT."Source Document"::"Outbound Transfer";
        // statt: WhseShpmtHeader_PT."No." := TransferLine_PT."Document No.";
        WhseShpmtHeader_PT."Source No." := TransferLine_PT."Document No.";

        WhseShpmtHeader_PT."Ship-to Code" := '';
        WhseShpmtHeader_PT."Ship-to Name" := TransferHeader_LT."Transfer-to Name";
        WhseShpmtHeader_PT."Ship-to Name 2" := TransferHeader_LT."Transfer-to Name 2";
        WhseShpmtHeader_PT."Ship-to Address" := TransferHeader_LT."Transfer-to Address";
        WhseShpmtHeader_PT."Ship-to Address 2" := TransferHeader_LT."Transfer-to Address 2";
        WhseShpmtHeader_PT."Ship-to City" := TransferHeader_LT."Transfer-to City";
        WhseShpmtHeader_PT."Ship-to Contact" := TransferHeader_LT."Transfer-to Contact";
        WhseShpmtHeader_PT."Ship-to Post Code" := TransferHeader_LT."Transfer-to Post Code";
        WhseShpmtHeader_PT."Ship-to County" := TransferHeader_LT."Transfer-to County";
        WhseShpmtHeader_PT."Ship-to Country/Region Code" := TransferHeader_LT."Trsf.-to Country/Region Code";
    end;

    [Scope('OnPrem')]
    procedure UpdateWhsShptLines_FN(WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header"; FieldNo_P: Integer)
    var
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
    begin
        // Fashion WHS...
        WarehouseShipmentLine_LT.Reset();
        WarehouseShipmentLine_LT.SetRange("No.", WarehouseShipmentHeader_PT."No.");
        if WarehouseShipmentLine_LT.FindSet(true, false) then
            repeat
                case FieldNo_P of
                    WarehouseShipmentHeader_PT.FieldNo("Zone for Picking"):
                        WarehouseShipmentLine_LT.Validate("Zone for Picking", WarehouseShipmentHeader_PT."Zone for Picking");
                    WarehouseShipmentHeader_PT.FieldNo("Assigned User ID"):
                        WarehouseShipmentLine_LT.Validate("Assigned User ID", WarehouseShipmentHeader_PT."Assigned User ID");
                end;
                WarehouseShipmentLine_LT.Modify();
            until WarehouseShipmentLine_LT.Next() = 0;
        // ...Fashion WHs
    end;

    [Scope('OnPrem')]
    procedure DeleteWhseShipFreightCost_FN(WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header")
    var
        WhseShipFreightCost_LT: Record "Whse. Additional Costs";
    begin
        // beterna CLI 30.07.19

        // BEDAV SF 26.02.16
        WhseShipFreightCost_LT.Reset();
        WhseShipFreightCost_LT.SetRange("Warehouse Shipment No.", WarehouseShipmentHeader_PT."No.");
        if not WhseShipFreightCost_LT.IsEmpty() then
            WhseShipFreightCost_LT.DeleteAll(true);
    end;

    [Scope('OnPrem')]
    procedure GetPickingZone_FN(var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header")
    var
        Zone_LT: Record Zone;
    begin
        // beterna CLI 30.07.19
        // Fashion WHS 14.03.16...
        Zone_LT.Reset();
        Zone_LT.SetRange("Location Code", WarehouseShipmentHeader_PT."Location Code");
        Zone_LT.SetRange("Picking Zone", true);
        if Zone_LT.FindFirst() then
            WarehouseShipmentHeader_PT."Zone for Picking" := Zone_LT.Code
        else
            WarehouseShipmentHeader_PT."Zone for Picking" := '';
        // ...Fashion WHS 14.03.16
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateLocationCode_FN(var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header")
    var
        WhseShpmtHeaderFunctions_LC: Codeunit "Whse. Shpmt. Header Functions";
    begin
        // beterna CLI 23.08.19 aus TAB7320 "Warehouse Shipment Header" Location Code OnValidate
        // Fashion WHS 14.03.16...
        WhseShpmtHeaderFunctions_LC.GetPickingZone_FN(WarehouseShipmentHeader_PT);
        // ...Fashion WHS 14.03.16
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateAssignedUserID_FN(var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header"; CurrFieldNo_P: Integer)
    var
        WhseShpmtHeaderFunctions_LC: Codeunit "Whse. Shpmt. Header Functions";
    begin
        // beterna CLI 23.08.19 aus TAB7320 "Warehouse Shipment Header" Assignde User ID OnValidate
        // Fashion WHS...
        WhseShpmtHeaderFunctions_LC.UpdateWhsShptLines_FN(WarehouseShipmentHeader_PT, CurrFieldNo_P);
        // ...Fashion WHS
    end;

    [Scope('OnPrem')]
    procedure OnAfterValidateShippingAgentCode_FN(var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header"; var xWarehouseShipmentHeader_PT: Record "Warehouse Shipment Header"; CurrFieldNo_P: Integer)
    var
        PackageHeader_LT: Record "Package Header";
    begin
        // beterna KWE 26.08.2019
        // Übernommen aus TAB7320 "Warehouse Shipment Header" Shipping Agent Code - OnValidate().

        with WarehouseShipmentHeader_PT do begin
            // FASHION BEDAV FL 26.04.16...
            PackageHeader_LT.UpdatePackageFieldsFromWhseShipment(WarehouseShipmentHeader_PT, FieldNo("Shipping Agent Code"));
            PackageHeader_LT.UpdatePackageFieldsFromWhseShipment(WarehouseShipmentHeader_PT, FieldNo("Shipping Agent Service Code"));
            // ... FASHION BEDAV FL 26.04.16
        end;
    end;

    [Scope('OnPrem')]
    procedure OnBeforeValidateShippingAgentServiceCode_FN(var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header"; var xWarehouseShipmentHeader_PT: Record "Warehouse Shipment Header"; CurrFieldNo_P: Integer)
    var
        PackageHeader_LT: Record "Package Header";
    begin
        // beterna KWE 26.08.2019
        // Übernommen aus TAB7320 "Warehouse Shipment Header" Shipping Agent Service Code - OnValidate().

        with WarehouseShipmentHeader_PT do
            // FASHION BEDAV FL 26.04.16...
            PackageHeader_LT.UpdatePackageFieldsFromWhseShipment(WarehouseShipmentHeader_PT, FieldNo("Shipping Agent Service Code"));
        // ... FASHION BEDAV FL 26.04.16
    end;

    [Scope('OnPrem')]
    procedure OnAfterDelete_FN(var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header")
    var
        PrepaymentFNMgt_LC: Codeunit "Prepayment FN Mgt.";
        WhseShpmtHeaderFunctions_LC: Codeunit "Whse. Shpmt. Header Functions";
        ExistingPrepaymentsErr: Label 'Whse. Shipment %1 cannot be deleted, because there are exists Prepayments.', Comment = '%1';
    begin
        // beterna KWE 26.08.2019
        // Übernommen aus TAB7320 "Warehouse Shipment Header" OnDelete().

        with WarehouseShipmentHeader_PT do begin
            WhseShpmtHeaderFunctions_LC.DeletePackages_FN(WarehouseShipmentHeader_PT);
            WhseShpmtHeaderFunctions_LC.DeleteWhseShipFreightCost_FN(WarehouseShipmentHeader_PT);  // BEDAV SF 26.02.16

            // BEDAV SF 15.03.16...
            if not PrepaymentFNMgt_LC.CheckAllowDeleteWhseShipment(WarehouseShipmentHeader_PT) then
                Error(ExistingPrepaymentsErr, "No.");
            // ...BEDAV SF 15.03.16

            DeleteWarehouseActivityHeaders(WarehouseShipmentHeader_PT);
        end;
    end;

    [Scope('OnPrem')]
    procedure FillFNFieldsInWhseShptHeader(var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; var WarehouseRequest: Record "Warehouse Request"; SalesLine: Record "Sales Line"; TransferLine: Record "Transfer Line")
    var
        WhseShpmtHeaderFunctions_LC: Codeunit "Whse. Shpmt. Header Functions";
    begin
        // beterna SKe 29.01.2020
        // Fill FN fields in Warehouse Shipment Header
        if WarehouseRequest."Destination No." <> '' then begin
            WarehouseShipmentHeader."Destination Type" := WarehouseRequest."Destination Type";
            WarehouseShipmentHeader."Destination No." := WarehouseRequest."Destination No.";
        end;

        if SalesLine."Document No." <> '' then // Source Doc is Sales Header
            WhseShpmtHeaderFunctions_LC.FillWhseShpmtHeaderFields_FN(WarehouseShipmentHeader, SalesLine);

        if TransferLine."Document No." <> '' then  // Source Doc is Transfer Header
            WhseShpmtHeaderFunctions_LC.FillWhseShpmtHeaderFieldsTrans_FN(WarehouseShipmentHeader, TransferLine);
    end;

    procedure DeleteWarehouseActivityHeaders(WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header")
    var
        WarehouseActivityHeader_LT: Record "Warehouse Activity Header";
        WarehouseActivityHeader_LTT: Record "Warehouse Activity Header" temporary;
        WarehouseActivityLine_LT: Record "Warehouse Activity Line";
    begin
        // beterna SFI 18.04.20
        // Beim Buchen WA wird per FN Einrichtung der WA gelöscht, aber offene Kommissionierbelege werden nicht gelöscht.
        // Daher über Zeilen gehen und löschen. Danach prüfen, ob Kopf keine Zeilen mehr hat.
        // Es können in einem Kommissionierbeleg mehrere WAs enthalten sein
        WarehouseActivityLine_LT.Reset();
        WarehouseActivityLine_LT.SetCurrentKey("Whse. Document No.", "Whse. Document Type", "Activity Type", "Whse. Document Line No.", "Action Type", "Unit of Measure Code", "Original Breakbulk", "Breakbulk No.", "Lot No.", "Serial No.", "Assemble to Order");
        WarehouseActivityLine_LT.SetRange("Whse. Document No.", WarehouseShipmentHeader_PT."No.");
        WarehouseActivityLine_LT.SetRange("Whse. Document Type", WarehouseActivityLine_LT."Whse. Document Type"::Shipment);
        if WarehouseActivityLine_LT.FindSet(true, true) then begin
            WarehouseActivityHeader_LTT.Reset();
            WarehouseActivityHeader_LTT.DeleteAll();
            repeat
                if not WarehouseActivityHeader_LTT.Get(WarehouseActivityLine_LT."Activity Type", WarehouseActivityLine_LT."No.") then begin
                    WarehouseActivityHeader_LTT.Init();
                    WarehouseActivityHeader_LTT.Type := WarehouseActivityLine_LT."Activity Type";
                    WarehouseActivityHeader_LTT."No." := WarehouseActivityLine_LT."No.";
                    WarehouseActivityHeader_LTT.Insert();
                end;
                WarehouseActivityLine_LT.Delete(true);

            until WarehouseActivityLine_LT.Next() = 0;
            //Kopf prüfen ob leer, dann auch löschen
            WarehouseActivityHeader_LTT.Reset();
            WarehouseActivityHeader_LTT.FindSet(false, false);
            repeat
                WarehouseActivityLine_LT.Reset();
                WarehouseActivityLine_LT.SetRange("Activity Type", WarehouseActivityHeader_LTT.Type);
                WarehouseActivityLine_LT.SetRange("No.", WarehouseActivityHeader_LTT."No.");
                if WarehouseActivityLine_LT.IsEmpty then begin
                    WarehouseActivityHeader_LT.Get(WarehouseActivityHeader_LTT.Type, WarehouseActivityHeader_LTT."No.");
                    WarehouseActivityHeader_LT.Delete(true);
                end;
            until WarehouseActivityHeader_LTT.Next() = 0;
        end;
    end;
}

