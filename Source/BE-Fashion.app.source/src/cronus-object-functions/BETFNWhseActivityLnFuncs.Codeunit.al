/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5079413 "BET FN Whse Activity Ln Funcs"
{
    // beterna CLI 24.02.19 Objekt erstellt, Code-Isolierung: Code aus COD7313 in Fkt. InsertFashionAttributes_FN ausgelagert
    // beterna CLI 25.04.19 Code-Isolierung: Code aus COD7312 in Fkt. OnCreateTempActivityLine_FN ausgelagert
    // beterna CLI 26.04.19 VAR-Parameter TempWarehouseActivityLine in Fkt. OnCreateTempActivityLine_FN auf temporär gesetzt
    // beterna CLI 01.08.19 Code-Isolierung: - FN-Funktionen aus TAB 5767 "Warehouse Activity Line" ausgelagert:
    //                                               - VerifyFashionAttributes_FN
    //                                               - GetItemVariant_FN
    //                                               - GetSingleFashionAttributes_FN
    //                                               - LookUpModelCard_FN
    //                                               - GetEAN_FN
    //                                       - Kommentare aus TAB5767 "Warehouse Activity Line" übernommen:
    //                                               - BEDAV USC 15.10.15+27.10.15 Anpassungen an neues Farbdatenmodell
    //                                               - BEDAV SF 22.02.16 Zentrale EAN FKT.
    // beterna KWE 22.08.2019 - "OnBeforeInsert_FN", "OnBeforeDelete_FN" aus TAB5767 ausgelagert
    // beterna KWE 27.08.2019 - "OnValidateItemNoOnAfterValidateUoMCode_FN", "OnValidateBinCodeOnAfterGetBin_FN",
    //                          "OnValidateVariantCodeOnAfterGetItemVariant_FN" aus TAB5767 ausgelagert
    // beterna KWE 28.08.2019 - "OnDeleteRelatedWhseActivLinesOnBeforeConfirm_FN", "OnDeleteRelatedWhseActivLinesOnBeforeConfirmDeleteLine_FN",
    //                          "OnDeleteRelatedWhseActivLinesOnBeforeMessage_FN" aus TAB5767 ausgelagert
    // beterna KWE 07.01.2020 - Events aus bc15cu2 übernommen


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure FillFNFieldsInWhseActivLine(WhseActivLine_PT: Record "Warehouse Activity Line"; PostedWhseReceiptLine_PT: Record "Posted Whse. Receipt Line")
    begin
        // beterna CLI 24.02.19
        // beterna MTH 31.05.18...
        WhseActivLine_PT."BET FN Item No 2" := PostedWhseReceiptLine_PT."BET FN Item No 2";
        WhseActivLine_PT."BET FN Colour" := PostedWhseReceiptLine_PT."BET FN Colour";
        WhseActivLine_PT."BET FN Size Run" := PostedWhseReceiptLine_PT."BET FN Size Run";
        WhseActivLine_PT."BET FN Size" := PostedWhseReceiptLine_PT."BET FN Size";
        WhseActivLine_PT."BET FN EAN Code" := PostedWhseReceiptLine_PT."BET FN EAN Code";
        WhseActivLine_PT."BET FN Create From User" := UserId();
        WhseActivLine_PT."BET FN Create Date" := WorkDate();
        WhseActivLine_PT."BET FN Create Time" := Time();
        WhseActivLine_PT."BET FN Process Type" := WhseActivLine_PT."BET FN Process Type"::Stacking;
        // ...beterna MTH 31.05.18
    end;

    [Scope('OnPrem')]
    procedure FillFNFieldsInTempActivityLine(var TempWarehouseActivityLine_PT: Record "Warehouse Activity Line" temporary)
    var
        Zone_LT: Record Zone;
        Bin_LT: Record Bin;
    begin
        // beterna CLI 25.04.19
        // beterna USC 07.09.2017 (#978)
        if TempWarehouseActivityLine_PT."Item No." <> '' then begin
            TempWarehouseActivityLine_PT.Validate("Item No.");
            if TempWarehouseActivityLine_PT."Variant Code" <> '' then
                TempWarehouseActivityLine_PT.Validate("Variant Code");
        end;

        if TempWarehouseActivityLine_PT."Bin Code" <> '' then
            TempWarehouseActivityLine_PT.Validate("Bin Code");

        if Bin_LT.Get(TempWarehouseActivityLine_PT."Location Code", TempWarehouseActivityLine_PT."Bin Code") then
            if Zone_LT.Get(TempWarehouseActivityLine_PT."Location Code", Bin_LT."Zone Code") then begin
                TempWarehouseActivityLine_PT."Zone Code" := Zone_LT.Code;
                TempWarehouseActivityLine_PT."Bin Type Code" := Zone_LT."Bin Type Code";
            end;

        TempWarehouseActivityLine_PT."BET FN Create Date" := WorkDate();
        TempWarehouseActivityLine_PT."BET FN Create Time" := Time();
        TempWarehouseActivityLine_PT."BET FN Create From User" := UserId();
    end;

    [Scope('OnPrem')]
    procedure VerifyFashionAttributes_FN(var WarehouseActivityLine_PT: Record "Warehouse Activity Line"; CalledByFieldNo_P: Integer)
    var
        ItemVariant_LT: Record "Item Variant";
        EAN_LT: Record "BET FN EAN";
    begin
        // beterna CLI 01.08.19 aus TAB 5767 Warehouse Activity Line
        // Fashion WHS...
        if WarehouseActivityLine_PT."Item No." = '' then
            exit;

        case true of
            CalledByFieldNo_P in [WarehouseActivityLine_PT.FieldNo("Variant Code")]:
                begin
                    if WarehouseActivityLine_PT."Variant Code" <> '' then begin
                        ItemVariant_LT.Get(WarehouseActivityLine_PT."Item No.", WarehouseActivityLine_PT."Variant Code");
                        WarehouseActivityLine_PT."BET FN Size Run" := ItemVariant_LT."BET FN Size Run";
                        WarehouseActivityLine_PT."BET FN Size" := ItemVariant_LT."BET FN Size";
                        WarehouseActivityLine_PT."BET FN Colour" := ItemVariant_LT."BET FN Colour";
                        WarehouseActivityLine_PT.Validate("BET FN Size Run");
                        WarehouseActivityLine_PT.Validate("BET FN Size");
                        WarehouseActivityLine_PT.Validate("BET FN Colour");
                    end else begin
                        WarehouseActivityLine_PT.Validate("BET FN Size Run", '');
                        WarehouseActivityLine_PT.Validate("BET FN Size", '');
                        WarehouseActivityLine_PT.Validate("BET FN Colour", '');
                    end;
                end;
            (CalledByFieldNo_P = WarehouseActivityLine_PT.FieldNo("BET FN Size Run")) or
            (CalledByFieldNo_P = WarehouseActivityLine_PT.FieldNo("BET FN Size")) or
            (CalledByFieldNo_P = WarehouseActivityLine_PT.FieldNo("BET FN Colour")):
                begin
                    if (WarehouseActivityLine_PT."BET FN Size Run" <> '') and (WarehouseActivityLine_PT."BET FN Size" <> '')
                        and (WarehouseActivityLine_PT."BET FN Colour" <> '')
                    then begin
                        GetItemVariant_FN(ItemVariant_LT,
                                            WarehouseActivityLine_PT."Item No.",
                                            WarehouseActivityLine_PT."BET FN Size Run",
                                            WarehouseActivityLine_PT."BET FN Size",
                                            WarehouseActivityLine_PT."BET FN Colour",
                                            true);
                        if ItemVariant_LT.Code <> WarehouseActivityLine_PT."Variant Code" then
                            WarehouseActivityLine_PT.Validate("Variant Code", ItemVariant_LT.Code);
                    end else
                        if WarehouseActivityLine_PT."Variant Code" <> '' then
                            WarehouseActivityLine_PT.Validate("Variant Code", '');
                end;
        end;

        WarehouseActivityLine_PT."BET FN EAN Code" := '';

        if WarehouseActivityLine_PT."Variant Code" <> '' then
            if GetEAN_FN(EAN_LT, WarehouseActivityLine_PT."Item No.", WarehouseActivityLine_PT."Variant Code") then
                WarehouseActivityLine_PT."BET FN EAN Code" := EAN_LT.Code;
        // ...Fashion WHS
    end;

    [Scope('OnPrem')]
    procedure GetItemVariant_FN(var ItemVariant_PT: Record "Item Variant"; ItemNo_P: Code[20]; SizeRunCode_P: Code[10]; SizeCode_P: Code[10]; ColourCode_P: Code[35]; ThrowError_P: Boolean): Boolean
    var
        MultipleVariantsExistErr: Label 'There are multiple variants for %1 %2, %3 %4, %5 %6, %7 %8.', Comment = '%1 %2 %3 %4 %5 %6 %7 %8';
    begin
        // beterna CLI 01.08.19 aus TAB 5767 Warehouse Activity Line
        // Fashion WHS...
        // BEDAV USC 27.10.15 ColourCode_P Code10 => Code35
        ItemVariant_PT.Reset();
        ItemVariant_PT.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
        ItemVariant_PT.SetRange("Item No.", ItemNo_P);
        ItemVariant_PT.SetRange("BET FN Size Run", SizeRunCode_P);
        ItemVariant_PT.SetRange("BET FN Size", SizeCode_P);
        ItemVariant_PT.SetRange("BET FN Colour", ColourCode_P);
        if ThrowError_P then begin
            ItemVariant_PT.FindFirst();
            if ItemVariant_PT.Next() <> 0 then
                Error(MultipleVariantsExistErr, ItemVariant_PT.FieldCaption("Item No."), ItemVariant_PT."Item No.",
                  ItemVariant_PT.FieldCaption("BET FN Size Run"), ItemVariant_PT."BET FN Size Run",
                  ItemVariant_PT.FieldCaption("BET FN Size"), ItemVariant_PT."BET FN Size",
                  ItemVariant_PT.FieldCaption("BET FN Colour"), ItemVariant_PT."BET FN Colour");
        end else begin
            if ItemVariant_PT.FindFirst() and (ItemVariant_PT.Next() = 0) then
                exit(true)
            else
                exit(false);
        end;
        // ...Fashion WHS
    end;

    [Scope('OnPrem')]
    procedure GetSingleFashionAttributes_FN(var WarehouseActivityLine_PT: Record "Warehouse Activity Line")
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        ItemVariant_LT: Record "Item Variant";
        SizesAss_LT: Record "BET FN Sizes Assigned";
    begin
        // beterna CLI 01.08.19 aus TAB 5767 Warehouse Activity Line
        // Fashion WHS...
        if WarehouseActivityLine_PT."Item No." = '' then
            exit;

        ItemVariant_LT.Reset();
        ItemVariant_LT.SetRange("Item No.", WarehouseActivityLine_PT."Item No.");
        if ItemVariant_LT.Find('-') and (ItemVariant_LT.Next() = 0) then
            WarehouseActivityLine_PT.Validate("Variant Code", ItemVariant_LT.Code)
        else begin
            ColoursAssigned_LT.Reset();
            ColoursAssigned_LT.SetRange("Item No.", WarehouseActivityLine_PT."Item No.");
            if ColoursAssigned_LT.Find('-') and (ColoursAssigned_LT.Next() = 0) then
                WarehouseActivityLine_PT.Validate("BET FN Colour", ColoursAssigned_LT."Colour Code");

            SizeRunsAssigned_LT.Reset();
            SizeRunsAssigned_LT.SetRange("Item No.", WarehouseActivityLine_PT."Item No.");
            if SizeRunsAssigned_LT.Find('-') and (SizeRunsAssigned_LT.Next() = 0) then begin
                WarehouseActivityLine_PT.Validate("BET FN Size Run", SizeRunsAssigned_LT."Size Run");

                SizesAss_LT.Reset();
                SizesAss_LT.SetRange("Size Run", SizeRunsAssigned_LT."Size Run");
                if SizesAss_LT.Find('-') and (SizesAss_LT.Next() = 0) then
                    WarehouseActivityLine_PT.Validate("BET FN Size", SizesAss_LT.Size);
            end;
        end;
        // ...Fashion WHS
    end;

    [Scope('OnPrem')]
    procedure LookUpModelCard_FN(var WarehouseActivityLine_PT: Record "Warehouse Activity Line")
    var
        Item_LT: Record Item;
        ModelCard_LP: Page "BET FN Model Card";
    begin
        // beterna CLI 01.08.19 aus TAB 5767 Warehouse Activity Line
        // Fashion WHS...
        Clear(Item_LT);
        Item_LT.SetRange("No.", WarehouseActivityLine_PT."Item No.");
        Clear(ModelCard_LP);
        ModelCard_LP.SetTableView(Item_LT);
        ModelCard_LP.RunModal();
        // ...Fashion WHS
    end;

    [Scope('OnPrem')]
    procedure GetEAN_FN(var EAN_PT: Record "BET FN EAN"; ItemNo_P: Code[20]; VariantCode_P: Code[10]): Boolean
    begin
        // beterna CLI 01.08.19 aus TAB 5767 Warehouse Activity Line
        // Fashion WHS...
        exit(EAN_PT.GetEAN_FN(ItemNo_P, VariantCode_P, EAN_PT));  // BEDAV SF 22.02.16
        // ...Fashion WHS
    end;

    [Scope('OnPrem')]
    procedure VerifyFashionAttributesOnBeforeInsert(var WarehouseActivityLine_PT: Record "Warehouse Activity Line")
    var
        WarehouseActivityHeader_LT: Record "Warehouse Activity Header";
    begin
        // beterna KWE 22.08.2019
        // Übernommen aus TAB5767 "Warehouse Activity Line" - OnInsert().
        // Fashion WHS
        VerifyFashionAttributes_FN(WarehouseActivityLine_PT, WarehouseActivityLine_PT.FieldNo("Variant Code"));  // beterna THK 11.05.20
    end;

    [Scope('OnPrem')]
    procedure SetProcessType(var WarehouseActivityLine_PT: Record "Warehouse Activity Line")
    var
        WarehouseActivityHeader_LT: Record "Warehouse Activity Header";
    begin
        // beterna KWE 22.08.2019
        // Übernommen aus TAB5767 "Warehouse Activity Line" - OnInsert().
        // Fashion WHS
        if WarehouseActivityHeader_LT.Get(WarehouseActivityLine_PT."Activity Type", WarehouseActivityLine_PT."No.") then
            WarehouseActivityLine_PT."BET FN Process Type" := WarehouseActivityHeader_LT."BET FN Process Type";
    end;

    [Scope('OnPrem')]
    procedure OnValidateItemNoOnAfterValidateUoMCode_FN(var WarehouseActivityLine_PT: Record "Warehouse Activity Line"; var Item_PT: Record Item; CurrFieldNo_P: Integer)
    begin
        // beterna KWE 27.08.2019
        // Übernommen aus TAB5767 "Warehouse Activity Line" Item No. - OnValidate().
        // Fashion WHS
        WarehouseActivityLine_PT."BET FN Item No 2" := Item_PT."No. 2";

        if CurrFieldNo_P = WarehouseActivityLine_PT.FieldNo(WarehouseActivityLine_PT."Item No.") then
            GetSingleFashionAttributes_FN(WarehouseActivityLine_PT);

    end;

    [Scope('OnPrem')]
    procedure FillZoneCode(var WarehouseActivityLine_PT: Record "Warehouse Activity Line"; var Bin_PT: Record Bin)
    begin
        // beterna KWE 27.08.2019
        // Übernommen aus TAB5767 "Warehouse Activity Line" Bin Code - OnValidate().
        // Fashion WHS

        WarehouseActivityLine_PT."Zone Code" := Bin_PT."Zone Code";
    end;

    [Scope('OnPrem')]
    procedure VerifyFashionAttributesOnAfterGetItemVariant(var WarehouseActivityLine_PT: Record "Warehouse Activity Line"; var ItemVariant_PT: Record "Item Variant"; var IsHandled_P: Boolean)
    begin
        // beterna KWE 27.08.2019
        // Übernommen aus TAB5767 "Warehouse Activity Line" Variant Code - OnValidate().
        // Fashion WHS
        VerifyFashionAttributes_FN(WarehouseActivityLine_PT, WarehouseActivityLine_PT.FieldNo(WarehouseActivityLine_PT."Variant Code"));

        IsHandled_P := true;
    end;

    #region [pmde]
    procedure OnBeforeWhseActivHeaderInsert(FirstWhseDocNo: Code[20]; LastWhseDocNo: Code[20])
    var
        WarehouseActivityHeader_LT: Record "Warehouse Activity Header";
        NoPickingDocumentErr: Label 'No picking document found. Please check internal.';
    begin
        //beterna SFI 14.04.20
        WarehouseActivityHeader_LT.Reset();
        WarehouseActivityHeader_LT.SetRange(Type, WarehouseActivityHeader_LT.Type::Pick);
        WarehouseActivityHeader_LT.SetRange("No.", FirstWhseDocNo, LastWhseDocNo);
        if not WarehouseActivityHeader_LT.FindSet(true, false) then
            Error(NoPickingDocumentErr);

        SetValuesFromLineOnHeaders(WarehouseActivityHeader_LT);
    end;

    local procedure SetValuesFromLineOnHeaders(var WarehouseActivityHeader_PT: Record "Warehouse Activity Header")
    var
        WarehouseActivityLine_LT: Record "Warehouse Activity Line";
    begin
        //beterna SFI 14.04.20
        WarehouseActivityHeader_PT.FindSet();
        repeat
            SetValuesFromLineOnHeader(WarehouseActivityHeader_PT);
        until WarehouseActivityHeader_PT.Next() = 0;
    end;

    local procedure SetValuesFromLineOnHeader(var WarehouseActivityHeader_PT: Record "Warehouse Activity Header")
    var
        WarehouseActivityLine_LT: Record "Warehouse Activity Line";
        HeaderIsChanged_L: Boolean;
        FirstLine_P: Boolean;
    begin
        //beterna SFI 14.04.20
        FirstLine_P := true;
        Clear(HeaderIsChanged_L);
        WarehouseActivityLine_LT.Reset();
        WarehouseActivityLine_LT.SetRange("Activity Type", WarehouseActivityHeader_PT.Type);
        WarehouseActivityLine_LT.SetRange("No.", WarehouseActivityHeader_PT."No.");
        WarehouseActivityLine_LT.SetRange("Action Type", WarehouseActivityLine_LT."Action Type"::Take);
        WarehouseActivityLine_LT.SetCurrentKey("Whse. Document No.", "Whse. Document Type", "Activity Type", "Whse. Document Line No.", "Action Type", "Unit of Measure Code", "Original Breakbulk", "Breakbulk No.", "Lot No.", "Serial No.", "Assemble to Order");
        WarehouseActivityLine_LT.FindSet(false, false);
        repeat
            SetShipmentDateOnHeader(WarehouseActivityHeader_PT, WarehouseActivityLine_LT, HeaderIsChanged_L);
            SetWhsDocumentOnHeader(WarehouseActivityHeader_PT, WarehouseActivityLine_LT, FirstLine_P, HeaderIsChanged_L);
        until WarehouseActivityLine_LT.Next() = 0;

        if HeaderIsChanged_L then
            WarehouseActivityHeader_PT.Modify();
    end;

    local procedure SetShipmentDateOnHeader(var WarehouseActivityHeader_PT: Record "Warehouse Activity Header"; WarehouseActivityLine_PT: Record "Warehouse Activity Line"; var HeaderIsChanged_P: Boolean)
    begin
        //beterna SFI 14.04.20
        if WarehouseActivityHeader_PT."Shipment Date" = 0D then begin
            WarehouseActivityHeader_PT."Shipment Date" := WarehouseActivityLine_PT."Starting Date";
            HeaderIsChanged_P := true;
        end;

        if WarehouseActivityLine_PT."Starting Date" < WarehouseActivityHeader_PT."Shipment Date" then begin
            WarehouseActivityHeader_PT."Shipment Date" := WarehouseActivityLine_PT."Starting Date";
            HeaderIsChanged_P := true;
        end;
    end;

    local procedure SetWhsDocumentOnHeader(var WarehouseActivityHeader_PT: Record "Warehouse Activity Header"; WarehouseActivityLine_PT: Record "Warehouse Activity Line"; var FirstLine_P: Boolean; var HeaderIsChanged_P: Boolean)
    var
        WarehouseShipmentHeader_LT: Record "Warehouse Shipment Header";
    begin
        //beterna SFI 15.04.20
        //wenn nur ein Whse Docu dann auf Kopf schreiben, ansonsten leeren und Multiorder
        if not FirstLine_P and (WarehouseActivityHeader_PT."BET FN Whse Document No" = '') then
            exit;

        if FirstLine_P then begin
            if WarehouseActivityHeader_PT."BET FN Whse Document No" = '' then begin
                WarehouseShipmentHeader_LT.Get(WarehouseActivityLine_PT."Whse. Document No.");

                WarehouseActivityHeader_PT."BET FN Whse Document Type" := WarehouseActivityLine_PT."Whse. Document Type";
                WarehouseActivityHeader_PT."BET FN Whse Document No" := WarehouseActivityLine_PT."Whse. Document No.";
                WarehouseActivityHeader_PT."BET FN Picking Type" := WarehouseShipmentHeader_LT."BET FN Picking Type";
                HeaderIsChanged_P := true;
            end;
            FirstLine_P := false;
        end;

        if (WarehouseActivityHeader_PT."BET FN Whse Document No" <> WarehouseActivityLine_PT."Whse. Document No.") then begin

            WarehouseActivityHeader_PT."BET FN Whse Document Type" := WarehouseActivityHeader_PT."BET FN Whse Document Type"::" ";
            WarehouseActivityHeader_PT."BET FN Whse Document No" := '';

            //Multi und Ein EinzelAuftrag sollten nicht vermischt werden
            WarehouseActivityLine_PT.TestField("Whse. Document Type", WarehouseActivityLine_PT."Whse. Document Type"::Shipment);
            WarehouseShipmentHeader_LT.Get(WarehouseActivityLine_PT."Whse. Document No.");

            if WarehouseActivityHeader_PT."BET FN Picking Type" = WarehouseActivityHeader_PT."BET FN Picking Type"::"Single Order" then
                WarehouseActivityHeader_PT."BET FN Picking Type" := WarehouseShipmentHeader_LT."BET FN Picking Type";
            WarehouseActivityHeader_PT.TestField("BET FN Picking Type", WarehouseActivityHeader_PT."BET FN Picking Type");
            HeaderIsChanged_P := true;

        end;
    end;

    procedure FillPickWkshLine(var WarehouseActivityLine_PT: Record "Warehouse Activity Line"; WhseWorksheetLine_PT: Record "Whse. Worksheet Line")
    begin
        //beterna SFI 15.04.20
        WarehouseActivityLine_PT."Starting Date" := WhseWorksheetLine_PT."Shipment Date";
    end;

    procedure OnBeforeRunWhseCreatePick(var WhseWorksheetLine_PT: Record "Whse. Worksheet Line"; var IsHandled_P: Boolean)
    begin
        // beterna SFI 17.04.20
        CreateWhsePick(WhseWorksheetLine_PT);
        IsHandled_P := true;
    end;

    local procedure CreateWhsePick(var WhseWorksheetLine_PT: Record "Whse. Worksheet Line")
    var
        WkshPickLine_LT: Record "Whse. Worksheet Line";
        WhseCreatePick_LR: Report "Create Pick";
    begin
        WkshPickLine_LT.Copy(WhseWorksheetLine_PT);
        WhseCreatePick_LR.SetWkshPickLine(WkshPickLine_LT);

        WhseCreatePick_LR.InitializeReport(
          '',
          0,
          0,
          Enum::"Whse. Activity Sorting Method"::"Bin Ranking",
          false,
          false,
          false,
          false,
          false,
          false,
          false,
          false,
          false);

        WhseCreatePick_LR.RunModal();
        if WhseCreatePick_LR.GetResultMessage() then
            WhseWorksheetLine_PT.AutofillQtyToHandle(WhseWorksheetLine_PT);
        Clear(WhseCreatePick_LR);

        WhseWorksheetLine_PT.Reset();
        WhseWorksheetLine_PT.SetCurrentKey("Worksheet Template Name", Name, "Location Code", "Sorting Sequence No.");
        WhseWorksheetLine_PT.FilterGroup(2);
        WhseWorksheetLine_PT.SetRange("Worksheet Template Name", WhseWorksheetLine_PT."Worksheet Template Name");
        WhseWorksheetLine_PT.SetRange(Name, WhseWorksheetLine_PT.Name);
        WhseWorksheetLine_PT.SetRange("Location Code", WhseWorksheetLine_PT."Location Code");
        WhseWorksheetLine_PT.FilterGroup(0);
    end;

    #endregion [pmde]

    procedure HideMessage(var IsHandled_P: Boolean)
    begin
        IsHandled_P := true;
    end;
}

