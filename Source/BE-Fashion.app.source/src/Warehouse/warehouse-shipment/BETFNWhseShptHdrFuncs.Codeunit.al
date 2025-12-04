/// <summary>
/// [warehouse-shipment]
/// Modules: 
/// </summary>
codeunit 5079426 "BET FN Whse Shpt Hdr Funcs"
{
    Access = Public;
    Permissions = tabledata "BET FN Package Header" = rd,
                      tabledata "BET FN Sales Channel" = r,
                      tabledata "BET FN Warehouse Add Cst" = rd,
                      tabledata "Payment Method" = r,
                      tabledata "Sales Header" = r,
                      tabledata "Sales Line" = r,
                      tabledata "Transfer Header" = r,
                      tabledata "Warehouse Activity Header" = rid,
                      tabledata "Warehouse Activity Line" = rd,
                      tabledata "Warehouse Shipment Header" = rm,
                      tabledata "Warehouse Shipment Line" = rm,
                      tabledata "Zone" = r;

    /// <summary>
    /// FindAndSetWhsShipFromCustLedgerEntry.
    /// </summary>
    /// <param name="DtldCustLedgEntry_PT">VAR Record "Detailed Cust. Ledg. Entry".</param>
    procedure FindAndSetWhsShipFromCustLedgerEntry(var DtldCustLedgEntry_PT: Record "Detailed Cust. Ledg. Entry")
    var
        PrepaymentFNMgt_LC: Codeunit "BET FN Prepayment Fashion Mgt";
    begin
        PrepaymentFNMgt_LC.FindAndSetWhsShipFromCustLedgerEntry(DtldCustLedgEntry_PT."Cust. Ledger Entry No.");
    end;

    /// <summary>
    /// FillWhseShpmtHeaderFields_FN.
    /// </summary>
    /// <param name="WhseShpmtHeader_PT">VAR Record "Warehouse Shipment Header".</param>
    /// <param name="SalesLine_PT">Record "Sales Line".</param>
    procedure FillWhseShpmtHeaderFields_FN(var WhseShpmtHeader_PT: Record "Warehouse Shipment Header"; SalesLine_PT: Record "Sales Line")
    var
        BETFNSalesChannel: Record "BET FN Sales Channel";
        PaymentMethod_LT: Record "Payment Method";
        SalesHeader_LT: Record "Sales Header";
        BETFNValueAddedServMgt: Codeunit "BET FN Value Added Serv. Mgt.";
    begin
        SalesHeader_LT.Get(SalesLine_PT."Document Type", SalesLine_PT."Document No.");

        WhseShpmtHeader_PT."BET FN Bill-to Customer No." := SalesHeader_LT."Bill-to Customer No.";

        WhseShpmtHeader_PT."BET FN Payment Terms Code" := SalesHeader_LT."Payment Terms Code";
        WhseShpmtHeader_PT."BET FN Payment Method Code" := SalesHeader_LT."Payment Method Code";
        WhseShpmtHeader_PT."BET FN Currency Code" := SalesHeader_LT."Currency Code";
        WhseShpmtHeader_PT."BET FN Ship To Code" := SalesHeader_LT."Ship-to Code";

        WhseShpmtHeader_PT."Shipping Agent Code" := SalesHeader_LT."Shipping Agent Code";
        WhseShpmtHeader_PT."Shipping Agent Service Code" := SalesHeader_LT."Shipping Agent Service Code";
        WhseShpmtHeader_PT."Shipment Date" := SalesLine_PT."Shipment Date";
        WhseShpmtHeader_PT."Shipment Method Code" := SalesHeader_LT."Shipment Method Code";

        WhseShpmtHeader_PT."BET FN Source Type" := Database::"Sales Line";
        WhseShpmtHeader_PT."BET FN Source Subtype" := SalesLine_PT."Document Type".AsInteger();
        WhseShpmtHeader_PT."BET FN Source Document" := WhseShpmtHeader_PT."BET FN Source Document"::"Sales Order";
        WhseShpmtHeader_PT."BET FN Source No" := SalesLine_PT."Document No.";

        WhseShpmtHeader_PT."BET FN Ship To Code" := SalesHeader_LT."Ship-to Code";
        WhseShpmtHeader_PT."BET FN Ship To Name" := SalesHeader_LT."Ship-to Name";
        WhseShpmtHeader_PT."BET FN Ship To Name 2" := SalesHeader_LT."Ship-to Name 2";
        WhseShpmtHeader_PT."BET FN Ship To Address" := SalesHeader_LT."Ship-to Address";
        WhseShpmtHeader_PT."BET FN Ship To Address 2" := SalesHeader_LT."Ship-to Address 2";
        WhseShpmtHeader_PT."BET FN Ship To City" := SalesHeader_LT."Ship-to City";
        WhseShpmtHeader_PT."BET FN Ship To Contact" := SalesHeader_LT."Ship-to Contact";
        WhseShpmtHeader_PT."BET FN Ship To Posting Code" := SalesHeader_LT."Ship-to Post Code";
        WhseShpmtHeader_PT."BET FN Ship To County" := SalesHeader_LT."Ship-to County";
        WhseShpmtHeader_PT."BET FN Ship To Cntry Rgn Code" := SalesHeader_LT."Ship-to Country/Region Code";

        WhseShpmtHeader_PT."BET FN Per Order One Whse Shpt" := SalesHeader_LT."BET FN Per Order One Whse Shpt";
        WhseShpmtHeader_PT."BET FN Prepayment Necessary" := SalesHeader_LT."Prepayment %" > 0;
        if SalesHeader_LT."Payment Method Code" <> '' then begin
            PaymentMethod_LT.Reset();
            PaymentMethod_LT.Get(SalesHeader_LT."Payment Method Code");
            WhseShpmtHeader_PT."BET FN Charge Forward" := PaymentMethod_LT."BET FN Is COD";
        end;

        if SalesHeader_LT."BET FN Sales Channel Code" <> '' then begin
            BETFNSalesChannel.Get(SalesHeader_LT."BET FN Sales Channel Code");
            if BETFNSalesChannel."Use Receiving Address" then begin
                WhseShpmtHeader_PT."BET FN Receiving Location Code" := SalesHeader_LT."BET FN Receiving Location Code";
                WhseShpmtHeader_PT."BET FN Receiving Name" := SalesHeader_LT."BET FN Receiving Name";
                WhseShpmtHeader_PT."BET FN Receiving Name 2" := SalesHeader_LT."BET FN Receiving Name 2";
                WhseShpmtHeader_PT."BET FN Receiving Address" := SalesHeader_LT."BET FN Receiving Address";
                WhseShpmtHeader_PT."BET FN Receiving Address 2" := SalesHeader_LT."BET FN Receiving Address 2";
                WhseShpmtHeader_PT."BET FN Receiving City" := SalesHeader_LT."BET FN Receiving City";
                WhseShpmtHeader_PT."BET FN Receiving Contact" := SalesHeader_LT."BET FN Receiving Contact";
                WhseShpmtHeader_PT."BET FN Receiving Post Code" := SalesHeader_LT."BET FN Receiving Post Code";
                WhseShpmtHeader_PT."BET FN Receiving County" := SalesHeader_LT."BET FN Receiving County";
                WhseShpmtHeader_PT."BET FN Rec. Country/Region" := SalesHeader_LT."BET FN Rec. Country/Region";
            end;

            if BETFNSalesChannel."In-house Collection" then
                WhseShpmtHeader_PT."BET FN In-house Collection" := true;
        end;

        BETFNValueAddedServMgt.VASSalesHeader2WhseShptHeader(SalesHeader_LT, WhseShpmtHeader_PT);
        OnAfterFillWhseShpmtHeaderFields_FN(WhseShpmtHeader_PT, SalesLine_PT, SalesHeader_LT);
    end;

    /// <summary>
    /// DeletePackages_FN.
    /// </summary>
    /// <param name="WhseShpmtHeader_PT">Record "Warehouse Shipment Header".</param>
    procedure DeletePackages_FN(WhseShpmtHeader_PT: Record "Warehouse Shipment Header")
    var
        PackageHeader_LT: Record "BET FN Package Header";
    begin
        PackageHeader_LT.Reset();
        PackageHeader_LT.SetCurrentKey("Shipment No.");
        PackageHeader_LT.SetRange("Shipment No.", WhseShpmtHeader_PT."No.");
        if not PackageHeader_LT.IsEmpty() then
            PackageHeader_LT.DeleteAll(true);
    end;

    /// <summary>
    /// CalcDeliveryStatus_FN.
    /// </summary>
    /// <param name="WhseShipmentHeader_PT">Record "Warehouse Shipment Header".</param>
    /// <param name="TotalOrderAmtLCY_P">VAR Decimal.</param>
    /// <param name="TotalOrderAmtWorkdateLCY_P">VAR Decimal.</param>
    /// <param name="OtherAllocatedAmtLCY_P">VAR Decimal.</param>
    /// <param name="NotAllocOrdersDueLCY_P">VAR Decimal.</param>
    /// <returns>Return variable DeliveryStatus_R of type Decimal.</returns>
    procedure CalcDeliveryStatus_FN(WhseShipmentHeader_PT: Record "Warehouse Shipment Header"; var TotalOrderAmtLCY_P: Decimal; var TotalOrderAmtWorkdateLCY_P: Decimal; var OtherAllocatedAmtLCY_P: Decimal; var NotAllocOrdersDueLCY_P: Decimal) DeliveryStatus_R: Decimal
    var
        SalesLine_LT: Record "Sales Line";
        WhseShipmentLine_LT: Record "Warehouse Shipment Line";
        DeliveryAmountLCY_L: Decimal;
    begin
        DeliveryStatus_R := 0;

        // Total Outstanding Order Amount
        TotalOrderAmtLCY_P := 0;
        SalesLine_LT.Reset();
        SalesLine_LT.SetCurrentKey("Sell-to Customer No.", Type, "Shipment Date", "BET FN Order Date", "Document Type");
        SalesLine_LT.SetRange("Document Type", SalesLine_LT."Document Type"::Order);
        SalesLine_LT.SetRange("Sell-to Customer No.", WhseShipmentHeader_PT."BET FN Destination No");
        SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
        if not SalesLine_LT.IsEmpty() then begin
            SalesLine_LT.CalcSums("BET FN Net Outstanding Amt LCY");
            TotalOrderAmtLCY_P := SalesLine_LT."BET FN Net Outstanding Amt LCY";
        end;

        // Total Outstanding Order Amount upto workdate
        TotalOrderAmtWorkdateLCY_P := 0;
        SalesLine_LT.SetRange("Shipment Date", 0D, WorkDate());
        if not SalesLine_LT.IsEmpty() then begin
            SalesLine_LT.CalcSums("BET FN Net Outstanding Amt LCY");
            TotalOrderAmtWorkdateLCY_P := SalesLine_LT."BET FN Net Outstanding Amt LCY";
        end;

        // This shipment
        DeliveryAmountLCY_L := 0;
        WhseShipmentHeader_PT.CalcFields("BET FN Total Amount LCY");
        DeliveryAmountLCY_L := WhseShipmentHeader_PT."BET FN Total Amount LCY";

        // All Shipments include this
        OtherAllocatedAmtLCY_P := 0;
        WhseShipmentLine_LT.Reset();
        WhseShipmentLine_LT.SetCurrentKey("Destination No.", "Destination Type", "Source Type", "Source Subtype");
        WhseShipmentLine_LT.SetRange("Source Type", WhseShipmentHeader_PT."BET FN Source Type");
        WhseShipmentLine_LT.SetRange("Source Subtype", WhseShipmentHeader_PT."BET FN Source Subtype");
        WhseShipmentLine_LT.SetRange("Destination Type", WhseShipmentHeader_PT."BET FN Destination Type");
        WhseShipmentLine_LT.SetRange("Destination No.", WhseShipmentHeader_PT."BET FN Destination No");
        if not WhseShipmentLine_LT.IsEmpty() then begin
            WhseShipmentLine_LT.CalcSums("BET FN Amount LCY");
            OtherAllocatedAmtLCY_P := WhseShipmentLine_LT."BET FN Amount LCY" - DeliveryAmountLCY_L;
        end;

        // Not allocated shipments
        NotAllocOrdersDueLCY_P := TotalOrderAmtWorkdateLCY_P - OtherAllocatedAmtLCY_P;
        if NotAllocOrdersDueLCY_P <> 0 then
            DeliveryStatus_R := DeliveryAmountLCY_L / NotAllocOrdersDueLCY_P
        else
            if DeliveryAmountLCY_L > 0 then
                DeliveryStatus_R := 1;
    end;

    /// <summary>
    /// FillWhseShpmtHeaderFieldsTrans_FN.
    /// </summary>
    /// <param name="WhseShpmtHeader_PT">VAR Record "Warehouse Shipment Header".</param>
    /// <param name="TransferLine_PT">Record "Transfer Line".</param>
    procedure FillWhseShpmtHeaderFieldsTrans_FN(var WhseShpmtHeader_PT: Record "Warehouse Shipment Header"; TransferLine_PT: Record "Transfer Line")
    var
        TransferHeader_LT: Record "Transfer Header";
    begin
        TransferHeader_LT.Get(TransferLine_PT."Document No.");

        WhseShpmtHeader_PT."Shipping Agent Code" := TransferLine_PT."Shipping Agent Code";
        WhseShpmtHeader_PT."Shipping Agent Service Code" := TransferLine_PT."Shipping Agent Service Code";
        WhseShpmtHeader_PT."Shipment Date" := TransferLine_PT."Shipment Date";
        WhseShpmtHeader_PT."Shipment Method Code" := TransferHeader_LT."Shipment Method Code";

        WhseShpmtHeader_PT."BET FN Source Type" := Database::"Transfer Line";
        WhseShpmtHeader_PT."BET FN Source Subtype" := 0;
        WhseShpmtHeader_PT."BET FN Source Document" := WhseShpmtHeader_PT."BET FN Source Document"::"Outbound Transfer";
        // statt: WhseShpmtHeader_PT."No." := TransferLine_PT."Document No.";
        WhseShpmtHeader_PT."BET FN Source No" := TransferLine_PT."Document No.";

        WhseShpmtHeader_PT."BET FN Ship To Code" := '';
        WhseShpmtHeader_PT."BET FN Ship To Name" := TransferHeader_LT."Transfer-to Name";
        WhseShpmtHeader_PT."BET FN Ship To Name 2" := TransferHeader_LT."Transfer-to Name 2";
        WhseShpmtHeader_PT."BET FN Ship To Address" := TransferHeader_LT."Transfer-to Address";
        WhseShpmtHeader_PT."BET FN Ship To Address 2" := TransferHeader_LT."Transfer-to Address 2";
        WhseShpmtHeader_PT."BET FN Ship To City" := TransferHeader_LT."Transfer-to City";
        WhseShpmtHeader_PT."BET FN Ship To Contact" := TransferHeader_LT."Transfer-to Contact";
        WhseShpmtHeader_PT."BET FN Ship To Posting Code" := TransferHeader_LT."Transfer-to Post Code";
        WhseShpmtHeader_PT."BET FN Ship To County" := TransferHeader_LT."Transfer-to County";
        WhseShpmtHeader_PT."BET FN Ship To Cntry Rgn Code" := TransferHeader_LT."Trsf.-to Country/Region Code";
    end;

    /// <summary>
    /// UpdateWhsShptLines_FN.
    /// </summary>
    /// <param name="WarehouseShipmentHeader_PT">Record "Warehouse Shipment Header".</param>
    /// <param name="FieldNo_P">Integer.</param>
    procedure UpdateWhsShptLines_FN(WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header"; FieldNo_P: Integer)
    var
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
    begin
        // Fashion WHS...
        WarehouseShipmentLine_LT.Reset();
        WarehouseShipmentLine_LT.SetRange("No.", WarehouseShipmentHeader_PT."No.");
        if WarehouseShipmentLine_LT.FindSet(true) then
            repeat
                case FieldNo_P of
                    WarehouseShipmentHeader_PT.FieldNo("BET FN Zone For Picking"):
                        WarehouseShipmentLine_LT.Validate("BET FN Zone For Picking", WarehouseShipmentHeader_PT."BET FN Zone For Picking");
                    WarehouseShipmentHeader_PT.FieldNo("Assigned User ID"):
                        WarehouseShipmentLine_LT.Validate("BET FN Assigned User ID", WarehouseShipmentHeader_PT."Assigned User ID");
                end;
                WarehouseShipmentLine_LT.Modify();
            until WarehouseShipmentLine_LT.Next() = 0;
    end;

    /// <summary>
    /// DeleteWhseShipFreightCost_FN.
    /// </summary>
    /// <param name="WarehouseShipmentHeader_PT">Record "Warehouse Shipment Header".</param>
    procedure DeleteWhseShipFreightCost_FN(WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header")
    var
        WhseShipFreightCost_LT: Record "BET FN Warehouse Add Cst";
    begin
        WhseShipFreightCost_LT.Reset();
        WhseShipFreightCost_LT.SetRange("Warehouse Shipment No.", WarehouseShipmentHeader_PT."No.");
        if not WhseShipFreightCost_LT.IsEmpty() then
            WhseShipFreightCost_LT.DeleteAll(true);
    end;

    /// <summary>
    /// GetPickingZone_FN.
    /// </summary>
    /// <param name="WarehouseShipmentHeader_PT">VAR Record "Warehouse Shipment Header".</param>
    procedure GetPickingZone_FN(var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header")
    var
        Zone_LT: Record Zone;
    begin
        // Fashion WHS 14.03.16...
        Zone_LT.Reset();
        Zone_LT.SetRange("Location Code", WarehouseShipmentHeader_PT."Location Code");
        Zone_LT.SetRange("BET FN Picking Zone", true);
        if Zone_LT.FindFirst() then
            WarehouseShipmentHeader_PT."BET FN Zone For Picking" := Zone_LT.Code
        else
            WarehouseShipmentHeader_PT."BET FN Zone For Picking" := '';
    end;

    /// <summary>
    /// OnBeforeValidateShippingAgentServiceCode_FN.
    /// </summary>
    /// <param name="WarehouseShipmentHeader_PT">VAR Record "Warehouse Shipment Header".</param>
    /// <param name="xWarehouseShipmentHeader_PT">VAR Record "Warehouse Shipment Header".</param>
    /// <param name="CurrFieldNo_P">Integer.</param>
    procedure OnBeforeValidateShippingAgentServiceCode_FN(var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header"; var xWarehouseShipmentHeader_PT: Record "Warehouse Shipment Header"; CurrFieldNo_P: Integer)
    var
        PackageHeader_LT: Record "BET FN Package Header";
    begin
        // Übernommen aus TAB7320 "Warehouse Shipment Header" Shipping Agent Service Code - OnValidate().

        PackageHeader_LT.UpdatePackageFieldsFromWhseShipment(WarehouseShipmentHeader_PT, WarehouseShipmentHeader_PT.FieldNo(WarehouseShipmentHeader_PT."Shipping Agent Service Code"));
    end;

    /// <summary>
    /// FillFNFieldsInWhseShptHeader.
    /// </summary>
    /// <param name="WarehouseShipmentHeader">VAR Record "Warehouse Shipment Header".</param>
    /// <param name="WarehouseRequest">VAR Record "Warehouse Request".</param>
    /// <param name="SalesLine">Record "Sales Line".</param>
    /// <param name="TransferLine">Record "Transfer Line".</param>
    procedure FillFNFieldsInWhseShptHeader(var WarehouseShipmentHeader: Record "Warehouse Shipment Header"; var WarehouseRequest: Record "Warehouse Request"; SalesLine: Record "Sales Line"; TransferLine: Record "Transfer Line")
    var
        WhseShpmtHeaderFunctions_LC: Codeunit "BET FN Whse Shpt Hdr Funcs";
    begin
        // Fill FN fields in Warehouse Shipment Header
        if WarehouseRequest."Destination No." <> '' then begin
            WarehouseShipmentHeader."BET FN Destination Type" := WarehouseRequest."Destination Type";
            WarehouseShipmentHeader."BET FN Destination No" := WarehouseRequest."Destination No.";
        end;

        if SalesLine."Document No." <> '' then // Source Doc is Sales Header
            WhseShpmtHeaderFunctions_LC.FillWhseShpmtHeaderFields_FN(WarehouseShipmentHeader, SalesLine);

        if TransferLine."Document No." <> '' then  // Source Doc is Transfer Header
            WhseShpmtHeaderFunctions_LC.FillWhseShpmtHeaderFieldsTrans_FN(WarehouseShipmentHeader, TransferLine);
    end;

    #region [pmde]
    /// <summary>
    /// DeleteWarehouseActivityHeaders.
    /// </summary>
    /// <param name="WarehouseShipmentHeader_PT">Record "Warehouse Shipment Header".</param>
    procedure DeleteWarehouseActivityHeaders(WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header")
    var
        TempWarehouseActivityHeader_LTT: Record "Warehouse Activity Header" temporary;
        WarehouseActivityHeader_LT: Record "Warehouse Activity Header";
        WarehouseActivityLine_LT: Record "Warehouse Activity Line";
    begin
        // Beim Buchen WA wird per FN Einrichtung der WA gelöscht, aber offene Kommissionierbelege werden nicht gelöscht.
        // Daher über Zeilen gehen und löschen. Danach prüfen, ob Kopf keine Zeilen mehr hat.
        // Es können in einem Kommissionierbeleg mehrere WAs enthalten sein
        WarehouseActivityLine_LT.Reset();
        WarehouseActivityLine_LT.SetCurrentKey("Whse. Document No.", "Whse. Document Type", "Activity Type", "Whse. Document Line No.", "Action Type", "Unit of Measure Code", "Original Breakbulk", "Breakbulk No.", "Lot No.", "Serial No.", "Assemble to Order");
        WarehouseActivityLine_LT.SetRange("Whse. Document No.", WarehouseShipmentHeader_PT."No.");
        WarehouseActivityLine_LT.SetRange("Whse. Document Type", WarehouseActivityLine_LT."Whse. Document Type"::Shipment);
        if WarehouseActivityLine_LT.FindSet(true) then begin
            TempWarehouseActivityHeader_LTT.Reset();
            TempWarehouseActivityHeader_LTT.DeleteAll();
            repeat
                if not TempWarehouseActivityHeader_LTT.Get(WarehouseActivityLine_LT."Activity Type", WarehouseActivityLine_LT."No.") then begin
                    TempWarehouseActivityHeader_LTT.Init();
                    TempWarehouseActivityHeader_LTT.Type := WarehouseActivityLine_LT."Activity Type";
                    TempWarehouseActivityHeader_LTT."No." := WarehouseActivityLine_LT."No.";
                    TempWarehouseActivityHeader_LTT.Insert();
                end;
                WarehouseActivityLine_LT.Delete(true);

            until WarehouseActivityLine_LT.Next() = 0;
            //Kopf prüfen ob leer, dann auch löschen
            TempWarehouseActivityHeader_LTT.Reset();
            TempWarehouseActivityHeader_LTT.FindSet(false);
            repeat
                WarehouseActivityLine_LT.Reset();
                WarehouseActivityLine_LT.SetRange("Activity Type", TempWarehouseActivityHeader_LTT.Type);
                WarehouseActivityLine_LT.SetRange("No.", TempWarehouseActivityHeader_LTT."No.");
                if WarehouseActivityLine_LT.IsEmpty() then begin
                    WarehouseActivityHeader_LT.Get(TempWarehouseActivityHeader_LTT.Type, TempWarehouseActivityHeader_LTT."No.");
                    WarehouseActivityHeader_LT.Delete(true);
                end;
            until TempWarehouseActivityHeader_LTT.Next() = 0;
        end;
    end;

    /// <summary>
    /// OnAfterValidatePickingType_FN.
    /// </summary>
    /// <param name="Rec">VAR Record "Warehouse Shipment Header".</param>
    /// <param name="xRec">VAR Record "Warehouse Shipment Header".</param>
    /// <param name="CurrFieldNo">Integer.</param>
    procedure OnAfterValidatePickingType_FN(var Rec: Record "Warehouse Shipment Header"; var xRec: Record "Warehouse Shipment Header"; CurrFieldNo: Integer)
    var
        WarehouseActivityLine_LT: Record "Warehouse Activity Line";
        PickingDocumentAlreadyExistsErr: Label 'Value cannot be changed because picking document %1 already exists', Comment = '%1';
    begin
        WarehouseActivityLine_LT.Reset();
        WarehouseActivityLine_LT.SetRange("Whse. Document Type", WarehouseActivityLine_LT."Whse. Document Type"::Shipment);
        WarehouseActivityLine_LT.SetRange("Whse. Document No.", Rec."No.");
        if not WarehouseActivityLine_LT.IsEmpty() then
            Error(PickingDocumentAlreadyExistsErr, Rec."No.");
    end;
    #endregion [pmde]

    /// <summary>
    /// UpdateWarehouseShipmentAddress.
    /// </summary>
    /// <param name="SalesHeader">Record "Sales Header".</param>
    /// <param name="FieldNumber">Integer.</param>
    procedure UpdateWarehouseShipmentAddress(SalesHeader: Record "Sales Header"; FieldNumber: Integer)
    var
        WarehouseShipmentHeader: Record "Warehouse Shipment Header";
        ConfirmManagement: Codeunit "Confirm Management";
        IsHandled: Boolean;
        UpdateWhseShipAddrQst: Label 'Update ship-to address fields on %1 warehouse shipment(s)?.', Comment = '%1, %2';
    begin
        OnBeforeUpdateWarehouseShipmentAddress(SalesHeader, FieldNumber, IsHandled);
        if IsHandled then
            exit;

        WarehouseShipmentHeader.Reset();
        WarehouseShipmentHeader.SetCurrentKey("BET FN Source Type", "BET FN Source Subtype", "BET FN Source No");
        WarehouseShipmentHeader.SetRange("BET FN Source Document", WarehouseShipmentHeader."BET FN Source Document"::"Sales Order");
        WarehouseShipmentHeader.SetRange("BET FN Source Type", Database::"Sales Line");
        WarehouseShipmentHeader.SetRange("BET FN Source Subtype", SalesHeader."Document Type".AsInteger());
        WarehouseShipmentHeader.SetRange("BET FN Source No", SalesHeader."No.");
        if not WarehouseShipmentHeader.IsEmpty() and GuiAllowed() and (FieldNumber <> 0) then
            if not ConfirmManagement.GetResponse(StrSubstNo(UpdateWhseShipAddrQst, WarehouseShipmentHeader.Count()), false) then
                exit;
        if WarehouseShipmentHeader.FindSet(true) then
            repeat
                case FieldNumber of
                    SalesHeader.FieldNo("Ship-to Code"):
                        begin
                            WarehouseShipmentHeader."BET FN Ship To Code" := SalesHeader."Ship-to Code";
                            WarehouseShipmentHeader."BET FN Ship To Address" := SalesHeader."Ship-to Address";
                            WarehouseShipmentHeader."BET FN Ship To Address 2" := SalesHeader."Ship-to Address 2";
                            WarehouseShipmentHeader."BET FN Ship To City" := SalesHeader."Ship-to City";
                            WarehouseShipmentHeader."BET FN Ship To Posting Code" := SalesHeader."Ship-to Post Code";
                            WarehouseShipmentHeader."BET FN Ship To County" := SalesHeader."Ship-to County";
                            WarehouseShipmentHeader."BET FN Ship To Cntry Rgn Code" := SalesHeader."Ship-to Country/Region Code";
                            WarehouseShipmentHeader."BET FN Ship To Name" := SalesHeader."Ship-to Name";
                            WarehouseShipmentHeader."BET FN Ship To Name 2" := SalesHeader."Ship-to Name 2";
                            WarehouseShipmentHeader."BET FN Ship To Contact" := SalesHeader."Ship-to Contact";
                        end;
                    SalesHeader.FieldNo("Ship-to Address"):
                        WarehouseShipmentHeader."BET FN Ship To Address" := SalesHeader."Ship-to Address";
                    SalesHeader.FieldNo("Ship-to Address 2"):
                        WarehouseShipmentHeader."BET FN Ship To Address 2" := SalesHeader."Ship-to Address 2";
                    SalesHeader.FieldNo("Ship-to City"):
                        WarehouseShipmentHeader."BET FN Ship To City" := SalesHeader."Ship-to City";
                    SalesHeader.FieldNo("Ship-to Post Code"):
                        WarehouseShipmentHeader."BET FN Ship To Posting Code" := SalesHeader."Ship-to Post Code";
                    SalesHeader.FieldNo("Ship-to County"):
                        WarehouseShipmentHeader."BET FN Ship To County" := SalesHeader."Ship-to County";
                    SalesHeader.FieldNo("Ship-to Country/Region Code"):
                        WarehouseShipmentHeader."BET FN Ship To Cntry Rgn Code" := SalesHeader."Ship-to Country/Region Code";
                    SalesHeader.FieldNo("Ship-to Name"):
                        WarehouseShipmentHeader."BET FN Ship To Name" := SalesHeader."Ship-to Name";
                    SalesHeader.FieldNo("Ship-to Name 2"):
                        WarehouseShipmentHeader."BET FN Ship To Name 2" := SalesHeader."Ship-to Name 2";
                    SalesHeader.FieldNo("Ship-to Contact"):
                        WarehouseShipmentHeader."BET FN Ship To Contact" := SalesHeader."Ship-to Contact";
                end;
                WarehouseShipmentHeader.Modify();
            until WarehouseShipmentHeader.Next() = 0;
    end;

    #region Events
    [IntegrationEvent(false, false)]
    local procedure OnAfterFillWhseShpmtHeaderFields_FN(var WhseShpmtHeader: Record "Warehouse Shipment Header"; SalesLine: Record "Sales Line"; SalesHeader: Record "Sales Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeUpdateWarehouseShipmentAddress(SalesHeader: Record "Sales Header"; FieldNumber: Integer; var IsHandled: Boolean)
    begin
    end;
    #endregion Events
}

