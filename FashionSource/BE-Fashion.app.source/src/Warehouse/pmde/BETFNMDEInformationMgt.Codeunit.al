/// <summary>
/// [pmde]
/// Modules:
/// </summary>
codeunit 5407680 "BET FN MDE Information Mgt"
{
    Access = Public;
    Permissions = tabledata "Warehouse Activity Header" = r,
        tabledata "Warehouse Activity Line" = r,
        tabledata "Warehouse Shipment Header" = r,
        tabledata "Warehouse Shipment Line" = r,
        tabledata Item = r,
        tabledata Location = r,
        tabledata "Warehouse Employee" = r;

    /// <summary>
    /// Processes the complete read-only SKU information input.
    /// </summary>
    /// <param name="InputValue">Complete scan value.</param>
    /// <param name="CurrentLocationCode">Current optional location.</param>
    /// <param name="ScanResult">Temporary identity and resulting location.</param>
    /// <param name="InformationItem">Item with calculated SKU inventory.</param>
    /// <param name="InformationVariant">Optional existing variant.</param>
    /// <param name="ScannedValue">Complete successful item scan.</param>
    /// <param name="InputType">Information input classification.</param>
    /// <param name="ErrorText">Contextual error.</param>
    /// <returns>True for a valid item or location input.</returns>
    procedure ProcessInformationInput(InputValue: Text; CurrentLocationCode: Code[10]; var ScanResult: Record "BET FN MDE Process" temporary; var InformationItem: Record Item; var InformationVariant: Record "Item Variant"; var ScannedValue: Code[50]; var InputType: Enum "BET FN MDE Scanned Value"; var ErrorText: Text): Boolean
    var
        CandidateLocation: Record Location;
        CurrentLocation: Record Location;
        WarehouseEmployee: Record "Warehouse Employee";
        MDEGeneralMgt: Codeunit "BET FN MDE General Mgt";
        CandidateError: Text;
        RecognizedItemInput: Boolean;
        ResolvedItemInput: Boolean;
        LocationInput: Boolean;
        LengthErr: Label 'MDE information input %1 in location %2 must contain between 1 and 50 characters. Scan a complete identity or select a location.', Comment = '%1 = input, %2 = location';
        CollisionErr: Label 'MDE information value %1 identifies both an item and a permitted location. Use the location selection button to choose the location; no information state was adopted.', Comment = '%1 = input';
    begin
        ClearInformationResult(ScanResult, InformationItem, InformationVariant, ScannedValue, InputType, ErrorText);
        if (StrLen(InputValue) = 0) or (StrLen(InputValue) > MaxStrLen(ScannedValue)) then begin
            ErrorText := StrSubstNo(LengthErr, InputValue, CurrentLocationCode);
            exit(false);
        end;
        if CurrentLocationCode <> '' then
            if not CheckInformationLocation(CurrentLocationCode, CurrentLocation, WarehouseEmployee, ErrorText) then
                exit(false);
        if StrLen(InputValue) <= MaxStrLen(CandidateLocation.Code) then
            LocationInput := CheckInformationLocation(CopyStr(InputValue, 1, MaxStrLen(CandidateLocation.Code)), CandidateLocation, WarehouseEmployee, CandidateError);
        ResolvedItemInput := MDEGeneralMgt.ResolveInformationItemScan(InputValue, CurrentLocationCode, ScanResult, InformationItem, InformationVariant, RecognizedItemInput, ErrorText);
        if LocationInput then begin
            if RecognizedItemInput then begin
                ClearInformationResult(ScanResult, InformationItem, InformationVariant, ScannedValue, InputType, ErrorText);
                ErrorText := StrSubstNo(CollisionErr, InputValue);
                exit(false);
            end;
            ApplyInformationLocation(CandidateLocation, ScanResult, InformationItem, InformationVariant, ScannedValue, InputType, ErrorText);
            exit(true);
        end;
        if not ResolvedItemInput then
            exit(false);
        InformationItem.SetRange("Variant Filter", ScanResult."Variant Code");
        if CurrentLocationCode = '' then
            InformationItem.SetRange("Location Filter")
        else
            InformationItem.SetRange("Location Filter", CurrentLocationCode);
        InformationItem.CalcFields(Inventory);
        ScannedValue := CopyStr(InputValue, 1, MaxStrLen(ScannedValue));
        InputType := InputType::EAN;
        exit(true);
    end;

    /// <summary>
    /// Validates an explicitly selected location and resets the information state.
    /// </summary>
    /// <param name="LocationCode">Selected location.</param>
    /// <param name="ScanResult">Temporary resulting location.</param>
    /// <param name="InformationItem">Cleared item state.</param>
    /// <param name="InformationVariant">Cleared variant state.</param>
    /// <param name="ScannedValue">Cleared displayed scan.</param>
    /// <param name="InputType">Location or error input type.</param>
    /// <param name="ErrorText">Contextual error.</param>
    /// <returns>True for a permitted existing location.</returns>
    procedure ChangeInformationLocation(LocationCode: Code[10]; var ScanResult: Record "BET FN MDE Process" temporary; var InformationItem: Record Item; var InformationVariant: Record "Item Variant"; var ScannedValue: Code[50]; var InputType: Enum "BET FN MDE Scanned Value"; var ErrorText: Text): Boolean
    var
        Location: Record Location;
        WarehouseEmployee: Record "Warehouse Employee";
    begin
        ClearInformationResult(ScanResult, InformationItem, InformationVariant, ScannedValue, InputType, ErrorText);
        if not CheckInformationLocation(LocationCode, Location, WarehouseEmployee, ErrorText) then
            exit(false);
        ApplyInformationLocation(Location, ScanResult, InformationItem, InformationVariant, ScannedValue, InputType, ErrorText);
        exit(true);
    end;

    local procedure CheckInformationLocation(LocationCode: Code[10]; var Location: Record Location; var WarehouseEmployee: Record "Warehouse Employee"; var ErrorText: Text): Boolean
    var
        LocationErr: Label 'MDE information location %1 is missing or is not assigned to warehouse user %2. Select a location assigned in Warehouse Employees.', Comment = '%1 = location, %2 = user';
    begin
        ErrorText := StrSubstNo(LocationErr, LocationCode, UserId());
        if LocationCode = '' then
            exit(false);
        if UserId() = '' then
            exit(false);
        if not Location.Get(LocationCode) then
            exit(false);
        if not WarehouseEmployee.Get(UserId(), LocationCode) then
            exit(false);
        Clear(ErrorText);
        exit(true);
    end;

    local procedure ApplyInformationLocation(Location: Record Location; var ScanResult: Record "BET FN MDE Process" temporary; var InformationItem: Record Item; var InformationVariant: Record "Item Variant"; var ScannedValue: Code[50]; var InputType: Enum "BET FN MDE Scanned Value"; var ErrorText: Text)
    begin
        ClearInformationResult(ScanResult, InformationItem, InformationVariant, ScannedValue, InputType, ErrorText);
        ScanResult."Location Code" := Location.Code;
        InputType := InputType::Location;
    end;

    local procedure ClearInformationResult(var ScanResult: Record "BET FN MDE Process" temporary; var InformationItem: Record Item; var InformationVariant: Record "Item Variant"; var ScannedValue: Code[50]; var InputType: Enum "BET FN MDE Scanned Value"; var ErrorText: Text)
    begin
        Clear(ScanResult);
        Clear(InformationItem);
        Clear(InformationVariant);
        Clear(ScannedValue);
        Clear(ErrorText);
        InputType := InputType::Error;
    end;

    /// <summary>
    /// GetMDEScanTitle.
    /// </summary>
    /// <returns>Return value of type Text[20].</returns>
    procedure GetMDEScanTitle(): Text[20]
    var
        InputScanfieldLbl: Label 'Input/Scanfield', MaxLength = 20;
    begin
        exit(InputScanfieldLbl);
    end;


    /// <summary>
    /// GetEANCaption.
    /// </summary>
    /// <returns>Return value of type Text.</returns>
    procedure GetEANCaption(): Text
    var
        EANLbl: Label 'GTIN';
    begin
        exit(EANLbl);
    end;


    /// <summary>
    /// GetPickingCarriageCaption.
    /// </summary>
    /// <returns>Return value of type Text.</returns>
    procedure GetPickingCarriageCaption(): Text
    var
        PickingCarriageLbl: Label 'Picking Carriage';
    begin
        exit(PickingCarriageLbl);
    end;


    /// <summary>
    /// LookUpLogisticDocument.
    /// </summary>
    /// <param name="WarehouseActivityHeader_PT">VAR Record "Warehouse Activity Header".</param>
    /// <param name="WarehouseShipmentHeader_PT">VAR Record "Warehouse Shipment Header".</param>
    /// <param name="InputBarcode_P">Text.</param>
    /// <param name="Type_P">Option WarehouseShipment,WarehouseActivity.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure LookUpLogisticDocument(var WarehouseActivityHeader_PT: Record "Warehouse Activity Header"; var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header"; InputBarcode_P: Text; Type_P: Option WarehouseShipment,WarehouseActivity): Boolean
    begin
        Clear(WarehouseActivityHeader_PT);
        Clear(WarehouseShipmentHeader_PT);
        case Type_P of
            Type_P::WarehouseActivity:
                LookUpWarehouseActivity(InputBarcode_P, WarehouseActivityHeader_PT, WarehouseShipmentHeader_PT);
            Type_P::WarehouseShipment:
                LookUpWarehouseShipment(InputBarcode_P, WarehouseActivityHeader_PT, WarehouseShipmentHeader_PT);
        end;

        exit(true);
    end;

    local procedure LookUpWarehouseActivity(InputBarcode_P: Text; var WarehouseActivityHeader_PT: Record "Warehouse Activity Header"; var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header"): Boolean
    var
        TempWarehouseActivityHeader_LTT: Record "Warehouse Activity Header" temporary;
        MDEGeneralMgt_LC: Codeunit "BET FN MDE General Mgt";
        EnoughDocs_L: Boolean;
        DocsCounter_L: Integer;
        NoOfDocumentsAllow_L: Integer;
    begin
        NoOfDocumentsAllow_L := 0; //all Anzeigen
        if InputBarcode_P <> '' then begin
            if not WarehouseActivityHeader_PT.Get(WarehouseActivityHeader_PT.Type::Pick, CopyStr(InputBarcode_P, 1, 20)) then
                exit(false);
        end else begin
            WarehouseActivityHeader_PT.Reset();
            WarehouseActivityHeader_PT.SetRange(Type, WarehouseActivityHeader_PT.Type::Pick);

            //Temp. Whs Activ Sammeln, bei maximaler Anzahl aufhören
            TempWarehouseActivityHeader_LTT.Reset();
            TempWarehouseActivityHeader_LTT.DeleteAll();
            Clear(DocsCounter_L);
            Clear(EnoughDocs_L);
            TempWarehouseActivityHeader_LTT.SetCurrentKey("BET FN MDE Sorting Sequence");

            //1. mir zugwiesen
            WarehouseActivityHeader_PT.SetRange("Assigned User ID", UserId());
            MDEGeneralMgt_LC.CollectWhseActivityHeaders(TempWarehouseActivityHeader_LTT, WarehouseActivityHeader_PT, DocsCounter_L, EnoughDocs_L, NoOfDocumentsAllow_L);
            //2. Leer
            WarehouseActivityHeader_PT.SetRange("Assigned User ID", '');
            MDEGeneralMgt_LC.CollectWhseActivityHeaders(TempWarehouseActivityHeader_LTT, WarehouseActivityHeader_PT, DocsCounter_L, EnoughDocs_L, NoOfDocumentsAllow_L);

            if not (Page.RunModal(Page::"BET FN MDE Warehouse Activ Lt", TempWarehouseActivityHeader_LTT) = Action::LookupOK) then begin
                Clear(WarehouseActivityHeader_PT);
                exit(false);
            end;
            WarehouseActivityHeader_PT.Get(TempWarehouseActivityHeader_LTT.Type, TempWarehouseActivityHeader_LTT."No.");
            if WarehouseActivityHeader_PT."BET FN Whse Document No" <> '' then
                WarehouseShipmentHeader_PT.Get(WarehouseActivityHeader_PT."BET FN Whse Document No");
        end;
    end;

    local procedure LookUpWarehouseShipment(InputBarcode_P: Text; var WarehouseActivityHeader_PT: Record "Warehouse Activity Header"; var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header"): Boolean
    begin
        if InputBarcode_P <> '' then begin
            if not WarehouseShipmentHeader_PT.Get(CopyStr(InputBarcode_P, 1, 20)) then
                exit(false)
            else
                CheckAndChooseWhseActivityHeader(WarehouseActivityHeader_PT, WarehouseShipmentHeader_PT);
        end else begin

            WarehouseShipmentHeader_PT.Reset();
            if not (Page.RunModal(Page::"Warehouse Shipment List", WarehouseShipmentHeader_PT) = Action::LookupOK) then begin
                Clear(WarehouseActivityHeader_PT);
                Clear(WarehouseActivityHeader_PT);
                exit(false);
            end;

            CheckAndChooseWhseActivityHeader(WarehouseActivityHeader_PT, WarehouseShipmentHeader_PT);
        end;
    end;

    local procedure CheckAndChooseWhseActivityHeader(var WarehouseActivityHeader_PT: Record "Warehouse Activity Header"; var WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header"): Boolean
    var
        TempWarehouseActivityHeader_LTT: Record "Warehouse Activity Header" temporary;
        WarehouseActivityLine_LT: Record "Warehouse Activity Line";
    begin
        //Existiert nur ein Warehouse Activity, wenn nicht Auswählen lassen
        WarehouseActivityLine_LT.Reset();
        WarehouseActivityLine_LT.SetCurrentKey("Whse. Document No.", "Whse. Document Type", "Activity Type", "Whse. Document Line No.", "Action Type", "Unit of Measure Code", "Original Breakbulk", "Breakbulk No.", "Lot No.", "Serial No.", "Assemble to Order");
        WarehouseActivityLine_LT.SetRange("Whse. Document Type", WarehouseActivityLine_LT."Whse. Document Type"::Shipment);
        WarehouseActivityLine_LT.SetRange("Whse. Document No.", WarehouseShipmentHeader_PT."No.");
        if not WarehouseActivityLine_LT.FindFirst() then
            exit;

        WarehouseActivityLine_LT.SetFilter("No.", '<>%1', WarehouseActivityLine_LT."No.");
        if WarehouseActivityLine_LT.IsEmpty() then begin
            WarehouseActivityLine_LT.SetRange("No.");
            WarehouseActivityLine_LT.FindFirst();
            WarehouseActivityHeader_PT.Get(WarehouseActivityLine_LT."Activity Type", WarehouseActivityLine_LT."No.");
            exit; // OK, nur ein Komm Beleg
        end;


        TempWarehouseActivityHeader_LTT.Reset();
        TempWarehouseActivityHeader_LTT.DeleteAll();

        WarehouseActivityLine_LT.SetRange("Whse. Document No.", WarehouseShipmentHeader_PT."No.");
        WarehouseActivityLine_LT.FindSet();
        repeat
            if not TempWarehouseActivityHeader_LTT.Get(WarehouseActivityLine_LT."Activity Type", WarehouseActivityLine_LT."No.") then begin
                TempWarehouseActivityHeader_LTT.Init();
                TempWarehouseActivityHeader_LTT.Type := WarehouseActivityLine_LT."Activity Type";
                TempWarehouseActivityHeader_LTT."No." := WarehouseActivityLine_LT."No.";
                TempWarehouseActivityHeader_LTT.Insert();
            end;
        until WarehouseActivityLine_LT.Next() = 0;


        if not (Page.RunModal(Page::"BET FN MDE Warehouse Activ Lt", TempWarehouseActivityHeader_LTT) = Action::LookupOK) then begin
            Clear(WarehouseActivityHeader_PT);
            exit(false);
        end;

        WarehouseActivityHeader_PT.Get(TempWarehouseActivityHeader_LTT.Type, TempWarehouseActivityHeader_LTT."No.");
        exit(true);
    end;


    /// <summary>
    /// CalcValues.
    /// </summary>
    /// <param name="WarehouseActivityHeader_PT">Record "Warehouse Activity Header".</param>
    /// <param name="WarehouseShipmentHeader_PT">Record "Warehouse Shipment Header".</param>
    /// <param name="Quantity_P">VAR Decimal.</param>
    /// <param name="OutstandingQuantity_P">VAR Decimal.</param>
    /// <param name="ToPick_P">VAR Decimal.</param>
    /// <param name="Picked_P">VAR Decimal.</param>
    procedure CalcValues(WarehouseActivityHeader_PT: Record "Warehouse Activity Header"; WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header"; var Quantity_P: Decimal; var OutstandingQuantity_P: Decimal; var ToPick_P: Decimal; var Picked_P: Decimal)
    var
        WarehouseActivityLine_LT: Record "Warehouse Activity Line";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        GetQtyFromRegWhseActLine_LQ: Query "BET FN GetQtyFrmRegWhseActivLn";
    begin
        Clear(Quantity_P);
        Clear(OutstandingQuantity_P);
        Clear(ToPick_P);
        Clear(Picked_P);
        if WarehouseActivityHeader_PT."No." <> '' then begin
            WarehouseActivityLine_LT.Reset();
            WarehouseActivityLine_LT.SetRange("Activity Type", WarehouseActivityHeader_PT.Type);
            WarehouseActivityLine_LT.SetRange("No.", WarehouseActivityHeader_PT."No.");
            WarehouseActivityLine_LT.SetRange("Action Type", WarehouseActivityLine_LT."Action Type"::Take);
            WarehouseActivityLine_LT.CalcSums("Qty. Outstanding");

            Clear(GetQtyFromRegWhseActLine_LQ);
            GetQtyFromRegWhseActLine_LQ.SetRange(Whse_Activity_No, WarehouseActivityHeader_PT."No.");
            GetQtyFromRegWhseActLine_LQ.SetRange(Type, WarehouseActivityHeader_PT.Type);
            if GetQtyFromRegWhseActLine_LQ.Open() then
                GetQtyFromRegWhseActLine_LQ.Read();


            Quantity_P := WarehouseActivityLine_LT."Qty. Outstanding" + GetQtyFromRegWhseActLine_LQ.Sum_Quantity;
            OutstandingQuantity_P := WarehouseActivityLine_LT."Qty. Outstanding";
            Picked_P := GetQtyFromRegWhseActLine_LQ.Sum_Quantity;
            ToPick_P := Quantity_P - Picked_P;
        end else
            if WarehouseShipmentHeader_PT."No." <> '' then begin
                WarehouseShipmentLine_LT.Reset();
                WarehouseShipmentLine_LT.SetRange("No.", WarehouseShipmentHeader_PT."No.");
                WarehouseShipmentLine_LT.CalcSums(Quantity, "Qty. Outstanding", "Qty. Picked");

                Quantity_P := WarehouseShipmentLine_LT.Quantity;
                OutstandingQuantity_P := WarehouseShipmentLine_LT."Qty. Outstanding";
                Picked_P := WarehouseShipmentLine_LT."Qty. Picked";
                ToPick_P := WarehouseShipmentLine_LT."Qty. Outstanding" - Picked_P;
            end;
    end;


    /// <summary>
    /// ShowCalcValueLines.
    /// </summary>
    /// <param name="WarehouseActivityHeader_PT">Record "Warehouse Activity Header".</param>
    /// <param name="WarehouseShipmentHeader_PT">Record "Warehouse Shipment Header".</param>
    procedure ShowCalcValueLines(WarehouseActivityHeader_PT: Record "Warehouse Activity Header"; WarehouseShipmentHeader_PT: Record "Warehouse Shipment Header")
    var
        TempWarehouseActivityLine_LTT: Record "Warehouse Activity Line" temporary;
        WarehouseActivityLine_LT: Record "Warehouse Activity Line";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
    begin
        //die berechneten Werte aus CalcValues auf POS Ebene anzeigen
        TempWarehouseActivityLine_LTT.Reset();
        TempWarehouseActivityLine_LTT.DeleteAll();

        if WarehouseActivityHeader_PT."No." <> '' then begin
            WarehouseActivityLine_LT.Reset();
            WarehouseActivityLine_LT.SetRange("Activity Type", WarehouseActivityHeader_PT.Type);
            WarehouseActivityLine_LT.SetRange("No.", WarehouseActivityHeader_PT."No.");
            WarehouseActivityLine_LT.SetRange("Action Type", WarehouseActivityLine_LT."Action Type"::Take);
            WarehouseActivityLine_LT.FindSet();
            repeat
                if not TempWarehouseActivityLine_LTT.Get(TempWarehouseActivityLine_LTT."Activity Type"::Pick, WarehouseActivityLine_LT."Whse. Document No.", WarehouseActivityLine_LT."Whse. Document Line No.") then begin
                    TempWarehouseActivityLine_LTT.Init();
                    TempWarehouseActivityLine_LTT.TransferFields(WarehouseActivityLine_LT);
                    TempWarehouseActivityLine_LTT."Activity Type" := TempWarehouseActivityLine_LTT."Activity Type"::Pick;
                    TempWarehouseActivityLine_LTT."No." := WarehouseActivityLine_LT."Whse. Document No.";
                    TempWarehouseActivityLine_LTT."Line No." := WarehouseActivityLine_LT."Whse. Document Line No.";
                    TempWarehouseActivityLine_LTT.Insert();
                    UpdateValues(TempWarehouseActivityLine_LTT);
                end;
            until WarehouseActivityLine_LT.Next() = 0;
        end else
            if WarehouseShipmentHeader_PT."No." <> '' then begin
                WarehouseShipmentLine_LT.Reset();
                WarehouseShipmentLine_LT.SetRange("No.", WarehouseShipmentHeader_PT."No.");
                WarehouseShipmentLine_LT.FindSet();
                repeat
                    if not TempWarehouseActivityLine_LTT.Get(TempWarehouseActivityLine_LTT."Activity Type"::Pick, WarehouseActivityLine_LT."Whse. Document No.", WarehouseActivityLine_LT."Whse. Document Line No.") then begin
                        TempWarehouseActivityLine_LTT.Init();
                        TempWarehouseActivityLine_LTT."Activity Type" := TempWarehouseActivityLine_LTT."Activity Type"::Pick;
                        TempWarehouseActivityLine_LTT."No." := WarehouseShipmentLine_LT."No.";
                        TempWarehouseActivityLine_LTT."Line No." := WarehouseShipmentLine_LT."Line No.";
                        TempWarehouseActivityLine_LTT.Insert();
                        UpdateValues(TempWarehouseActivityLine_LTT);
                    end;
                until WarehouseShipmentLine_LT.Next() = 0;
            end;

        TempWarehouseActivityLine_LTT.Reset();
        Page.RunModal(Page::"BET FN MDE Whse Activitiy Lns", TempWarehouseActivityLine_LTT);
    end;

    local procedure UpdateValues(var WarehouseActivityLine_PTT: Record "Warehouse Activity Line" temporary)
    var
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
    begin
        WarehouseShipmentLine_LT.Get(WarehouseActivityLine_PTT."No.", WarehouseActivityLine_PTT."Line No.");
        WarehouseActivityLine_PTT.Quantity := WarehouseShipmentLine_LT.Quantity;
        WarehouseActivityLine_PTT."Qty. Outstanding" := WarehouseShipmentLine_LT."Qty. Outstanding" - WarehouseShipmentLine_LT."Qty. Picked";
        WarehouseActivityLine_PTT."Qty. Handled" := WarehouseShipmentLine_LT."Qty. Picked";
        WarehouseActivityLine_PTT."Qty. to Handle" := WarehouseShipmentLine_LT."Qty. Outstanding";
        WarehouseActivityLine_PTT.Modify();
    end;
}

