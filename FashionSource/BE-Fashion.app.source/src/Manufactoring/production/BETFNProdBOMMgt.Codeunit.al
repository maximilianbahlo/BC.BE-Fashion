/// <summary>
/// [production]
/// Modules: 
/// </summary>
codeunit 5138650 "BET FN Prod BOM Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN Colours Assigned" = r,
                      tabledata "BET FN Prod BOM Colour Mtx" = rmid,
                      tabledata "BET FN Prod BOM Consump" = rmid,
                      tabledata "BET FN Prod BOM Mtx Buf" = rim,
                      tabledata "BET FN Prod BOM Size Mtx" = rmid,
                      tabledata "BET FN Size Runs Assigned" = r,
                      tabledata "BET FN Sizes Assigned" = rid,
                      tabledata "Item" = r,
                      tabledata "Item Variant" = r,
                      tabledata "Production BOM Line" = rmid;

    var
        NoSizeFoundToSizeRunErr: Label 'No size %1 found to size run %2.', Comment = '%1 %2';

    procedure CreateMatrixSize(ProdBomNo_P: Code[20]; Item_PT: Record Item; var ProdBOMMatrixBuffer_PT: Record "BET FN Prod BOM Mtx Buf")
    var
        ProdBOMMatrixBufferSize_LT: Record "BET FN Prod BOM Mtx Buf";
        ProdBOMSize_LT: Record "BET FN Prod BOM Size Mtx";
        SizeRunsAss_LT: Record "BET FN Size Runs Assigned";
        SizeRunsAssIngr_LT: Record "BET FN Size Runs Assigned";
        ProdBOMLine_LT: Record "Production BOM Line";
        RecRef_L: RecordRef;
        RecRefIngredientLine_L: RecordRef;
        RecRefSizes_L: RecordRef;
        FieldRefIngredientLine_L: FieldRef;
        TmpSize_L: Code[10];
        EntrySize_L: Integer;
        i_L: Integer;
        LineNo_L: Integer;
        IngredientHasNoSizeRunErr: Label 'Ingredient has no size run.';
        IsHandled_L: Boolean;
    begin
        OnBeforeCreateMatrixSize(ProdBomNo_P, Item_PT, ProdBOMMatrixBuffer_PT, IsHandled_L);
        if IsHandled_L then
            exit;

        SizeRunsAss_LT.Reset();
        SizeRunsAss_LT.SetCurrentKey("Item No.");
        SizeRunsAss_LT.SetRange("Item No.", Item_PT."No.");
        if SizeRunsAss_LT.FindSet(false) then begin
            LineNo_L := 0;
            repeat
                LineNo_L += 1;
                ProdBOMMatrixBuffer_PT.Init();
                CreateSizeLine(Item_PT."No.", '', SizeRunsAss_LT."Size Run", ProdBOMMatrixBuffer_PT, LineNo_L, RecRefSizes_L);
                ProdBOMMatrixBufferSize_LT := ProdBOMMatrixBuffer_PT;
                EntrySize_L := LineNo_L;

                ProdBOMLine_LT.Reset();
                ProdBOMLine_LT.SetCurrentKey("Production BOM No.", "BET FN Base BOM");
                ProdBOMLine_LT.SetRange("Production BOM No.", ProdBomNo_P);
                ProdBOMLine_LT.SetRange("BET FN Base BOM", true);
                ProdBOMLine_LT.SetRange(Type, ProdBOMLine_LT.Type::Item);
                if ProdBOMLine_LT.FindSet(false) then
                    repeat
                        LineNo_L += 1;
                        SizeRunsAssIngr_LT.Reset();
                        SizeRunsAssIngr_LT.SetCurrentKey("Item No.");
                        SizeRunsAssIngr_LT.SetRange("Item No.", ProdBOMLine_LT."No.");

                        if not SizeRunsAssIngr_LT.FindSet(false) then
                            Error(IngredientHasNoSizeRunErr);

                        repeat

                            ProdBOMMatrixBuffer_PT.Init();
                            ProdBOMMatrixBuffer_PT."Entry No." := LineNo_L;
                            ProdBOMMatrixBuffer_PT."Ingredient No." := ProdBOMLine_LT."No.";
                            ProdBOMMatrixBuffer_PT."Ingredient No. 2" := ProdBOMLine_LT."BET FN No 2";
                            ProdBOMMatrixBuffer_PT."Ingredient Size Run" := SizeRunsAssIngr_LT."Size Run";
                            ProdBOMMatrixBuffer_PT."Ingredient Unit of Measure" := ProdBOMLine_LT."Unit of Measure Code";
                            ProdBOMMatrixBuffer_PT."Prod. BOM No." := ProdBOMLine_LT."Production BOM No.";
                            ProdBOMMatrixBuffer_PT."Prod. BOM Line No." := ProdBOMLine_LT."Line No.";
                            ProdBOMMatrixBuffer_PT."Model No." := Item_PT."No.";
                            ProdBOMMatrixBuffer_PT."Model Size Run" := SizeRunsAss_LT."Size Run";
                            ProdBOMMatrixBuffer_PT."Line Type" := ProdBOMMatrixBuffer_PT."Line Type"::Component;
                            ProdBOMMatrixBuffer_PT."Item Description" := ProdBOMLine_LT.Description;
                            ProdBOMMatrixBuffer_PT."Entry No. Size" := EntrySize_L;
                            ProdBOMMatrixBuffer_PT.Insert();

                            // show component size from table
                            RecRef_L.GetTable(ProdBOMMatrixBufferSize_LT);
                            RecRefIngredientLine_L.GetTable(ProdBOMMatrixBuffer_PT);

                            for i_L := ProdBOMMatrixBufferSize_LT.FieldNo("Field 1") to ProdBOMMatrixBufferSize_LT.FieldNo("Field 20") do begin
                                Clear(TmpSize_L);
                                TmpSize_L := Format(RecRefSizes_L.Field(i_L));

                                ProdBOMSize_LT.Reset();
                                ProdBOMSize_LT.SetCurrentKey("Production BOM No.", "Prod. BOM Line No. Base");
                                ProdBOMSize_LT.SetRange("Production BOM No.", ProdBOMMatrixBuffer_PT."Prod. BOM No.");
                                ProdBOMSize_LT.SetRange("Prod. BOM Line No. Base", ProdBOMMatrixBuffer_PT."Prod. BOM Line No.");
                                ProdBOMSize_LT.SetRange("Model No.", ProdBOMMatrixBuffer_PT."Model No.");
                                ProdBOMSize_LT.SetRange("Model Size Run", ProdBOMMatrixBuffer_PT."Model Size Run");
                                ProdBOMSize_LT.SetRange("Model Size", TmpSize_L);
                                ProdBOMSize_LT.SetRange("Ingredient No.", ProdBOMMatrixBuffer_PT."Ingredient No.");
                                ProdBOMSize_LT.SetRange("Ingredient Size Run", ProdBOMMatrixBuffer_PT."Ingredient Size Run");
                                if ProdBOMSize_LT.FindFirst() then begin
                                    FieldRefIngredientLine_L := RecRefIngredientLine_L.Field(i_L);
                                    FieldRefIngredientLine_L.Value(ProdBOMSize_LT."Ingredient Size");
                                    RecRefIngredientLine_L.Modify();
                                end;
                            end;
                            LineNo_L += 1;
                        until SizeRunsAssIngr_LT.Next() = 0;
                    until ProdBOMLine_LT.Next() = 0;
            until SizeRunsAss_LT.Next() = 0;
        end;
    end;

    procedure MatrixSizeLookup(var ProdBOMMatrixBuffer_PT: Record "BET FN Prod BOM Mtx Buf") ReturnValue: Code[10]
    var
        SizesAssigned_LT: Record "BET FN Sizes Assigned";
        IsHandled_L: Boolean;
    begin
        OnBeforeMatrixSizeLookup(ProdBOMMatrixBuffer_PT, IsHandled_L, ReturnValue);
        if IsHandled_L then
            exit(ReturnValue);

        SizesAssigned_LT.Reset();
        SizesAssigned_LT.SetRange("Size Run", ProdBOMMatrixBuffer_PT."Ingredient Size Run");
        if Page.RunModal(0, SizesAssigned_LT) = Action::LookupOK then
            exit(SizesAssigned_LT.Size);
    end;

    procedure MatrixSizeInsertSize(var CurrentProdBOMMatrixBuffer_PT: Record "BET FN Prod BOM Mtx Buf"; var ProdBOMMatrixBuffer_PT: Record "BET FN Prod BOM Mtx Buf"; SizeIngredient_P: Code[10]; FildNoSize_P: Integer; SizeIngredientOld_P: Code[10])
    var
        ProdBOMConsumption_LT: Record "BET FN Prod BOM Consump";
        ProdBOMSize_LT: Record "BET FN Prod BOM Size Mtx";
        SizesAssigned_LT: Record "BET FN Sizes Assigned";
        ItemVariant_LT: Record "Item Variant";
        TempProdBOMMatrixBuffer_LTT: Record "BET FN Prod BOM Mtx Buf" temporary;
        RecRef_L: RecordRef;
        SizeModel_L: Code[10];
        LineNo_L: Integer;
        IsHandled_L: Boolean;
    begin
        OnBeforeMatrixSizeInsertSize(CurrentProdBOMMatrixBuffer_PT, ProdBOMMatrixBuffer_PT, SizeIngredient_P, FildNoSize_P, SizeIngredientOld_P, IsHandled_L);
        if IsHandled_L then
            exit;

        TempProdBOMMatrixBuffer_LTT.Copy(ProdBOMMatrixBuffer_PT, true);
        if SizeIngredient_P <> '' then begin
            ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
            ItemVariant_LT.SetRange("Item No.", ProdBOMMatrixBuffer_PT."Ingredient No.");
            ItemVariant_LT.SetRange("BET FN Size Run", ProdBOMMatrixBuffer_PT."Ingredient Size Run");
            ItemVariant_LT.SetRange("BET FN Size", SizeIngredient_P);
            if ItemVariant_LT.IsEmpty() then
                exit;
        end;

        Clear(SizeModel_L);
        ProdBOMMatrixBuffer_PT.Get(CurrentProdBOMMatrixBuffer_PT."Entry No. Size");
        RecRef_L.GetTable(ProdBOMMatrixBuffer_PT);
        Evaluate(SizeModel_L, Format(RecRef_L.Field(FildNoSize_P)));

        // delete old value from size consumption matrix
        if SizeIngredientOld_P <> '' then begin
            ProdBOMConsumption_LT.Reset();
            ProdBOMConsumption_LT.SetCurrentKey("Production BOM No.", "Prod. BOM Line No. Base");
            ProdBOMConsumption_LT.SetRange("Production BOM No.", CurrentProdBOMMatrixBuffer_PT."Prod. BOM No.");
            ProdBOMConsumption_LT.SetRange("Prod. BOM Line No. Base", CurrentProdBOMMatrixBuffer_PT."Prod. BOM Line No.");
            ProdBOMConsumption_LT.SetRange("Ingredient Size Run", CurrentProdBOMMatrixBuffer_PT."Ingredient Size Run");
            ProdBOMConsumption_LT.SetRange("Ingredient Size", SizeIngredientOld_P);
            ProdBOMConsumption_LT.SetRange("Model No.", CurrentProdBOMMatrixBuffer_PT."Model No.");
            ProdBOMConsumption_LT.SetRange("Model Size Run", CurrentProdBOMMatrixBuffer_PT."Model Size Run");
            ProdBOMConsumption_LT.SetRange("Model Size", SizeModel_L);
            if not ProdBOMConsumption_LT.IsEmpty() then
                ProdBOMConsumption_LT.DeleteAll(true);
        end;

        if SizeIngredient_P <> '' then begin
            if not SizesAssigned_LT.Get(CurrentProdBOMMatrixBuffer_PT."Ingredient Size Run", SizeIngredient_P) then
                Error(NoSizeFoundToSizeRunErr, SizeIngredient_P, CurrentProdBOMMatrixBuffer_PT."Ingredient Size Run");

            ProdBOMSize_LT.Reset();
            ProdBOMSize_LT.SetCurrentKey("Production BOM No.", "Prod. BOM Line No. Base");
            ProdBOMSize_LT.SetRange("Production BOM No.", CurrentProdBOMMatrixBuffer_PT."Prod. BOM No.");
            ProdBOMSize_LT.SetRange("Prod. BOM Line No. Base", CurrentProdBOMMatrixBuffer_PT."Prod. BOM Line No.");
            ProdBOMSize_LT.SetRange("Model No.", CurrentProdBOMMatrixBuffer_PT."Model No.");
            ProdBOMSize_LT.SetRange("Model Size Run", CurrentProdBOMMatrixBuffer_PT."Model Size Run");
            ProdBOMSize_LT.SetRange("Model Size", SizeModel_L);
            ProdBOMSize_LT.SetRange("Ingredient No.", CurrentProdBOMMatrixBuffer_PT."Ingredient No.");
            ProdBOMSize_LT.SetRange("Ingredient Size Run", CurrentProdBOMMatrixBuffer_PT."Ingredient Size Run");
            ProdBOMSize_LT.ReadIsolation(IsolationLevel::UpdLock);
            if ProdBOMSize_LT.FindFirst() then begin
                ProdBOMSize_LT."Ingredient Size" := SizeIngredient_P;
                ProdBOMSize_LT.Modify();
            end else begin
                ProdBOMSize_LT.Reset();
                ProdBOMSize_LT.SetRange("Production BOM No.", CurrentProdBOMMatrixBuffer_PT."Prod. BOM No.");
                ProdBOMSize_LT.ReadIsolation(IsolationLevel::UpdLock);
                if ProdBOMSize_LT.FindLast() then
                    LineNo_L := ProdBOMSize_LT."Line No." + 1
                else
                    LineNo_L := 1;

                ProdBOMSize_LT.Init();
                ProdBOMSize_LT."Production BOM No." := CurrentProdBOMMatrixBuffer_PT."Prod. BOM No.";
                ProdBOMSize_LT."Line No." := LineNo_L;
                ProdBOMSize_LT.Insert(true);
                ProdBOMSize_LT."Model No." := CurrentProdBOMMatrixBuffer_PT."Model No.";
                ProdBOMSize_LT."Model Size Run" := CurrentProdBOMMatrixBuffer_PT."Model Size Run";
                ProdBOMSize_LT."Model Size" := SizeModel_L;
                ProdBOMSize_LT."Ingredient No." := CurrentProdBOMMatrixBuffer_PT."Ingredient No.";
                ProdBOMSize_LT."Ingredient Size Run" := CurrentProdBOMMatrixBuffer_PT."Ingredient Size Run";
                ProdBOMSize_LT."Ingredient Size" := SizeIngredient_P;
                ProdBOMSize_LT."Prod. BOM Line No. Base" := CurrentProdBOMMatrixBuffer_PT."Prod. BOM Line No.";
                ProdBOMSize_LT.Modify();
            end;
        end else begin
            ProdBOMSize_LT.Reset();
            ProdBOMSize_LT.SetCurrentKey("Production BOM No.", "Prod. BOM Line No. Base");
            ProdBOMSize_LT.SetRange("Production BOM No.", CurrentProdBOMMatrixBuffer_PT."Prod. BOM No.");
            ProdBOMSize_LT.SetRange("Prod. BOM Line No. Base", CurrentProdBOMMatrixBuffer_PT."Prod. BOM Line No.");
            ProdBOMSize_LT.SetRange("Model No.", CurrentProdBOMMatrixBuffer_PT."Model No.");
            ProdBOMSize_LT.SetRange("Model Size Run", CurrentProdBOMMatrixBuffer_PT."Model Size Run");
            ProdBOMSize_LT.SetRange("Model Size", SizeModel_L);
            ProdBOMSize_LT.SetRange("Ingredient No.", CurrentProdBOMMatrixBuffer_PT."Ingredient No.");
            ProdBOMSize_LT.SetRange("Ingredient Size Run", CurrentProdBOMMatrixBuffer_PT."Ingredient Size Run");
            if not ProdBOMSize_LT.IsEmpty() then
                ProdBOMSize_LT.DeleteAll();
        end;
    end;

    procedure CreateMatrixColour()
    begin
        // is done via standard matrix colour as the number of model colours is not defined (in contrast to max. 20 sizes per size range)
    end;

    procedure MatrixColourInsertColour(var ProdBOMLine_PT: Record "Production BOM Line"; IngredientColour_P: Code[35]; ModelNo_P: Code[20]; ModelColour_P: Code[35]; IngredientColourOld_P: Code[35])
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        ProdBOMCol_LT: Record "BET FN Prod BOM Colour Mtx";
        ProdBOMConsumption_LT: Record "BET FN Prod BOM Consump";
        LineNo_L: Integer;
        ElementDoesNotExistInColourErr: Label 'Element does not exist in Colour %1.', Comment = '%1';
        IsHandled_L: Boolean;
    begin
        OnBeforeMatrixColourInsertColour(ProdBOMLine_PT, IngredientColour_P, ModelNo_P, ModelColour_P, IngredientColourOld_P, IsHandled_L);
        if IsHandled_L then
            exit;

        // delete old value from size consumption matrix
        if IngredientColourOld_P <> '' then begin
            ProdBOMConsumption_LT.Reset();
            ProdBOMConsumption_LT.SetCurrentKey("Production BOM No.", "Prod. BOM Line No. Base");
            ProdBOMConsumption_LT.SetRange("Production BOM No.", ProdBOMLine_PT."Production BOM No.");
            ProdBOMConsumption_LT.SetRange("Prod. BOM Line No. Base", ProdBOMLine_PT."Line No.");
            ProdBOMConsumption_LT.SetRange("Model No.", ModelNo_P);
            ProdBOMConsumption_LT.SetRange("Model Colour", ModelColour_P);
            ProdBOMConsumption_LT.SetRange("Ingredient Colour", IngredientColourOld_P);
            if not ProdBOMConsumption_LT.IsEmpty() then
                ProdBOMConsumption_LT.DeleteAll(true);
        end;

        if IngredientColour_P <> '' then begin
            if not ColoursAssigned_LT.Get(ProdBOMLine_PT."No.", IngredientColour_P) then
                Error(ElementDoesNotExistInColourErr, IngredientColour_P);

            ProdBOMCol_LT.Reset();
            ProdBOMCol_LT.SetCurrentKey("Production BOM No.", "Prod. BOM Line No. Base");
            ProdBOMCol_LT.SetRange("Production BOM No.", ProdBOMLine_PT."Production BOM No.");
            ProdBOMCol_LT.SetRange("Prod. BOM Line No. Base", ProdBOMLine_PT."Line No.");
            ProdBOMCol_LT.SetRange("Model No.", ModelNo_P);
            ProdBOMCol_LT.SetRange("Model Colour", ModelColour_P);
            ProdBOMCol_LT.SetRange("Ingredient No.", ProdBOMLine_PT."No.");
            ProdBOMCol_LT.ReadIsolation(IsolationLevel::UpdLock);
            if ProdBOMCol_LT.FindFirst() then begin
                ProdBOMCol_LT."Ingredient Colour" := IngredientColour_P;
                ProdBOMCol_LT.Modify();
            end else begin
                ProdBOMCol_LT.Reset();
                ProdBOMCol_LT.SetRange("Production BOM No.", ProdBOMLine_PT."Production BOM No.");
                ProdBOMCol_LT.ReadIsolation(IsolationLevel::UpdLock);
                if ProdBOMCol_LT.FindLast() then
                    LineNo_L := ProdBOMCol_LT."Line No." + 1
                else
                    LineNo_L := 1;

                ProdBOMCol_LT.Init();
                ProdBOMCol_LT."Production BOM No." := ProdBOMLine_PT."Production BOM No.";
                ProdBOMCol_LT."Line No." := LineNo_L;
                ProdBOMCol_LT.Insert(true);

                ProdBOMCol_LT."Model No." := ModelNo_P;
                ProdBOMCol_LT."Model Colour" := ModelColour_P;
                ProdBOMCol_LT."Ingredient No." := ProdBOMLine_PT."No.";
                ProdBOMCol_LT."Ingredient Colour" := IngredientColour_P;
                ProdBOMCol_LT."Prod. BOM Line No. Base" := ProdBOMLine_PT."Line No.";
                ProdBOMCol_LT.Modify();

            end;
        end else begin
            ProdBOMCol_LT.Reset();
            ProdBOMCol_LT.SetCurrentKey("Production BOM No.", "Prod. BOM Line No. Base");
            ProdBOMCol_LT.SetRange("Production BOM No.", ProdBOMLine_PT."Production BOM No.");
            ProdBOMCol_LT.SetRange("Prod. BOM Line No. Base", ProdBOMLine_PT."Line No.");
            ProdBOMCol_LT.SetRange("Model No.", ModelNo_P);
            ProdBOMCol_LT.SetRange("Model Colour", ModelColour_P);
            ProdBOMCol_LT.SetRange("Ingredient No.", ProdBOMLine_PT."No.");
            if not ProdBOMCol_LT.IsEmpty() then
                ProdBOMCol_LT.DeleteAll(true);
        end;
    end;

    procedure CreateMatrixConsumption(ProdBomNo_P: Code[20]; Item_PT: Record Item; Colour_P: Code[35]; var ProdBOMMatrix_PT: Record "BET FN Prod BOM Mtx Buf")
    var
        ProdBOMCol_LT: Record "BET FN Prod BOM Colour Mtx";
        ProdBOMConsumption_LT: Record "BET FN Prod BOM Consump";
        ProdBOMSize_LT: Record "BET FN Prod BOM Size Mtx";
        SizeRunsAss_LT: Record "BET FN Size Runs Assigned";
        TempSizeAssigned_LTT: Record "BET FN Sizes Assigned" temporary;
        Item_LT: Record Item;
        ProdBOMBase_LT: Record "Production BOM Line";
        RecRef_L: RecordRef;
        RecRefSizes_L: RecordRef;
        FieldRef_L: FieldRef;
        TmpQty_L: Decimal;
        EntrySize_L: Integer;
        i_L: Integer;
        LineNo_L: Integer;
        IsHandled_L: Boolean;
    begin
        OnBeforeCreateMatrixConsumption(ProdBomNo_P, Item_PT, Colour_P, ProdBOMMatrix_PT, IsHandled_L);
        if IsHandled_L then
            exit;

        SizeRunsAss_LT.Reset();
        SizeRunsAss_LT.SetCurrentKey("Item No.");
        SizeRunsAss_LT.SetRange("Item No.", Item_PT."No.");
        if SizeRunsAss_LT.FindSet(false) then begin
            LineNo_L := 0;
            repeat
                LineNo_L += 1;
                ProdBOMMatrix_PT.Init();

                // check if the size run has components
                ProdBOMSize_LT.Reset();
                ProdBOMSize_LT.SetCurrentKey("Production BOM No.", "Prod. BOM Line No. Base");
                ProdBOMSize_LT.SetRange("Production BOM No.", ProdBomNo_P);
                ProdBOMSize_LT.SetRange("Model No.", Item_PT."No.");
                ProdBOMSize_LT.SetRange("Model Size Run", SizeRunsAss_LT."Size Run");
                if not ProdBOMSize_LT.IsEmpty() then
                    CreateSizeLine(Item_PT."No.", Colour_P, SizeRunsAss_LT."Size Run", ProdBOMMatrix_PT, LineNo_L, RecRefSizes_L);

                EntrySize_L := LineNo_L;

                // get base BOM
                ProdBOMBase_LT.Reset();
                ProdBOMBase_LT.SetCurrentKey("Production BOM No.", "BET FN Base BOM");
                ProdBOMBase_LT.SetRange("Production BOM No.", ProdBomNo_P);
                ProdBOMBase_LT.SetRange("BET FN Base BOM", true);
                if ProdBOMBase_LT.FindSet(false) then
                    repeat
                        // find component colour for model
                        ProdBOMCol_LT.Reset();
                        ProdBOMCol_LT.SetCurrentKey("Production BOM No.", "Prod. BOM Line No. Base");
                        ProdBOMCol_LT.SetRange("Production BOM No.", ProdBomNo_P);
                        ProdBOMCol_LT.SetRange("Prod. BOM Line No. Base", ProdBOMBase_LT."Line No.");
                        ProdBOMCol_LT.SetRange("Model No.", Item_PT."No.");
                        ProdBOMCol_LT.SetRange("Model Colour", Colour_P);
                        ProdBOMCol_LT.SetRange("Ingredient No.", ProdBOMBase_LT."No.");
                        if ProdBOMCol_LT.FindSet(false) then
                            repeat
                                // find component sizes
                                ProdBOMSize_LT.Reset();
                                ProdBOMSize_LT.SetCurrentKey("Production BOM No.", "Prod. BOM Line No. Base");
                                ProdBOMSize_LT.SetRange("Production BOM No.", ProdBomNo_P);
                                ProdBOMSize_LT.SetRange("Prod. BOM Line No. Base", ProdBOMBase_LT."Line No.");
                                ProdBOMSize_LT.SetRange("Model No.", Item_PT."No.");
                                ProdBOMSize_LT.SetRange("Model Size Run", SizeRunsAss_LT."Size Run");
                                ProdBOMSize_LT.SetRange("Ingredient No.", ProdBOMCol_LT."Ingredient No.");
                                if ProdBOMSize_LT.FindSet(false) then begin
                                    TempSizeAssigned_LTT.DeleteAll();
                                    repeat
                                        if not TempSizeAssigned_LTT.Get(ProdBOMSize_LT."Ingredient Size Run", ProdBOMSize_LT."Ingredient Size") then begin
                                            TempSizeAssigned_LTT.Init();
                                            TempSizeAssigned_LTT."Size Run" := ProdBOMSize_LT."Ingredient Size Run";
                                            TempSizeAssigned_LTT.Size := ProdBOMSize_LT."Ingredient Size";
                                            TempSizeAssigned_LTT.Insert();

                                            LineNo_L += 1;
                                            ProdBOMMatrix_PT.Init();
                                            ProdBOMMatrix_PT."Entry No." := LineNo_L;
                                            ProdBOMMatrix_PT.Insert();

                                            ProdBOMMatrix_PT."Model No." := ProdBOMCol_LT."Model No.";
                                            ProdBOMMatrix_PT."Model Colour" := ProdBOMCol_LT."Model Colour";
                                            ProdBOMMatrix_PT."Model Size Run" := SizeRunsAss_LT."Size Run";
                                            ProdBOMMatrix_PT."Line Type" := ProdBOMMatrix_PT."Line Type"::Component;
                                            ProdBOMMatrix_PT."Entry No. Size" := EntrySize_L;

                                            ProdBOMMatrix_PT."Ingredient No." := ProdBOMCol_LT."Ingredient No.";
                                            Item_LT.Get(ProdBOMMatrix_PT."Ingredient No.");
                                            ProdBOMMatrix_PT."Ingredient No. 2" := Item_LT."No. 2";

                                            ProdBOMMatrix_PT."Ingredient Size Run" := ProdBOMSize_LT."Ingredient Size Run";
                                            ProdBOMMatrix_PT."Ingredient Size" := ProdBOMSize_LT."Ingredient Size";
                                            ProdBOMMatrix_PT."Ingredient Colour" := ProdBOMCol_LT."Ingredient Colour";

                                            //Check that the variant has been created, otherwise there will be errors in the variant BOM
                                            // mark with boolean flag that variants are missing

                                            ProdBOMMatrix_PT."Prod. BOM No." := ProdBOMCol_LT."Production BOM No.";
                                            ProdBOMMatrix_PT."Prod. BOM Line No." := ProdBOMCol_LT."Prod. BOM Line No. Base";
                                            ProdBOMMatrix_PT."Ingredient Unit of Measure" := ProdBOMBase_LT."Unit of Measure Code";
                                            OnBeforeProdBOMMatrixModify(ProdBOMMatrix_PT, ProdBOMBase_LT, ProdBOMCol_LT, ProdBOMSize_LT, Item_LT);
                                            ProdBOMMatrix_PT.Modify();

                                            // calculate component consumption
                                            ProdBOMConsumption_LT.Reset();
                                            ProdBOMConsumption_LT.SetCurrentKey("Production BOM No.", "Prod. BOM Line No. Base");
                                            ProdBOMConsumption_LT.SetRange("Production BOM No.", ProdBOMBase_LT."Production BOM No.");
                                            ProdBOMConsumption_LT.SetRange("Prod. BOM Line No. Base", ProdBOMBase_LT."Line No.");
                                            ProdBOMConsumption_LT.SetRange("Model No.", ProdBOMCol_LT."Model No.");
                                            ProdBOMConsumption_LT.SetRange("Model Size Run", SizeRunsAss_LT."Size Run");
                                            ProdBOMConsumption_LT.SetRange("Model Colour", ProdBOMCol_LT."Model Colour");
                                            ProdBOMConsumption_LT.SetRange("Ingredient No.", ProdBOMCol_LT."Ingredient No.");
                                            ProdBOMConsumption_LT.SetRange("Ingredient Size Run", ProdBOMSize_LT."Ingredient Size Run");
                                            ProdBOMConsumption_LT.SetRange("Ingredient Size", ProdBOMSize_LT."Ingredient Size");
                                            ProdBOMConsumption_LT.SetRange("Ingredient Colour", ProdBOMCol_LT."Ingredient Colour");

                                            RecRef_L.GetTable(ProdBOMMatrix_PT);
                                            for i_L := ProdBOMMatrix_PT.FieldNo("Field 1") to ProdBOMMatrix_PT.FieldNo("Field 20") do begin
                                                ProdBOMConsumption_LT.SetRange("Model Size", Format(RecRefSizes_L.Field(i_L)));
                                                ProdBOMConsumption_LT.CalcSums(Consumption);
                                                TmpQty_L := ProdBOMConsumption_LT.Consumption;
                                                FieldRef_L := RecRef_L.Field(i_L);
                                                FieldRef_L.Value(Format(TmpQty_L));
                                                RecRef_L.Modify();
                                            end;
                                        end;
                                    until ProdBOMSize_LT.Next() = 0;
                                end;
                            until ProdBOMCol_LT.Next() = 0;
                    until ProdBOMBase_LT.Next() = 0;
            until SizeRunsAss_LT.Next() = 0;
        end;
    end;

    procedure MarixConsumptionInsertConsumpt(var CurrentProdBOMMatrixBuffer_PT: Record "BET FN Prod BOM Mtx Buf"; var ProdBOMMatrixBuffer_PT: Record "BET FN Prod BOM Mtx Buf"; FildNoSize_P: Integer; Consumption_P: Text[30])
    var
        ProdBOMConsumption_LT: Record "BET FN Prod BOM Consump";
        SizesAssigned_LT: Record "BET FN Sizes Assigned";
        RecRef_L: RecordRef;
        SizeModel_L: Code[10];
        DecConsumption_L: Decimal;
        LineNo_L: Integer;
        IsHandled_L: Boolean;
        InvalidValueInsertedErr: Label 'Invalid value inserted.';
    begin
        OnBeforeMarixConsumptionInsertConsumpt(CurrentProdBOMMatrixBuffer_PT, ProdBOMMatrixBuffer_PT, FildNoSize_P, Consumption_P, IsHandled_L);
        if IsHandled_L then
            exit;

        Clear(SizeModel_L);
        ProdBOMMatrixBuffer_PT.Get(CurrentProdBOMMatrixBuffer_PT."Entry No. Size");
        RecRef_L.GetTable(ProdBOMMatrixBuffer_PT);
        Evaluate(SizeModel_L, Format(RecRef_L.Field(FildNoSize_P)));

        if Consumption_P <> '' then begin
            Clear(DecConsumption_L);
            if not Evaluate(DecConsumption_L, Consumption_P) then
                Error(InvalidValueInsertedErr);

            if not SizesAssigned_LT.Get(CurrentProdBOMMatrixBuffer_PT."Model Size Run", SizeModel_L) then
                Error(NoSizeFoundToSizeRunErr, SizeModel_L, CurrentProdBOMMatrixBuffer_PT."Model Size Run");

            ProdBOMConsumption_LT.Reset();
            ProdBOMConsumption_LT.SetCurrentKey("Production BOM No.", "Prod. BOM Line No. Base");
            ProdBOMConsumption_LT.SetRange("Production BOM No.", CurrentProdBOMMatrixBuffer_PT."Prod. BOM No.");
            ProdBOMConsumption_LT.SetRange("Prod. BOM Line No. Base", CurrentProdBOMMatrixBuffer_PT."Prod. BOM Line No.");
            ProdBOMConsumption_LT.SetRange("Model No.", CurrentProdBOMMatrixBuffer_PT."Model No.");
            ProdBOMConsumption_LT.SetRange("Model Size Run", CurrentProdBOMMatrixBuffer_PT."Model Size Run");
            ProdBOMConsumption_LT.SetRange("Model Size", SizeModel_L);
            ProdBOMConsumption_LT.SetRange("Model Colour", CurrentProdBOMMatrixBuffer_PT."Model Colour");
            ProdBOMConsumption_LT.SetRange("Ingredient No.", CurrentProdBOMMatrixBuffer_PT."Ingredient No.");
            ProdBOMConsumption_LT.SetRange("Ingredient Size Run", CurrentProdBOMMatrixBuffer_PT."Ingredient Size Run");
            ProdBOMConsumption_LT.SetRange("Ingredient Size", CurrentProdBOMMatrixBuffer_PT."Ingredient Size");
            ProdBOMConsumption_LT.SetRange("Ingredient Colour", CurrentProdBOMMatrixBuffer_PT."Ingredient Colour");
            ProdBOMConsumption_LT.ReadIsolation(IsolationLevel::UpdLock);
            if ProdBOMConsumption_LT.FindFirst() then begin
                ProdBOMConsumption_LT.Consumption := DecConsumption_L;
                ProdBOMConsumption_LT.Modify();
            end else begin
                ProdBOMConsumption_LT.Reset();
                ProdBOMConsumption_LT.SetRange("Production BOM No.", CurrentProdBOMMatrixBuffer_PT."Prod. BOM No.");
                ProdBOMConsumption_LT.ReadIsolation(IsolationLevel::UpdLock);
                if ProdBOMConsumption_LT.FindLast() then
                    LineNo_L := ProdBOMConsumption_LT."Line No." + 1
                else
                    LineNo_L := 1;

                ProdBOMConsumption_LT.Init();
                ProdBOMConsumption_LT."Production BOM No." := CurrentProdBOMMatrixBuffer_PT."Prod. BOM No.";
                ProdBOMConsumption_LT."Line No." := LineNo_L;
                ProdBOMConsumption_LT.Insert(true);

                ProdBOMConsumption_LT."Model No." := CurrentProdBOMMatrixBuffer_PT."Model No.";
                ProdBOMConsumption_LT."Model Size Run" := CurrentProdBOMMatrixBuffer_PT."Model Size Run";
                ProdBOMConsumption_LT."Model Size" := SizeModel_L;
                ProdBOMConsumption_LT."Model Colour" := CurrentProdBOMMatrixBuffer_PT."Model Colour";
                ProdBOMConsumption_LT."Ingredient No." := CurrentProdBOMMatrixBuffer_PT."Ingredient No.";
                ProdBOMConsumption_LT."Ingredient Size Run" := CurrentProdBOMMatrixBuffer_PT."Ingredient Size Run";
                ProdBOMConsumption_LT."Ingredient Size" := CurrentProdBOMMatrixBuffer_PT."Ingredient Size";
                ProdBOMConsumption_LT."Ingredient Colour" := CurrentProdBOMMatrixBuffer_PT."Ingredient Colour";
                ProdBOMConsumption_LT."Prod. BOM Line No. Base" := CurrentProdBOMMatrixBuffer_PT."Prod. BOM Line No.";
                ProdBOMConsumption_LT.Consumption := DecConsumption_L;
                ProdBOMConsumption_LT.Modify();
            end;
        end else begin
            ProdBOMConsumption_LT.Reset();
            ProdBOMConsumption_LT.SetCurrentKey("Production BOM No.", "Prod. BOM Line No. Base");
            ProdBOMConsumption_LT.SetRange("Production BOM No.", CurrentProdBOMMatrixBuffer_PT."Prod. BOM No.");
            ProdBOMConsumption_LT.SetRange("Prod. BOM Line No. Base", CurrentProdBOMMatrixBuffer_PT."Prod. BOM Line No.");
            ProdBOMConsumption_LT.SetRange("Model No.", CurrentProdBOMMatrixBuffer_PT."Model No.");
            ProdBOMConsumption_LT.SetRange("Model Size Run", CurrentProdBOMMatrixBuffer_PT."Model Size Run");
            ProdBOMConsumption_LT.SetRange("Model Size", SizeModel_L);
            ProdBOMConsumption_LT.SetRange("Model Colour", CurrentProdBOMMatrixBuffer_PT."Model Colour");
            ProdBOMConsumption_LT.SetRange("Ingredient No.", CurrentProdBOMMatrixBuffer_PT."Ingredient No.");
            ProdBOMConsumption_LT.SetRange("Ingredient Size Run", CurrentProdBOMMatrixBuffer_PT."Ingredient Size Run");
            ProdBOMConsumption_LT.SetRange("Ingredient Size", CurrentProdBOMMatrixBuffer_PT."Ingredient Size");
            ProdBOMConsumption_LT.SetRange("Ingredient Colour", CurrentProdBOMMatrixBuffer_PT."Ingredient Colour");
            if not ProdBOMConsumption_LT.IsEmpty() then
                ProdBOMConsumption_LT.DeleteAll();
        end;
    end;

    procedure CreateSizeLine(ItemNo_P: Code[20]; Colour_P: Code[35]; SizeRun_P: Code[10]; var ProdBOMMatrixBuffer_PT: Record "BET FN Prod BOM Mtx Buf"; LineNo_P: Integer; var RecRefSizes_P: RecordRef)
    var
        SizesAss_LT: Record "BET FN Sizes Assigned";
        ItemVariant_LT: Record "Item Variant";
        RecRef_L: RecordRef;
        FieldRef_L: FieldRef;
        NextFieldNo_L: Integer;
        IsHandled_L: Boolean;
    begin
        OnBeforeCreateSizeLine(ItemNo_P, Colour_P, SizeRun_P, ProdBOMMatrixBuffer_PT, LineNo_P, RecRefSizes_P, IsHandled_L);
        if IsHandled_L then
            exit;

        SizesAss_LT.Reset();
        SizesAss_LT.SetCurrentKey("Size Run", Sequence, Size);
        SizesAss_LT.SetRange("Size Run", SizeRun_P);
        if SizesAss_LT.FindSet(false) then begin
            ProdBOMMatrixBuffer_PT."Entry No." := LineNo_P;
            ProdBOMMatrixBuffer_PT."Entry No. Size" := LineNo_P;
            ProdBOMMatrixBuffer_PT."Line Type" := ProdBOMMatrixBuffer_PT."Line Type"::Size;
            ProdBOMMatrixBuffer_PT."Model No." := ItemNo_P;
            ProdBOMMatrixBuffer_PT."Model Colour" := Colour_P;
            ProdBOMMatrixBuffer_PT."Model Size Run" := SizeRun_P;

            RecRef_L.GetTable(ProdBOMMatrixBuffer_PT);
            NextFieldNo_L := ProdBOMMatrixBuffer_PT.FieldNo("Field 1");

            repeat
                ItemVariant_LT.Reset();
                ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Size Run");
                ItemVariant_LT.SetRange("Item No.", ItemNo_P);
                ItemVariant_LT.SetRange("BET FN Size Run", SizeRun_P);
                ItemVariant_LT.SetRange("BET FN Size", SizesAss_LT.Size);
                if not ItemVariant_LT.IsEmpty() then begin
                    if RecRef_L.FieldExist(NextFieldNo_L) then begin
                        FieldRef_L := RecRef_L.Field(NextFieldNo_L);
                        FieldRef_L.Value(SizesAss_LT.Size);
                    end;
                    NextFieldNo_L += 1;
                end;
            until SizesAss_LT.Next() = 0;
            RecRef_L.Insert();
        end;

        RecRefSizes_P := RecRef_L;
    end;

    procedure CheckIfFieldEditable(var CurrentProdBOMMatrixBuffer_PT: Record "BET FN Prod BOM Mtx Buf"; var ProdBOMMatrixBuffer_PT: Record "BET FN Prod BOM Mtx Buf"; FildNoSize_P: Integer): Boolean
    var
        RecRef_L: RecordRef;
        TmpSize_L: Code[10];
    begin
        if CurrentProdBOMMatrixBuffer_PT."Line Type" = CurrentProdBOMMatrixBuffer_PT."Line Type"::Size then
            exit(false);

        if ProdBOMMatrixBuffer_PT.Get(CurrentProdBOMMatrixBuffer_PT."Entry No. Size") then begin
            RecRef_L.GetTable(ProdBOMMatrixBuffer_PT);
            Evaluate(TmpSize_L, Format(RecRef_L.Field(FildNoSize_P)));
            if TmpSize_L <> '' then
                exit(true)
            else
                exit(false);
        end else
            exit(false);
    end;

    procedure CreateProdBOMVariant(ProdBOMHeader_PT: Record "Production BOM Header")
    var
        ProdBOMConsumption_LT: Record "BET FN Prod BOM Consump";
        IngredientVariant_LT: Record "Item Variant";
        ModelVariant_LT: Record "Item Variant";
        ProdBOMLine_LT: Record "Production BOM Line";
        ProdBOMLineVariant_LT: Record "Production BOM Line";
        ProductionBOMColourMatrix_LT: Record "BET FN Prod BOM Colour Mtx";
        ProductionBOMSizeMatrix_LT: Record "BET FN Prod BOM Size Mtx";
        F_L: Dialog;
        Ges_L: Integer;
        I_L: Integer;
        LineNo_L: Integer;
        CreateVariantPieceListLbl: Label 'Create Variant Piece List        \';
        ElementLbl: Label 'Element        #1###################\', Comment = 'Placeholder #1 represents the element number';
        IsHandled_L: Boolean;
    begin
        OnBeforeCreateProdBOMVariant(ProdBOMHeader_PT, IsHandled_L);
        if IsHandled_L then
            exit;

        // delete the existing variant BOM
        ProdBOMLine_LT.Reset();
        ProdBOMLine_LT.SetCurrentKey("Production BOM No.", "BET FN Base BOM");
        ProdBOMLine_LT.SetRange("Production BOM No.", ProdBOMHeader_PT."No.");
        ProdBOMLine_LT.SetRange("BET FN Base BOM", false);
        if not ProdBOMLine_LT.IsEmpty() then
            ProdBOMLine_LT.DeleteAll(true);

        ProdBOMLine_LT.Reset();
        ProdBOMLine_LT.SetRange("Production BOM No.", ProdBOMHeader_PT."No.");
        ProdBOMLine_LT.ReadIsolation(IsolationLevel::UpdLock);
        if ProdBOMLine_LT.FindLast() then
            LineNo_L := ProdBOMLine_LT."Line No."
        else
            LineNo_L := 0;

        // write the variant BOM; go over the basic BOM so that only THESE components are entered
        // (inc case the consumption matrix is not up to date)
        ProdBOMLine_LT.Reset();
        ProdBOMLine_LT.SetCurrentKey("Production BOM No.", "BET FN Base BOM");
        ProdBOMLine_LT.SetRange("Production BOM No.", ProdBOMHeader_PT."No.");
        ProdBOMLine_LT.SetRange("BET FN Base BOM", true);
        if ProdBOMLine_LT.FindSet(false) then begin
            F_L.Open(CreateVariantPieceListLbl + ElementLbl + '@2@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@');
            Ges_L := ProdBOMLine_LT.Count();

            repeat
                I_L += 1;
                F_L.Update(1, ProdBOMLine_LT."No.");
                F_L.Update(2, Round(I_L / Ges_L * 10000, 1));

                ProdBOMConsumption_LT.Reset();
                ProdBOMConsumption_LT.SetCurrentKey("Production BOM No.", "Prod. BOM Line No. Base");
                ProdBOMConsumption_LT.SetRange("Production BOM No.", ProdBOMLine_LT."Production BOM No.");
                ProdBOMConsumption_LT.SetRange("Prod. BOM Line No. Base", ProdBOMLine_LT."Line No.");
                if ProdBOMConsumption_LT.FindSet(false) then
                    repeat
                        if ProdBOMConsumption_LT.Consumption > 0 then begin

                            ProductionBOMColourMatrix_LT.Reset();
                            ProductionBOMColourMatrix_LT.SetCurrentKey("Production BOM No.", "Prod. BOM Line No. Base");
                            ProductionBOMColourMatrix_LT.SetRange("Production BOM No.", ProdBOMLine_LT."Production BOM No.");
                            ProductionBOMColourMatrix_LT.SetRange("Prod. BOM Line No. Base", ProdBOMLine_LT."Line No.");
                            ProductionBOMColourMatrix_LT.SetRange("Ingredient Colour", ProdBOMConsumption_LT."Ingredient Colour");
                            ProductionBOMColourMatrix_LT.SetRange("Model Colour", ProdBOMConsumption_LT."Model Colour");

                            ProductionBOMSizeMatrix_LT.Reset();
                            ProductionBOMSizeMatrix_LT.SetCurrentKey("Production BOM No.", "Prod. BOM Line No. Base");
                            ProductionBOMSizeMatrix_LT.SetRange("Production BOM No.", ProdBOMLine_LT."Production BOM No.");
                            ProductionBOMSizeMatrix_LT.SetRange("Prod. BOM Line No. Base", ProdBOMLine_LT."Line No.");
                            ProductionBOMSizeMatrix_LT.SetRange("Ingredient Size Run", ProdBOMConsumption_LT."Ingredient Size Run");
                            ProductionBOMSizeMatrix_LT.SetRange("Ingredient Size", ProdBOMConsumption_LT."Ingredient Size");
                            ProductionBOMSizeMatrix_LT.SetRange("Model Size Run", ProdBOMConsumption_LT."Model Size Run");
                            ProductionBOMSizeMatrix_LT.SetRange("Model Size", ProdBOMConsumption_LT."Model Size");

                            // check in case this component-colour and component-size is available for this model colour or size
                            if (not ProductionBOMColourMatrix_LT.IsEmpty()) and (not ProductionBOMSizeMatrix_LT.IsEmpty()) then begin

                                LineNo_L += 1;

                                ProdBOMLineVariant_LT.Init();
                                ProdBOMLineVariant_LT."Production BOM No." := ProdBOMLine_LT."Production BOM No.";
                                ProdBOMLineVariant_LT."Version Code" := '';
                                ProdBOMLineVariant_LT."Line No." := LineNo_L;
                                ProdBOMLineVariant_LT.Insert(true);

                                ProdBOMLineVariant_LT.Validate(Type, ProdBOMLine_LT.Type);
                                ProdBOMLineVariant_LT."BET FN Prod BOM Ln No Base" := ProdBOMLine_LT."Line No.";

                                ProdBOMLineVariant_LT.Validate("No.", ProdBOMConsumption_LT."Ingredient No.");
                                ProdBOMLineVariant_LT."BET FN Ingredient Colour" := ProdBOMConsumption_LT."Ingredient Colour";
                                ProdBOMLineVariant_LT."BET FN Ingredient Size Run" := ProdBOMConsumption_LT."Ingredient Size Run";
                                ProdBOMLineVariant_LT."BET FN Ingredient Size" := ProdBOMConsumption_LT."Ingredient Size";

                                IngredientVariant_LT.Reset();
                                IngredientVariant_LT.SetCurrentKey("Item No.");
                                IngredientVariant_LT.SetRange("Item No.", ProdBOMConsumption_LT."Ingredient No.");
                                IngredientVariant_LT.SetRange("BET FN Size Run", ProdBOMConsumption_LT."Ingredient Size Run");
                                IngredientVariant_LT.SetRange("BET FN Size", ProdBOMConsumption_LT."Ingredient Size");
                                IngredientVariant_LT.SetRange("BET FN Colour", ProdBOMConsumption_LT."Ingredient Colour");
                                IngredientVariant_LT.FindFirst();
                                ProdBOMLineVariant_LT."Variant Code" := IngredientVariant_LT.Code;

                                ProdBOMLineVariant_LT.Validate("Unit of Measure Code", ProdBOMLine_LT."Unit of Measure Code");
                                ProdBOMLineVariant_LT.Validate(Quantity, ProdBOMConsumption_LT.Consumption);
                                ProdBOMLineVariant_LT.Validate("Quantity per", ProdBOMConsumption_LT.Consumption);

                                ProdBOMLineVariant_LT.Validate("BET FN Model No", ProdBOMConsumption_LT."Model No.");
                                ProdBOMLineVariant_LT."BET FN Model Colour" := ProdBOMConsumption_LT."Model Colour";
                                ProdBOMLineVariant_LT."BET FN Model Size Run" := ProdBOMConsumption_LT."Model Size Run";
                                ProdBOMLineVariant_LT."BET FN Model Size" := ProdBOMConsumption_LT."Model Size";

                                ModelVariant_LT.Reset();
                                ModelVariant_LT.SetCurrentKey("Item No.");
                                ModelVariant_LT.SetRange("Item No.", ProdBOMConsumption_LT."Model No.");
                                ModelVariant_LT.SetRange("BET FN Size Run", ProdBOMConsumption_LT."Model Size Run");
                                ModelVariant_LT.SetRange("BET FN Size", ProdBOMConsumption_LT."Model Size");
                                ModelVariant_LT.SetRange("BET FN Colour", ProdBOMConsumption_LT."Model Colour");
                                ModelVariant_LT.FindFirst();
                                ProdBOMLineVariant_LT."BET FN Model Variant" := ModelVariant_LT.Code;
                                ProdBOMLineVariant_LT."BET FN Model No 2" := ProdBOMHeader_PT."BET FN Model No 2";
                                ProdBOMLineVariant_LT.Comment := ProdBOMLine_LT.Comment;
                                ProdBOMLineVariant_LT."BET FN Will Be Provided" := ProdBOMLine_LT."BET FN Will Be Provided";
                                ProdBOMLineVariant_LT.Modify();
                                OnAfterInsertProdBomVariantLine(ProdBOMHeader_PT, ProdBOMLineVariant_LT, IngredientVariant_LT, ModelVariant_LT);
                            end;
                        end;
                    until ProdBOMConsumption_LT.Next() = 0;
            until ProdBOMLine_LT.Next() = 0;
            F_L.Close();
            OnAfterCreateProdBOMVariant(ProdBOMHeader_PT);
        end;
    end;

    procedure CheckIfFieldConsumptEditable(var CurrentProdBOMMatrixBuffer_PT: Record "BET FN Prod BOM Mtx Buf"; var ProdBOMMatrixBuffer_PT: Record "BET FN Prod BOM Mtx Buf"; FildNoSize_P: Integer) ReturnValue: Boolean
    var
        ProdBOMSize_LT: Record "BET FN Prod BOM Size Mtx";
        ModelVariant_LT: Record "Item Variant";
        RecRef_L: RecordRef;
        TmpSize_L: Code[10];
        IsHandled_L: Boolean;
    begin
        OnBeforeCheckIfFieldConsumptEditable(CurrentProdBOMMatrixBuffer_PT, ProdBOMMatrixBuffer_PT, FildNoSize_P, IsHandled_L, ReturnValue);
        if IsHandled_L then
            exit(ReturnValue);

        if CurrentProdBOMMatrixBuffer_PT."Line Type" = CurrentProdBOMMatrixBuffer_PT."Line Type"::Size then
            exit(false);

        if ProdBOMMatrixBuffer_PT.Get(CurrentProdBOMMatrixBuffer_PT."Entry No. Size") then begin
            ;
            RecRef_L.GetTable(ProdBOMMatrixBuffer_PT);
            Evaluate(TmpSize_L, Format(RecRef_L.Field(FildNoSize_P)));
            if TmpSize_L = '' then
                exit(false);

            // exists model variant?
            ModelVariant_LT.Reset();
            ModelVariant_LT.SetCurrentKey("Item No.");
            ModelVariant_LT.SetRange("Item No.", CurrentProdBOMMatrixBuffer_PT."Model No.");
            ModelVariant_LT.SetRange("BET FN Size Run", CurrentProdBOMMatrixBuffer_PT."Model Size Run");
            ModelVariant_LT.SetRange("BET FN Size", TmpSize_L);
            ModelVariant_LT.SetRange("BET FN Colour", CurrentProdBOMMatrixBuffer_PT."Model Colour");
            if ModelVariant_LT.IsEmpty() then
                exit(false);

            // is the component size assigned to the model size?
            ProdBOMSize_LT.Reset();
            ProdBOMSize_LT.SetCurrentKey("Production BOM No.", "Model No.");
            ProdBOMSize_LT.SetRange("Production BOM No.", CurrentProdBOMMatrixBuffer_PT."Prod. BOM No.");
            ProdBOMSize_LT.SetRange("Model No.", CurrentProdBOMMatrixBuffer_PT."Model No.");
            ProdBOMSize_LT.SetRange("Model Size Run", CurrentProdBOMMatrixBuffer_PT."Model Size Run");
            ProdBOMSize_LT.SetRange("Model Size", TmpSize_L);
            ProdBOMSize_LT.SetRange("Ingredient No.", CurrentProdBOMMatrixBuffer_PT."Ingredient No.");
            ProdBOMSize_LT.SetRange("Ingredient Size Run", CurrentProdBOMMatrixBuffer_PT."Ingredient Size Run");
            ProdBOMSize_LT.SetRange("Ingredient Size", CurrentProdBOMMatrixBuffer_PT."Ingredient Size");
            if ProdBOMSize_LT.IsEmpty() then
                exit(false)
            else
                exit(true);

        end else
            exit(false);
    end;

    procedure InitConsumptionFromBaseBOM(ProdBomNo_P: Code[20]; ModelNo_P: Code[20]; ModelColour_P: Code[35])
    var
        ProdBOMCol_LT: Record "BET FN Prod BOM Colour Mtx";
        ProdBOMConsumption_LT: Record "BET FN Prod BOM Consump";
        ProdBOMConsumptionExists_LT: Record "BET FN Prod BOM Consump";
        ProdBOMSize_LT: Record "BET FN Prod BOM Size Mtx";
        ModelVariant_LT: Record "Item Variant";
        ProdBomLine_LT: Record "Production BOM Line";
        LineNo_L: Integer;
    begin
        // transfer component quantities from base BOM as suggestion

        // delete existing consumption
        ProdBOMConsumption_LT.Reset();
        ProdBOMConsumption_LT.SetCurrentKey("Production BOM No.", "Model No.", "Model Colour");
        ProdBOMConsumption_LT.SetRange("Production BOM No.", ProdBomNo_P);
        ProdBOMConsumption_LT.SetRange("Model No.", ModelNo_P);
        ProdBOMConsumption_LT.SetRange("Model Colour", ModelColour_P);
        if not ProdBOMConsumption_LT.IsEmpty() then
            ProdBOMConsumption_LT.DeleteAll();

        ModelVariant_LT.Reset();
        ModelVariant_LT.SetCurrentKey("Item No.", "BET FN Colour");
        ModelVariant_LT.SetRange("Item No.", ModelNo_P);
        ModelVariant_LT.SetRange("BET FN Colour", ModelColour_P);
        if ModelVariant_LT.FindSet(false) then begin
            ProdBOMConsumption_LT.Reset();
            ProdBOMConsumption_LT.SetRange("Production BOM No.", ProdBomNo_P);
            ProdBOMConsumption_LT.ReadIsolation(IsolationLevel::UpdLock);
            if ProdBOMConsumption_LT.FindLast() then
                LineNo_L := ProdBOMConsumption_LT."Line No." + 1
            else
                LineNo_L := 1;

            repeat
                ProdBOMSize_LT.Reset();
                ProdBOMSize_LT.SetCurrentKey("Production BOM No.", "Model No.", "Model Size Run", "Model Size");
                ProdBOMSize_LT.SetRange("Production BOM No.", ProdBomNo_P);
                ProdBOMSize_LT.SetRange("Model No.", ModelVariant_LT."Item No.");
                ProdBOMSize_LT.SetRange("Model Size Run", ModelVariant_LT."BET FN Size Run");
                ProdBOMSize_LT.SetRange("Model Size", ModelVariant_LT."BET FN Size");
                if ProdBOMSize_LT.FindSet(false) then
                    repeat
                        ProdBOMCol_LT.Reset();
                        ProdBOMCol_LT.SetRange("Production BOM No.", ProdBOMSize_LT."Production BOM No.");
                        ProdBOMCol_LT.SetRange("Model No.", ProdBOMSize_LT."Model No.");
                        ProdBOMCol_LT.SetRange("Model Colour", ModelColour_P);
                        ProdBOMCol_LT.SetRange("Ingredient No.", ProdBOMSize_LT."Ingredient No.");
                        ProdBOMCol_LT.SetRange("Prod. BOM Line No. Base", ProdBOMSize_LT."Prod. BOM Line No. Base");
                        if ProdBOMCol_LT.FindSet(false) then
                            repeat
                                ProdBomLine_LT.Reset();
                                ProdBomLine_LT.SetRange("Production BOM No.", ProdBOMSize_LT."Production BOM No.");

                                ProdBomLine_LT.SetRange("Line No.", ProdBOMSize_LT."Prod. BOM Line No. Base");
                                if ProdBomLine_LT.FindFirst() then begin
                                    // avoid double lines if component occurs twice (in 2 colors)
                                    ProdBOMConsumptionExists_LT.Reset();
                                    ProdBOMConsumptionExists_LT.SetCurrentKey("Production BOM No.", "Model No.", "Model Colour");
                                    ProdBOMConsumptionExists_LT.SetRange("Production BOM No.", ProdBomLine_LT."Production BOM No.");
                                    ProdBOMConsumptionExists_LT.SetRange("Prod. BOM Line No. Base", ProdBomLine_LT."Line No.");
                                    ProdBOMConsumptionExists_LT.SetRange("Model No.", ProdBOMSize_LT."Model No.");
                                    ProdBOMConsumptionExists_LT.SetRange("Model Size Run", ProdBOMSize_LT."Model Size Run");
                                    ProdBOMConsumptionExists_LT.SetRange("Model Size", ProdBOMSize_LT."Model Size");
                                    ProdBOMConsumptionExists_LT.SetRange("Model Colour", ModelColour_P);
                                    ProdBOMConsumptionExists_LT.SetRange("Ingredient No.", ProdBOMSize_LT."Ingredient No.");
                                    ProdBOMConsumptionExists_LT.SetRange("Ingredient Size Run", ProdBOMSize_LT."Ingredient Size Run");
                                    ProdBOMConsumptionExists_LT.SetRange("Ingredient Size", ProdBOMSize_LT."Ingredient Size");
                                    ProdBOMConsumptionExists_LT.SetRange("Ingredient Colour", ProdBOMCol_LT."Ingredient Colour");
                                    if ProdBOMConsumptionExists_LT.IsEmpty() then begin
                                        ProdBOMConsumption_LT.Init();
                                        ProdBOMConsumption_LT."Production BOM No." := ProdBomLine_LT."Production BOM No.";
                                        ProdBOMConsumption_LT."Line No." := LineNo_L;
                                        ProdBOMConsumption_LT.Insert(true);

                                        ProdBOMConsumption_LT."Model No." := ProdBOMSize_LT."Model No.";
                                        ProdBOMConsumption_LT."Model Size Run" := ProdBOMSize_LT."Model Size Run";
                                        ProdBOMConsumption_LT."Model Size" := ProdBOMSize_LT."Model Size";
                                        ProdBOMConsumption_LT."Model Colour" := ModelColour_P;
                                        ProdBOMConsumption_LT."Ingredient No." := ProdBOMSize_LT."Ingredient No.";
                                        ProdBOMConsumption_LT."Ingredient Size Run" := ProdBOMSize_LT."Ingredient Size Run";
                                        ProdBOMConsumption_LT."Ingredient Size" := ProdBOMSize_LT."Ingredient Size";
                                        ProdBOMConsumption_LT."Ingredient Colour" := ProdBOMCol_LT."Ingredient Colour";
                                        ProdBOMConsumption_LT."Prod. BOM Line No. Base" := ProdBomLine_LT."Line No.";
                                        ProdBOMConsumption_LT.Consumption := ProdBomLine_LT."Quantity per";
                                        ProdBOMConsumption_LT.Modify();
                                    end;
                                end;
                                LineNo_L += 1
                            until ProdBOMCol_LT.Next() = 0;
                        LineNo_L += 1;
                    until ProdBOMSize_LT.Next() = 0;
            until ModelVariant_LT.Next() = 0;
        end;
    end;

    procedure InitIngridSizeIfOnlyOneSize(ProdBomHeader_PT: Record "Production BOM Header")
    var
        ProdBOMSize_LT: Record "BET FN Prod BOM Size Mtx";
        ModelSizeRunsAss_LT: Record "BET FN Size Runs Assigned";
        SizeRunsAss_LT: Record "BET FN Size Runs Assigned";
        ModelSizesAss_LT: Record "BET FN Sizes Assigned";
        SizesAss_LT: Record "BET FN Sizes Assigned";
        ItemVariant_LT: Record "Item Variant";
        ProdBOMLine_LT: Record "Production BOM Line";
        LineNo_L: Integer;
        IsHandled_L: Boolean;
    begin
        OnBeforeInitIngridSizeIfOnlyOneSize(ProdBomHeader_PT, IsHandled_L);
        if IsHandled_L then
            exit;

        // if components have only one size, assign it immediately
        ProdBOMLine_LT.Reset();
        ProdBOMLine_LT.SetCurrentKey("Production BOM No.", "BET FN Base BOM");
        ProdBOMLine_LT.SetRange("Production BOM No.", ProdBomHeader_PT."No.");
        ProdBOMLine_LT.SetRange("BET FN Base BOM", true);
        ProdBOMLine_LT.SetRange(Type, ProdBOMLine_LT.Type::Item);
        if ProdBOMLine_LT.FindSet(false) then
            repeat
                SizeRunsAss_LT.Reset();
                SizeRunsAss_LT.SetCurrentKey("Item No.");
                SizeRunsAss_LT.SetRange("Item No.", ProdBOMLine_LT."No.");
                SizeRunsAss_LT.FindFirst();

                SizesAss_LT.Reset();
                SizesAss_LT.SetRange("Size Run", SizeRunsAss_LT."Size Run");
                if SizesAss_LT.Count() = 1 then begin
                    SizesAss_LT.FindFirst();
                    ModelSizeRunsAss_LT.Reset();
                    ModelSizeRunsAss_LT.SetCurrentKey("Item No.");
                    ModelSizeRunsAss_LT.SetRange("Item No.", ProdBomHeader_PT."BET FN Model No");
                    if ModelSizeRunsAss_LT.FindSet(false) then
                        repeat
                            ModelSizesAss_LT.Reset();
                            ModelSizesAss_LT.SetRange("Size Run", ModelSizeRunsAss_LT."Size Run");
                            if ModelSizesAss_LT.FindSet(false) then
                                repeat
                                    ItemVariant_LT.Reset();
                                    ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Size Run");
                                    ItemVariant_LT.SetRange("Item No.", ModelSizeRunsAss_LT."Item No.");
                                    ItemVariant_LT.SetRange("BET FN Size Run", ModelSizeRunsAss_LT."Size Run");
                                    ItemVariant_LT.SetRange("BET FN Size", ModelSizesAss_LT.Size);
                                    if not ItemVariant_LT.IsEmpty() then begin

                                        ProdBOMSize_LT.Reset();
                                        ProdBOMSize_LT.SetCurrentKey("Production BOM No.", "Prod. BOM Line No. Base");
                                        ProdBOMSize_LT.SetRange("Production BOM No.", ProdBomHeader_PT."No.");
                                        ProdBOMSize_LT.SetRange("Model No.", ModelSizeRunsAss_LT."Item No.");
                                        ProdBOMSize_LT.SetRange("Model Size Run", ModelSizeRunsAss_LT."Size Run");
                                        ProdBOMSize_LT.SetRange("Model Size", ModelSizesAss_LT.Size);
                                        ProdBOMSize_LT.SetRange("Ingredient No.", ProdBOMLine_LT."No.");
                                        ProdBOMSize_LT.SetRange("Ingredient Size Run", SizesAss_LT.Size);
                                        ProdBOMSize_LT.SetRange("Prod. BOM Line No. Base", ProdBOMLine_LT."Line No.");
                                        ProdBOMSize_LT.ReadIsolation(IsolationLevel::UpdLock);
                                        if ProdBOMSize_LT.FindFirst() then begin
                                            ProdBOMSize_LT."Ingredient Size" := SizesAss_LT.Size;
                                            ProdBOMSize_LT.Modify();
                                        end else begin
                                            ProdBOMSize_LT.Reset();
                                            ProdBOMSize_LT.SetRange("Production BOM No.", ProdBomHeader_PT."No.");
                                            ProdBOMSize_LT.ReadIsolation(IsolationLevel::UpdLock);
                                            if ProdBOMSize_LT.FindLast() then
                                                LineNo_L := ProdBOMSize_LT."Line No." + 1
                                            else
                                                LineNo_L := 1;

                                            ProdBOMSize_LT.Init();
                                            ProdBOMSize_LT."Production BOM No." := ProdBomHeader_PT."No.";
                                            ProdBOMSize_LT."Line No." := LineNo_L;
                                            ProdBOMSize_LT.Insert(true);
                                            ProdBOMSize_LT."Model No." := ModelSizeRunsAss_LT."Item No.";
                                            ProdBOMSize_LT."Model Size Run" := ModelSizeRunsAss_LT."Size Run";
                                            ProdBOMSize_LT."Model Size" := ModelSizesAss_LT.Size;
                                            ProdBOMSize_LT."Ingredient No." := ProdBOMLine_LT."No.";
                                            ProdBOMSize_LT."Ingredient Size Run" := SizeRunsAss_LT."Size Run";
                                            ProdBOMSize_LT."Ingredient Size" := SizesAss_LT.Size;
                                            ProdBOMSize_LT."Prod. BOM Line No. Base" := ProdBOMLine_LT."Line No.";
                                            ProdBOMSize_LT.Modify();
                                        end;
                                    end;
                                until ModelSizesAss_LT.Next() = 0;
                        until ModelSizeRunsAss_LT.Next() = 0;
                end;
            until ProdBOMLine_LT.Next() = 0;
    end;

    procedure CopyConsumptionToOtherColour(ProdBomNo_P: Code[20]; ModelNo_P: Code[20]; SourceModelColour_P: Code[35]; CopyAtAllColours_P: Boolean)
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        ProdBOMCol_LT: Record "BET FN Prod BOM Colour Mtx";
        NewProdBOMConsumption_LT: Record "BET FN Prod BOM Consump";
        ProdBOMConsumption_LT: Record "BET FN Prod BOM Consump";
        ProdBOMConsumptionDelte_LT: Record "BET FN Prod BOM Consump";
        ItemVariant_LT: Record "Item Variant";
        F_L: Dialog;
        Ges_L: Integer;
        I_L: Integer;
        LineNo_L: Integer;
        IsHandled_L: Boolean;
        ChooseColourForCopyConsumptionMsg: Label 'Choose colour for copy consumption.';
        CopyUsageOnColoursLbl: Label 'Copy usage on colours';
    begin
        OnBeforeCopyConsumptionToOtherColour(ProdBomNo_P, ModelNo_P, SourceModelColour_P, CopyAtAllColours_P, IsHandled_L);
        if IsHandled_L then
            exit;

        if not CopyAtAllColours_P then begin
            ColoursAssigned_LT.Reset();
            ColoursAssigned_LT.SetRange("Item No.", ModelNo_P);
            ColoursAssigned_LT.SetFilter("Colour Code", '<>%1', SourceModelColour_P);
            Message(ChooseColourForCopyConsumptionMsg);
            if Page.RunModal(0, ColoursAssigned_LT) = Action::LookupOK then
                ColoursAssigned_LT.SetRange("Colour Code", ColoursAssigned_LT."Colour Code");
        end else begin
            ColoursAssigned_LT.Reset();
            ColoursAssigned_LT.SetRange("Item No.", ModelNo_P);
            ColoursAssigned_LT.SetFilter("Colour Code", '<>%1', SourceModelColour_P);
        end;

        NewProdBOMConsumption_LT.Reset();
        NewProdBOMConsumption_LT.SetRange("Production BOM No.", ProdBomNo_P);
        NewProdBOMConsumption_LT.ReadIsolation(IsolationLevel::UpdLock);
        if NewProdBOMConsumption_LT.FindLast() then
            LineNo_L := NewProdBOMConsumption_LT."Line No." + 1
        else
            LineNo_L := 1;

        ProdBOMConsumption_LT.Reset();
        ProdBOMConsumption_LT.SetCurrentKey("Production BOM No.", "Model No.", "Model Colour");
        ProdBOMConsumption_LT.SetRange("Production BOM No.", ProdBomNo_P);
        ProdBOMConsumption_LT.SetRange("Model Colour", SourceModelColour_P);
        if ProdBOMConsumption_LT.FindSet(false) then begin
            F_L.Open(CopyUsageOnColoursLbl + '@1@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@');
            Ges_L := ProdBOMConsumption_LT.Count();
            repeat
                I_L += 1;
                F_L.Update(1, Round(I_L / Ges_L * 10000, 1));
                if ColoursAssigned_LT.FindSet(false) then
                    repeat
                        if ColoursAssigned_LT."Colour Code" <> SourceModelColour_P then begin
                            // delete existing values
                            ProdBOMConsumptionDelte_LT.Reset();
                            ProdBOMConsumptionDelte_LT.SetCurrentKey("Production BOM No.", "Model No.", "Model Colour");
                            ProdBOMConsumptionDelte_LT.SetRange("Production BOM No.", ProdBomNo_P);
                            ProdBOMConsumptionDelte_LT.SetRange("Model No.", ColoursAssigned_LT."Item No.");
                            ProdBOMConsumptionDelte_LT.SetRange("Model Colour", ColoursAssigned_LT."Colour Code");
                            ProdBOMConsumptionDelte_LT.SetRange("Model Size", ProdBOMConsumption_LT."Model Size");
                            ProdBOMConsumptionDelte_LT.SetRange("Ingredient No.", ProdBOMConsumption_LT."Ingredient No.");
                            ProdBOMConsumptionDelte_LT.SetRange("Ingredient Size Run", ProdBOMConsumption_LT."Ingredient Size Run");
                            ProdBOMConsumptionDelte_LT.SetRange("Ingredient Size", ProdBOMConsumption_LT."Ingredient Size");

                            ProdBOMConsumptionDelte_LT.SetRange("Prod. BOM Line No. Base", ProdBOMConsumption_LT."Prod. BOM Line No. Base");
                            if not ProdBOMConsumptionDelte_LT.IsEmpty() then
                                ProdBOMConsumptionDelte_LT.DeleteAll();

                            ProdBOMCol_LT.Reset();
                            ProdBOMCol_LT.SetCurrentKey("Production BOM No.", "Model No.", "Model Colour");
                            ProdBOMCol_LT.SetRange("Production BOM No.", ProdBomNo_P);
                            ProdBOMCol_LT.SetRange("Model No.", ColoursAssigned_LT."Item No.");
                            ProdBOMCol_LT.SetRange("Model Colour", ColoursAssigned_LT."Colour Code");
                            ProdBOMCol_LT.SetRange("Ingredient No.", ProdBOMConsumption_LT."Ingredient No.");

                            ProdBOMCol_LT.SetRange("Prod. BOM Line No. Base", ProdBOMConsumption_LT."Prod. BOM Line No. Base");
                            if ProdBOMCol_LT.FindFirst() then begin
                                // only copy if variant for target color exists
                                ItemVariant_LT.Reset();
                                ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Colour");
                                ItemVariant_LT.SetRange("Item No.", ProdBOMConsumption_LT."Model No.");
                                ItemVariant_LT.SetRange("BET FN Colour", ColoursAssigned_LT."Colour Code");
                                ItemVariant_LT.SetRange("BET FN Size Run", ProdBOMConsumption_LT."Model Size Run");
                                ItemVariant_LT.SetRange("BET FN Size", ProdBOMConsumption_LT."Model Size");
                                if not ItemVariant_LT.IsEmpty() then begin
                                    NewProdBOMConsumption_LT.Init();
                                    NewProdBOMConsumption_LT.TransferFields(ProdBOMConsumption_LT);
                                    NewProdBOMConsumption_LT."Line No." := LineNo_L;
                                    NewProdBOMConsumption_LT."Model Colour" := ColoursAssigned_LT."Colour Code";
                                    NewProdBOMConsumption_LT."Ingredient Colour" := ProdBOMCol_LT."Ingredient Colour";
                                    NewProdBOMConsumption_LT.Insert(true);
                                end;
                            end;
                            LineNo_L += 1;
                        end;
                    until ColoursAssigned_LT.Next() = 0;
            until ProdBOMConsumption_LT.Next() = 0;
            F_L.Close();
        end;
    end;

    procedure InitializeColour(ProductionHeader_PT: Record "Production BOM Header"; ProductionBOMLine_PT: Record "Production BOM Line")
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        ColoursAssignedBOM_LT: Record "BET FN Colours Assigned";
        ProductionBOMLine_LT: Record "Production BOM Line";
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        InitialiseColoursTxt: Label 'Farben initialisieren';
        IsHandled_L: Boolean;
    begin
        OnBeforeInitializeColour(ProductionHeader_PT, ProductionBOMLine_PT, IsHandled_L);
        if IsHandled_L then
            exit;

        ColoursAssignedBOM_LT.Reset();
        ColoursAssignedBOM_LT.SetRange(ColoursAssignedBOM_LT."Item No.", ProductionHeader_PT."BET FN Model No");
        if ColoursAssignedBOM_LT.FindSet(false) then begin
            DialogMgt_LC.OpenDialog(ColoursAssignedBOM_LT.Count(), InitialiseColoursTxt);
            repeat
                DialogMgt_LC.UpdateDialog(0);
                ProductionBOMLine_LT.Reset();
                ProductionBOMLine_LT.SetRange("Production BOM No.", ProductionHeader_PT."No.");
                ProductionBOMLine_LT.SetRange(Type, ProductionBOMLine_LT.Type::Item);
                ProductionBOMLine_LT.SetRange("BET FN Base BOM", true);
                if ProductionBOMLine_LT.FindSet(true) then
                    repeat
                        ColoursAssigned_LT.Reset();
                        ColoursAssigned_LT.SetRange("Item No.", ProductionBOMLine_LT."No.");
                        if ColoursAssigned_LT.FindFirst() and (ColoursAssigned_LT.Count() = 1) then
                            MatrixColourInsertColour(ProductionBOMLine_LT,
                                                     ColoursAssigned_LT."Colour Code",
                                                     ProductionHeader_PT."BET FN Model No",
                                                     ColoursAssignedBOM_LT."Colour Code",
                                                     '');
                    until ProductionBOMLine_LT.Next() = 0;
            until ColoursAssignedBOM_LT.Next() = 0;
            DialogMgt_LC.CloseDialog();
        end;
    end;

    #region Events

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateMatrixConsumption(ProdBomNo: Code[20]; Item: Record Item; Colour: Code[35]; var BETFNProdBOMMtxBuf: Record "BET FN Prod BOM Mtx Buf"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateMatrixSize(ProdBomNo: Code[20]; Item: Record Item; var BETFNProdBOMMtxBuf: Record "BET FN Prod BOM Mtx Buf"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeMatrixColourInsertColour(var ProductionBOMLine: Record "Production BOM Line"; IngredientColour: Code[35]; ModelNo: Code[20]; ModelColour: Code[35]; IngredientColourOld: Code[35]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeMatrixSizeInsertSize(var CurrentBETFNProdBOMMtxBuf: Record "BET FN Prod BOM Mtx Buf"; var BETFNProdBOMMtxBuf: Record "BET FN Prod BOM Mtx Buf"; SizeIngredient: Code[10]; FieldNoSize: Integer; SizeIngredientOld: Code[10]; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCheckIfFieldConsumptEditable(var CurrentBETFNProdBOMMtxBuf: Record "BET FN Prod BOM Mtx Buf"; var BETFNProdBOMMtxBuf: Record "BET FN Prod BOM Mtx Buf"; FieldNoSize: Integer; var IsHandled: Boolean; var ReturnValue: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateProdBOMVariant(ProductionBOMHeader: Record "Production BOM Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInitializeColour(ProductionBOMHeader: Record "Production BOM Header"; ProductionBOMLine: Record "Production BOM Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeInitIngridSizeIfOnlyOneSize(ProductionBOMHeader: Record "Production BOM Header"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeMatrixSizeLookup(var BETFNProdBOMMtxBuf: Record "BET FN Prod BOM Mtx Buf"; var IsHandled: Boolean; var ReturnValue: Code[10])
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeMarixConsumptionInsertConsumpt(var CurrentProdBOMMatrixBuffer_PT: Record "BET FN Prod BOM Mtx Buf"; var ProdBOMMatrixBuffer_PT: Record "BET FN Prod BOM Mtx Buf"; FildNoSize_P: Integer; Consumption_P: Text[30]; var IsHandled_P: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateSizeLine(ItemNo_P: Code[20]; Colour_P: Code[35]; SizeRun_P: Code[10]; var ProdBOMMatrixBuffer_PT: Record "BET FN Prod BOM Mtx Buf"; LineNo_P: Integer; var RecRefSizes_P: RecordRef; var IsHandled_P: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInsertProdBomVariantLine(ProdBOMHeader_PT: Record "Production BOM Header"; var ProductionBomLine_PT: Record "Production BOM Line"; IngredientVariant_PT: Record "Item Variant"; ModelVariant_PT: Record "Item Variant")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCreateProdBOMVariant(var ProdBOMHeader_PT: Record "Production BOM Header")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCopyConsumptionToOtherColour(ProdBomNo_P: Code[20]; ModelNo_P: Code[20]; SourceModelColour_P: Code[35]; CopyAtAllColours_P: Boolean; var IsHandled_P: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeProdBOMMatrixModify(var ProdBOMMatrix: Record "BET FN Prod BOM Mtx Buf"; ProdBOMBase: Record "Production BOM Line"; ProdBOMCol: Record "BET FN Prod BOM Colour Mtx"; ProdBOMSize: Record "BET FN Prod BOM Size Mtx"; Item: Record Item)
    begin
    end;

    #endregion

}

