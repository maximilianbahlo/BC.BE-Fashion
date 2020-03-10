codeunit 5079413 "Whse.Activ.-Line Functions"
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
    procedure InsertFashionAttributes_FN(WhseActivLine_PT: Record "Warehouse Activity Line"; PostedWhseReceiptLine_PT: Record "Posted Whse. Receipt Line")
    begin
        // beterna CLI 24.02.19
        // beterna MTH 31.05.18...
        WhseActivLine_PT."Item No. 2" := PostedWhseReceiptLine_PT."Item No. 2";
        WhseActivLine_PT.Colour := PostedWhseReceiptLine_PT.Colour;
        WhseActivLine_PT."Size Run" := PostedWhseReceiptLine_PT."Size Run";
        WhseActivLine_PT.Size := PostedWhseReceiptLine_PT.Size;
        WhseActivLine_PT."EAN-Code" := PostedWhseReceiptLine_PT."EAN-Code";
        WhseActivLine_PT."Create from user" := UserId();
        WhseActivLine_PT."Create Date" := WorkDate();
        WhseActivLine_PT."Create Time" := Time();
        WhseActivLine_PT."Process Type" := WhseActivLine_PT."Process Type"::Stacking;
        // ...beterna MTH 31.05.18
    end;

    [Scope('OnPrem')]
    procedure OnCreateTempActivityLine_FN(var TempWarehouseActivityLine_PT: Record "Warehouse Activity Line" temporary)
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

        TempWarehouseActivityLine_PT."Create Date" := WorkDate();
        TempWarehouseActivityLine_PT."Create Time" := Time();
        TempWarehouseActivityLine_PT."Create from user" := UserId();
    end;

    [Scope('OnPrem')]
    procedure VerifyFashionAttributes_FN(var WarehouseActivityLine_PT: Record "Warehouse Activity Line"; CalledByFieldNo_P: Integer)
    var
        ItemVariant_LT: Record "Item Variant";
        EAN_LT: Record EAN;
    begin
        // beterna CLI 01.08.19 aus TAB 5767 Warehouse Activity Line
        // Fashion WHS...
        if WarehouseActivityLine_PT."Item No." = '' then
            exit;

        case true of
            CalledByFieldNo_P in [WarehouseActivityLine_PT.FieldNo("Variant Code")]:
                if WarehouseActivityLine_PT."Variant Code" <> '' then begin
                    ItemVariant_LT.Get(WarehouseActivityLine_PT."Item No.", WarehouseActivityLine_PT."Variant Code");
                    WarehouseActivityLine_PT."Size Run" := ItemVariant_LT."Size Run";
                    WarehouseActivityLine_PT.Size := ItemVariant_LT.Size;
                    WarehouseActivityLine_PT.Colour := ItemVariant_LT.Colour;
                    WarehouseActivityLine_PT.Validate("Size Run");
                    WarehouseActivityLine_PT.Validate(Size);
                    WarehouseActivityLine_PT.Validate(Colour);
                end else begin
                    WarehouseActivityLine_PT.Validate("Size Run", '');
                    WarehouseActivityLine_PT.Validate(Size, '');
                    WarehouseActivityLine_PT.Validate(Colour, '');
                end;
            (CalledByFieldNo_P = WarehouseActivityLine_PT.FieldNo("Size Run")) or
            (CalledByFieldNo_P = WarehouseActivityLine_PT.FieldNo(Size)) or
            (CalledByFieldNo_P = WarehouseActivityLine_PT.FieldNo(Colour)):
                if (WarehouseActivityLine_PT."Size Run" <> '') and (WarehouseActivityLine_PT.Size <> '')
                    and (WarehouseActivityLine_PT.Colour <> '')
                then begin
                    GetItemVariant_FN(ItemVariant_LT,
                                        WarehouseActivityLine_PT."Item No.",
                                        WarehouseActivityLine_PT."Size Run",
                                        WarehouseActivityLine_PT.Size,
                                        WarehouseActivityLine_PT.Colour,
                                        true);
                    if ItemVariant_LT.Code <> WarehouseActivityLine_PT."Variant Code" then
                        WarehouseActivityLine_PT.Validate("Variant Code", ItemVariant_LT.Code);
                end else
                    if WarehouseActivityLine_PT."Variant Code" <> '' then
                        WarehouseActivityLine_PT.Validate("Variant Code", '');
        end;

        WarehouseActivityLine_PT."EAN-Code" := '';

        if WarehouseActivityLine_PT."Variant Code" <> '' then
            if GetEAN_FN(EAN_LT, WarehouseActivityLine_PT."Item No.", WarehouseActivityLine_PT."Variant Code") then
                WarehouseActivityLine_PT."EAN-Code" := EAN_LT.Code;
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
        ItemVariant_PT.SetCurrentKey("Item No.", "Size Run", Size, Colour);
        ItemVariant_PT.SetRange("Item No.", ItemNo_P);
        ItemVariant_PT.SetRange("Size Run", SizeRunCode_P);
        ItemVariant_PT.SetRange(Size, SizeCode_P);
        ItemVariant_PT.SetRange(Colour, ColourCode_P);
        if ThrowError_P then begin
            ItemVariant_PT.FindFirst();
            if ItemVariant_PT.Next() <> 0 then
                Error(MultipleVariantsExistErr, ItemVariant_PT.FieldCaption("Item No."), ItemVariant_PT."Item No.",
                  ItemVariant_PT.FieldCaption("Size Run"), ItemVariant_PT."Size Run",
                  ItemVariant_PT.FieldCaption(Size), ItemVariant_PT.Size,
                  ItemVariant_PT.FieldCaption(Colour), ItemVariant_PT.Colour);
        end else
            if ItemVariant_PT.FindFirst() and (ItemVariant_PT.Next() = 0) then
                exit(true)
            else
                exit(false);
        // ...Fashion WHS
    end;

    [Scope('OnPrem')]
    procedure GetSingleFashionAttributes_FN(var WarehouseActivityLine_PT: Record "Warehouse Activity Line")
    var
        ColoursAssigned_LT: Record "Colours Assigned";
        SizeRunsAssigned_LT: Record "Size Runs Assigned";
        ItemVariant_LT: Record "Item Variant";
        SizesAss_LT: Record "Sizes Assigned";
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
                WarehouseActivityLine_PT.Validate(Colour, ColoursAssigned_LT."Colour Code");

            SizeRunsAssigned_LT.Reset();
            SizeRunsAssigned_LT.SetRange("Item No.", WarehouseActivityLine_PT."Item No.");
            if SizeRunsAssigned_LT.Find('-') and (SizeRunsAssigned_LT.Next() = 0) then begin
                WarehouseActivityLine_PT.Validate("Size Run", SizeRunsAssigned_LT."Size Run");

                SizesAss_LT.Reset();
                SizesAss_LT.SetRange("Size Run", SizeRunsAssigned_LT."Size Run");
                if SizesAss_LT.Find('-') and (SizesAss_LT.Next() = 0) then
                    WarehouseActivityLine_PT.Validate(Size, SizesAss_LT.Size);
            end;
        end;
        // ...Fashion WHS
    end;

    [Scope('OnPrem')]
    procedure LookUpModelCard_FN(var WarehouseActivityLine_PT: Record "Warehouse Activity Line")
    var
        Item_LT: Record Item;
        ModelCard_LP: Page "Model Card";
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
    procedure GetEAN_FN(var EAN_PT: Record EAN; ItemNo_P: Code[20]; VariantCode_P: Code[10]): Boolean
    begin
        // beterna CLI 01.08.19 aus TAB 5767 Warehouse Activity Line
        // Fashion WHS...
        exit(EAN_PT.GetEAN_FN(ItemNo_P, VariantCode_P, EAN_PT));  // BEDAV SF 22.02.16
        // ...Fashion WHS
    end;

    [Scope('OnPrem')]
    procedure OnBeforeInsert_FN(var WarehouseActivityLine_PT: Record "Warehouse Activity Line"; RunTrigger_P: Boolean)
    var
        WarehouseActivityHeader_LT: Record "Warehouse Activity Header";
    begin
        // beterna KWE 22.08.2019
        // Übernommen aus TAB5767 "Warehouse Activity Line" - OnInsert().
        // Fashion WHS
        with WarehouseActivityLine_PT do
            if WarehouseActivityHeader_LT.Get("Activity Type", "No.") then
                "Process Type" := WarehouseActivityHeader_LT."Process Type";
    end;

    [Scope('OnPrem')]
    procedure OnBeforeDelete_FN(var WarehouseActivityLine_PT: Record "Warehouse Activity Line"; RunTrigger_P: Boolean)
    var
        WarehouseActivityHeader_LT: Record "Warehouse Activity Header";
    begin
        // beterna KWE 22.08.2019
        // Übernommen aus TAB5767 "Warehouse Activity Line" - OnDelete().

        with WarehouseActivityLine_PT do begin
            // Fashion WHS...
            // beterna CLI 09.08.19...
            // SetDontShowMessage_FN(TRUE);
            WarehouseActivityHeader_LT.Get("Activity Type", "No.");
            WarehouseActivityHeader_LT."Do not show Delete Message" := true;
            // ...beterna CLI 09.08.19
            // ...Fashion WHS
        end;
    end;

    [Scope('OnPrem')]
    procedure OnValidateItemNoOnAfterValidateUoMCode_FN(var WarehouseActivityLine_PT: Record "Warehouse Activity Line"; var Item_PT: Record Item; CurrFieldNo_P: Integer)
    begin
        // beterna KWE 27.08.2019
        // Übernommen aus TAB5767 "Warehouse Activity Line" Item No. - OnValidate().
        // Fashion WHS

        with WarehouseActivityLine_PT do begin
            "Item No. 2" := Item_PT."No. 2";

            if CurrFieldNo_P = FieldNo("Item No.") then
                GetSingleFashionAttributes_FN(WarehouseActivityLine_PT);
        end;
    end;

    [Scope('OnPrem')]
    procedure OnValidateBinCodeOnAfterGetBin_FN(var WarehouseActivityLine_PT: Record "Warehouse Activity Line"; var Bin_PT: Record Bin)
    begin
        // beterna KWE 27.08.2019
        // Übernommen aus TAB5767 "Warehouse Activity Line" Bin Code - OnValidate().
        // Fashion WHS

        with WarehouseActivityLine_PT do
            // Zone füllen, unabhängig davon, ob Location = "Directed Put-away and Pick" --> Ja ist
            "Zone Code" := Bin_PT."Zone Code";
    end;

    [Scope('OnPrem')]
    procedure OnValidateVariantCodeOnAfterGetItemVariant_FN(var WarehouseActivityLine_PT: Record "Warehouse Activity Line"; var ItemVariant_PT: Record "Item Variant"; var IsHandled_P: Boolean)
    begin
        // beterna KWE 27.08.2019
        // Übernommen aus TAB5767 "Warehouse Activity Line" Variant Code - OnValidate().
        // Fashion WHS
        with WarehouseActivityLine_PT do
            VerifyFashionAttributes_FN(WarehouseActivityLine_PT, FieldNo("Variant Code"));

        IsHandled_P := true;
    end;

    [Scope('OnPrem')]
    procedure OnBeforeConfirmWhseActivLinesDeletionRecreate_FN(var WarehouseActivityLine_PT: Record "Warehouse Activity Line"; var IsHandled_P: Boolean)
    var
        WarehouseActivityHeader_LT: Record "Warehouse Activity Header";
    begin
        // beterna KWE 28.08.2019
        // Übernommen aus TAB5767 "Warehouse Activity Line" DeleteRelatedWhseActivLines().

        // Fashion WHS...
        // beterna CLI 09.08.19...
        //IF DontShowMessage_G THEN
        WarehouseActivityHeader_LT.Get(WarehouseActivityLine_PT."Activity Type", WarehouseActivityLine_PT."No.");
        if WarehouseActivityHeader_LT."Do not show Delete Message" then
            // ...beterna CLI 09.08.19
            // beterna KWE 28.08.2019 ...
            //Confirmed := TRUE
            IsHandled_P := true;
        // ... beterna KWE 28.08.2019
        // ...Fashion WHS
    end;

    [Scope('OnPrem')]
    procedure OnBeforeConfirmWhseActivLinesDeletionOutOfBalance_FN(var WarehouseActivityLine_PT: Record "Warehouse Activity Line"; var IsHandled_P: Boolean)
    var
        WarehouseActivityHeader_LT: Record "Warehouse Activity Header";
    begin
        // beterna KWE 28.08.2019
        // Übernommen aus TAB5767 "Warehouse Activity Line" DeleteRelatedWhseActivLines().

        // Fashion WHS...
        // beterna CLI 09.08.19...
        // IF DontShowMessage_G THEN
        WarehouseActivityHeader_LT.Get(WarehouseActivityLine_PT."Activity Type", WarehouseActivityLine_PT."No.");
        if WarehouseActivityHeader_LT."Do not show Delete Message" then
            // ...beterna CLI 09.08.19
            // beterna KWE 28.08.2019 ...
            //ConfirmDeleteLine := TRUE
            //ELSE
            IsHandled_P := true;
        // ... beterna KWE 28.08.2019
        // ...Fashion WHS
    end;

    [Scope('OnPrem')]
    procedure OnBeforeShowDeletedMessage_FN(var WarehouseActivityLine_PT: Record "Warehouse Activity Line"; var IsHandled_P: Boolean)
    var
        WarehouseActivityHeader_LT: Record "Warehouse Activity Header";
    begin
        // beterna KWE 28.08.2019
        // Übernommen aus TAB5767 "Warehouse Activity Line" DeleteRelatedWhseActivLines().

        // Fashion WHS...
        // beterna CLI 09.08.19...
        // IF NOT DontShowMessage_G THEN
        WarehouseActivityHeader_LT.Get(WarehouseActivityLine_PT."Activity Type", WarehouseActivityLine_PT."No.");
        if WarehouseActivityHeader_LT."Do not show Delete Message" then
            // beterna KWE 28.08.2019 ...
            IsHandled_P := true;
        // ... beterna KWE 28.08.2019
        // ...beterna CLI 09.08.19
        // ...Fashion WHS
    end;
}

