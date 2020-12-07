/// <summary>
/// [helper]
/// Modules: 
/// </summary>
codeunit 5079202 "BET FN Matrix Mgt"
{
    // Fashion EKM
    // 
    // BEDAV USC 24.06.14 Farbpreisanlage entfernt
    // BEDAV USC 17.07.14 Auftragsmatrix: abweichenden Lagerort auf Zeile beachten
    // BEDAV SF 28.05.15 Transfer Matrix bei mehreren GG zeigt nur eine G
    // BEDAV CLI 07.08.15 Nicht vorhandene Varianten mit eingerichteter Zeichenfolge belegen
    // BEDAV USC 16.10.15 + 03.11.15 Anpassungen an neues Farbdatenmodell (noch nicht fertig!!)
    // BEDAV CLI 23.11.15 Nicht vorhandene Varianten mit eingerichteter Zeichenfolge belegen
    // BEDAV THK 29.12.15 - Überarbeitung Aufbau EK-Matrix
    // BEDAV THK 30.12.15 - Anpassung Kreditorenfarben und Farbdarstellung
    // BEDAV SF 18.02.16 Preis aus Matrix nur Zurück schreiben, wenn nicht Preis aus letzter Rechnung geholt wurde (Retouren)
    // BEDAV SF 04.03.16 new fkt. SetMatrixViewForNonEditable  ->Verwendung Vk,EK,Transfer
    // BEDAV THK 14.04.16 - Ticket 665: Überarbeitung Lot-Datenmodell
    // BEDAV FD 29.04.16  - SetColourEntryBuffer ColourCode_P Code10 -> Code35
    //                    - SetupNewPurchMatrixLine LastColourCode_L Code10 -> Code35
    // BEDAV SF 06.02.16 Anp. Fkt. CheckIfVariantExists für EK auf Feld "Gesperrt für Variante"
    // BEDAV USC 27.02.2017 Korrektur in Fkt. CheckIfVariantExists (#878)
    // beterna USC 07.04.17 Filter auflösen, damit alle Größen/Spalten zu einem Artikel angezeigt werden (#889)
    // beterna StK 30.06.17 - In GetLotHeader() ENU fuer Text001_L gepflegt
    // beterna THK 07.07.17 - #869: Auf Lagerorte aus Gruppe erfassen
    // beterna DAN 05.09.17 - Passende Anzeige bei abweichendem oder mehreren erw. WE-Daten in den Zeilen
    // beterna DAN 17.11.17 - Fehlerbehebung bei Summenrechnung in Einkaufsmatrix wenn mehr als 1 GG
    // beterna MTH 15.02.17 Statistikfarbe auf Bestellzeile
    // beterna ROP 12.06.18 Anp. UpdateSizeCaptions, DisbandMatrixIntoTransferLine, SetQuantitiesFromPurchaseLine,DisbandMatrixIntoPurchaseLine,SetQuantitiesFromSalesLine,
    //                           DisbandMatrixIntoSalesLine, CopyQuantitiesToShpmtDate, DeleteQuantitiesForShpmtDate, CopyQuantitiesToColourSizeRun, DeleteQuantitiesForColSizeRun, CreateTotalsForField,
    //                           UpdateTotalLineAmount, UpdateLineFromLot, SaveLotLine, SetLotLineQtyInMatrix, SetBaseQuantitiesFromLotLine, SetMatrixViewForNonEditable, SetQuantitiesFromTransferLine, UpdateTotals, SetTotals
    // beterna ROP 29.06.18 #1139, Fkt. GetCountrySizeTranslations, SetCountrySizeTranslation, GetCountriesForSizeTranslation, CheckCountryForSizeTranslation, SetReferenceSizes,SetReferenceSizesPurch,GetPurchLineMatrixValueForSizeTranslation
    //                             Fkt. GetSizeTranslationByCountry, GetSizeRunExtensionTranslationByCountry, ExistsCountrySizeTranslation,GetCountryForSizeTranslation_FN
    // beterna SFI 29.06.18 Verkaufsmatrix mit N GG's
    // beterna ROP 03.07.18 #1139, Anp. CreateMatrixFromPurchaseLineSize
    // beterna SFI 09.07.18 #1172 Anp. Saisonfarben in Fkt. CreateMatrixFromSalesLine
    // beterna SFI 01.08.18 Anp VK Matrix (N Größengängen)--> Summen (Total)
    // beterna MTH 09.08.18 Anp. EK-Matrix mit mehr als 2 GG
    // beterna CLI 05.11.2018 #1087 GetPrintSize_FN, SetSizes_FN
    // beterna CLI 04.03.19 Code-Isolierung, eingefügt aus COD9200
    // beterna CLI 06.08.19 Code-Isolierung, Funktionsaufrufe angepasst
    // beterna CLI 07.08.19 Code-Isolierung, Funktionsaufrufe angepasst


    trigger OnRun()
    begin
    end;

    var
        SalesHeader_GT: Record "Sales Header";
        PurchaseHeader_GT: Record "Purchase Header";
        PurchLine_GT: Record "Purchase Line";
        TempColourEntryBuffer_GTT: Record "BET FN Colour Entry Buffer" temporary;
        DialogMgt_GC: Codeunit "BET FN Dialog Mgt";
        NoWindows_G: Boolean;
        ColourFilter_G: Text[80];
        SizeRunFilter_G: Text[80];
        SizeCode_G: Code[10];
        SalesHeaderSet_G: Boolean;
        Counter_G: array[5] of Integer;
        LotsLbl: Label 'Lots:';
        CalculateLotsLbl: Label 'Calculate Lots:';
        DisbandMatrixLbl: Label 'Disband Matrix:';
        CalculateMatrixLbl: Label 'Calculate Matrix:';
        SingleQuantitiesLbl: Label 'Single Quantities:';

    [Scope('OnPrem')]
    procedure CreateMatrixFromItem(ItemNo_P: Code[20]; ColourFilter_P: Text; LocationCode_P: Code[10]; var MatrixBuffer_PT: Record "BET FN Matrix Buffer")
    var
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        Item_LT: Record Item;
        RecRef_LTR: RecordRef;
        RecRefCurrentSize_LTR: RecordRef;
        RecRefTotal_LTR: RecordRef;
        NextEntryNo_L: Integer;
        CurrentEntryNoSize_L: Integer;
        OneLoop_L: Boolean;
    begin
        Item_LT.Get(ItemNo_P);

        NextEntryNo_L := 1;

        SizeRunsAssigned_LT.Reset();
        SizeRunsAssigned_LT.SetCurrentKey("Item No.", "Size Run Group Sequence");
        SizeRunsAssigned_LT.SetRange("Item No.", Item_LT."No.");

        OneLoop_L := Item_LT."BET FN Identification Nos Type" = Item_LT."BET FN Identification Nos Type"::Default;
        if SizeRunsAssigned_LT.Find('-') or OneLoop_L then
            repeat
                SizeRunsAssigned_LT.CalcFields("Size Run Group");
                MatrixBuffer_PT.Reset();
                MatrixBuffer_PT.SetRange("Item No.", Item_LT."No.");
                MatrixBuffer_PT.SetRange("Size Run", SizeRunsAssigned_LT."Size Run");
                MatrixBuffer_PT.SetRange("Line Type", MatrixBuffer_PT."Line Type"::Size);
                MatrixBuffer_PT.SetRange("Lot Code", '');
                if not MatrixBuffer_PT.Find('-') then begin
                    MatrixBuffer_PT.Init();
                    MatrixBuffer_PT."Entry No." := NextEntryNo_L;
                    NextEntryNo_L := NextEntryNo_L + 1;
                    MatrixBuffer_PT."Item No." := Item_LT."No.";
                    MatrixBuffer_PT."Size Run" := SizeRunsAssigned_LT."Size Run";
                    MatrixBuffer_PT."Line Type" := MatrixBuffer_PT."Line Type"::Size;
                    MatrixBuffer_PT."Source Type" := Database::"Transfer Line";
                    MatrixBuffer_PT."Source Subtype" := 0;
                    MatrixBuffer_PT."Source No." := '';
                    MatrixBuffer_PT."Entry No. Size" := MatrixBuffer_PT."Entry No.";
                    MatrixBuffer_PT.Insert();

                    CurrentEntryNoSize_L := MatrixBuffer_PT."Entry No.";
                    RecRef_LTR.GetTable(MatrixBuffer_PT);

                    SetSizes(RecRef_LTR, Item_LT);

                    RecRefCurrentSize_LTR := RecRef_LTR;
                    RecRefTotal_LTR.Open(Database::"BET FN Matrix Buffer");

                    ColoursAssigned_LT.Reset();
                    ColoursAssigned_LT.SetRange("Item No.", Item_LT."No.");
                    ColoursAssigned_LT.SetFilter("Colour Code", ColourFilter_P);

                    if ColoursAssigned_LT.Find('-') or OneLoop_L then
                        repeat
                            MatrixBuffer_PT.Reset();
                            MatrixBuffer_PT.SetRange("Item No.", Item_LT."No.");
                            MatrixBuffer_PT.SetRange("Size Run", SizeRunsAssigned_LT."Size Run");
                            MatrixBuffer_PT.SetRange("Line Type", MatrixBuffer_PT."Line Type"::Quantity);
                            MatrixBuffer_PT.SetRange(Colour, ColoursAssigned_LT."Colour Code");
                            if not MatrixBuffer_PT.Find('-') then begin
                                MatrixBuffer_PT.Init();
                                MatrixBuffer_PT."Entry No." := NextEntryNo_L;
                                NextEntryNo_L := NextEntryNo_L + 1;
                                MatrixBuffer_PT."Item No." := Item_LT."No.";
                                MatrixBuffer_PT.Colour := ColoursAssigned_LT."Colour Code";
                                MatrixBuffer_PT.Description := Item_LT.Description;
                                MatrixBuffer_PT."Description 2" := ColoursAssigned_LT."Colour Description";
                                MatrixBuffer_PT."Description 3" := Item_LT."Vendor Item No.";
                                MatrixBuffer_PT."Size Run" := SizeRunsAssigned_LT."Size Run";
                                MatrixBuffer_PT."Size Run Group" := SizeRunsAssigned_LT."Size Run Group";
                                MatrixBuffer_PT."Location Code" := LocationCode_P;
                                MatrixBuffer_PT."Line Type" := MatrixBuffer_PT."Line Type"::Quantity;
                                MatrixBuffer_PT."Entry No. Size" := CurrentEntryNoSize_L;
                                MatrixBuffer_PT."Source Type" := Database::"Transfer Line";
                                MatrixBuffer_PT."Source Subtype" := 0;
                                MatrixBuffer_PT."Source No." := '';
                                MatrixBuffer_PT.Insert();

                                SetMatrixViewForNonEditable(MatrixBuffer_PT, RecRefCurrentSize_LTR);  // BEDAV SF 04.03.16

                                MatrixBuffer_PT.Get(MatrixBuffer_PT."Entry No.");
                                UpdateTotals(RecRefTotal_LTR, MatrixBuffer_PT);
                            end;
                        until ColoursAssigned_LT.Next() = 0;

                    MatrixBuffer_PT.Init();
                    MatrixBuffer_PT."Entry No." := NextEntryNo_L;
                    NextEntryNo_L := NextEntryNo_L + 1;
                    MatrixBuffer_PT."Item No." := Item_LT."No.";
                    MatrixBuffer_PT."Size Run" := SizeRunsAssigned_LT."Size Run";
                    MatrixBuffer_PT."Line Type" := MatrixBuffer_PT."Line Type"::Total;
                    MatrixBuffer_PT."Source Type" := Database::"Transfer Line";
                    MatrixBuffer_PT."Source Subtype" := 0;
                    MatrixBuffer_PT."Source No." := '';
                    MatrixBuffer_PT."Entry No. Size" := CurrentEntryNoSize_L;
                    MatrixBuffer_PT.Insert();
                    SetTotals(MatrixBuffer_PT, RecRefTotal_LTR);

                    MatrixBuffer_PT.Init();
                    MatrixBuffer_PT."Entry No." := NextEntryNo_L;
                    NextEntryNo_L := NextEntryNo_L + 1;
                    MatrixBuffer_PT."Item No." := Item_LT."No.";
                    MatrixBuffer_PT."Size Run" := SizeRunsAssigned_LT."Size Run";
                    MatrixBuffer_PT."Line Type" := MatrixBuffer_PT."Line Type"::Space;
                    MatrixBuffer_PT."Source Type" := Database::"Transfer Line";
                    MatrixBuffer_PT."Source Subtype" := 0;
                    MatrixBuffer_PT."Source No." := '';
                    MatrixBuffer_PT."Entry No. Size" := CurrentEntryNoSize_L;
                    MatrixBuffer_PT.Insert();

                    RecRefTotal_LTR.Close();
                end;
            until SizeRunsAssigned_LT.Next() = 0;
        CheckMatrixBuffer(MatrixBuffer_PT);  // BEDAV SF 28.05.15
    end;

    [Scope('OnPrem')]
    procedure CreateMatrixFromTransferLine(var TransferLine_PT: Record "Transfer Line"; var MatrixBuffer_PT: Record "BET FN Matrix Buffer")
    var
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        Item_LT: Record Item;
        RecRef_LTR: RecordRef;
        RecRefCurrentSize_LTR: RecordRef;
        RecRefTotal_LTR: RecordRef;
        NextEntryNo_L: Integer;
        CurrentEntryNoSize_L: Integer;
        OneLoop_L: Boolean;
    begin
        TransferLine_PT.TestField("Item No.");
        Item_LT.Get(TransferLine_PT."Item No.");

        NextEntryNo_L := 1;

        SizeRunsAssigned_LT.Reset();
        SizeRunsAssigned_LT.SetCurrentKey("Item No.", "Size Run Group Sequence");
        SizeRunsAssigned_LT.SetRange("Item No.", TransferLine_PT."Item No.");

        OneLoop_L := Item_LT."BET FN Identification Nos Type" = Item_LT."BET FN Identification Nos Type"::Default;
        if SizeRunsAssigned_LT.Find('-') or OneLoop_L then
            repeat
                SizeRunsAssigned_LT.CalcFields("Size Run Group");
                MatrixBuffer_PT.Reset();
                MatrixBuffer_PT.SetRange("Item No.", TransferLine_PT."Item No.");
                MatrixBuffer_PT.SetRange("Size Run", SizeRunsAssigned_LT."Size Run");
                MatrixBuffer_PT.SetRange("Line Type", MatrixBuffer_PT."Line Type"::Size);
                MatrixBuffer_PT.SetRange("Lot Code", '');
                if not MatrixBuffer_PT.Find('-') then begin
                    MatrixBuffer_PT.Init();
                    MatrixBuffer_PT."Entry No." := NextEntryNo_L;
                    NextEntryNo_L := NextEntryNo_L + 1;
                    MatrixBuffer_PT."Item No." := TransferLine_PT."Item No.";
                    MatrixBuffer_PT."Size Run" := SizeRunsAssigned_LT."Size Run";
                    MatrixBuffer_PT."Line Type" := MatrixBuffer_PT."Line Type"::Size;
                    MatrixBuffer_PT."Source Type" := Database::"Transfer Line";
                    MatrixBuffer_PT."Source Subtype" := 0;
                    MatrixBuffer_PT."Source No." := TransferLine_PT."Document No.";
                    MatrixBuffer_PT."Entry No. Size" := MatrixBuffer_PT."Entry No.";
                    MatrixBuffer_PT.Insert();

                    CurrentEntryNoSize_L := MatrixBuffer_PT."Entry No.";
                    RecRef_LTR.GetTable(MatrixBuffer_PT);

                    SetSizes(RecRef_LTR, Item_LT);

                    RecRefCurrentSize_LTR := RecRef_LTR;
                    RecRefTotal_LTR.Open(Database::"BET FN Matrix Buffer");

                    ColoursAssigned_LT.Reset();
                    ColoursAssigned_LT.SetRange("Item No.", TransferLine_PT."Item No.");

                    if ColoursAssigned_LT.Find('-') or OneLoop_L then
                        repeat
                            MatrixBuffer_PT.Reset();
                            MatrixBuffer_PT.SetRange("Item No.", TransferLine_PT."Item No.");
                            MatrixBuffer_PT.SetRange("Size Run", TransferLine_PT."BET FN Size Run");
                            MatrixBuffer_PT.SetRange("Line Type", MatrixBuffer_PT."Line Type"::Quantity);
                            MatrixBuffer_PT.SetRange(Colour, ColoursAssigned_LT."Colour Code");
                            if not MatrixBuffer_PT.Find('-') then begin
                                MatrixBuffer_PT.Init();
                                MatrixBuffer_PT."Entry No." := NextEntryNo_L;
                                NextEntryNo_L := NextEntryNo_L + 1;
                                MatrixBuffer_PT."Item No." := TransferLine_PT."Item No.";
                                MatrixBuffer_PT.Colour := ColoursAssigned_LT."Colour Code";
                                MatrixBuffer_PT.Description := TransferLine_PT.Description;
                                MatrixBuffer_PT."Description 2" := ColoursAssigned_LT."Colour Description";
                                MatrixBuffer_PT."Description 3" := Item_LT."Vendor Item No.";
                                MatrixBuffer_PT."Size Run" := SizeRunsAssigned_LT."Size Run";
                                MatrixBuffer_PT."Size Run Group" := SizeRunsAssigned_LT."Size Run Group";
                                MatrixBuffer_PT."Location Code" := TransferLine_PT."Transfer-from Code";
                                MatrixBuffer_PT."Line Type" := MatrixBuffer_PT."Line Type"::Quantity;
                                MatrixBuffer_PT."Entry No. Size" := CurrentEntryNoSize_L;
                                MatrixBuffer_PT."Source Type" := Database::"Transfer Line";
                                MatrixBuffer_PT."Source Subtype" := 0;
                                MatrixBuffer_PT."Source No." := TransferLine_PT."Document No.";
                                MatrixBuffer_PT.Insert();

                                SetMatrixViewForNonEditable(MatrixBuffer_PT, RecRefCurrentSize_LTR);  // BEDAV SF 04.03.16
                                SetQuantitiesFromTransferLine(MatrixBuffer_PT, Item_LT, RecRefCurrentSize_LTR);

                                MatrixBuffer_PT.Get(MatrixBuffer_PT."Entry No.");
                                UpdateTotals(RecRefTotal_LTR, MatrixBuffer_PT);
                            end;
                        until ColoursAssigned_LT.Next() = 0;

                    MatrixBuffer_PT.Init();
                    MatrixBuffer_PT."Entry No." := NextEntryNo_L;
                    NextEntryNo_L := NextEntryNo_L + 1;
                    MatrixBuffer_PT."Item No." := TransferLine_PT."Item No.";
                    MatrixBuffer_PT."Size Run" := SizeRunsAssigned_LT."Size Run";
                    MatrixBuffer_PT."Line Type" := MatrixBuffer_PT."Line Type"::Total;
                    MatrixBuffer_PT."Source Type" := Database::"Transfer Line";
                    MatrixBuffer_PT."Source Subtype" := 0;
                    MatrixBuffer_PT."Source No." := TransferLine_PT."Document No.";
                    MatrixBuffer_PT."Entry No. Size" := CurrentEntryNoSize_L;
                    MatrixBuffer_PT.Insert();
                    SetTotals(MatrixBuffer_PT, RecRefTotal_LTR);

                    MatrixBuffer_PT.Init();
                    MatrixBuffer_PT."Entry No." := NextEntryNo_L;
                    NextEntryNo_L := NextEntryNo_L + 1;
                    MatrixBuffer_PT."Item No." := TransferLine_PT."Item No.";
                    MatrixBuffer_PT."Size Run" := SizeRunsAssigned_LT."Size Run";
                    MatrixBuffer_PT."Line Type" := MatrixBuffer_PT."Line Type"::Space;
                    MatrixBuffer_PT."Source Type" := Database::"Transfer Line";
                    MatrixBuffer_PT."Source Subtype" := 0;
                    MatrixBuffer_PT."Source No." := TransferLine_PT."Document No.";
                    MatrixBuffer_PT."Entry No. Size" := CurrentEntryNoSize_L;
                    MatrixBuffer_PT.Insert();

                    RecRefTotal_LTR.Close();
                end;
            until SizeRunsAssigned_LT.Next() = 0;
        CheckMatrixBuffer(MatrixBuffer_PT);  // BEDAV SF 28.05.15
        MatrixBuffer_PT.Reset();  // beterna USC 07.04.17 (#889)
    end;

    [Scope('OnPrem')]
    procedure SetSizes(var RecRef_PTR: RecordRef; Item_PT: Record Item)
    var
        SizesAssigned_LT: Record "BET FN Sizes Assigned";
        MatrixBuffer_LT: Record "BET FN Matrix Buffer";
        ItemVariant_LT: Record "Item Variant";
        FieldRef_LFR: FieldRef;
        NextFieldNo_L: Integer;
    begin
        if Item_PT."BET FN Identification Nos Type" = Item_PT."BET FN Identification Nos Type"::Default then begin
            ItemVariant_LT.Reset();
            ItemVariant_LT.SetCurrentKey("Item No.", Code);
            ItemVariant_LT.SetRange("Item No.", Item_PT."No.");
            ItemVariant_LT.SetFilter(Code, SizeCode_G);
            if ItemVariant_LT.Find('-') then begin
                NextFieldNo_L := MatrixBuffer_LT.FieldNo("Field 1");
                repeat
                    if RecRef_PTR.FieldExist(NextFieldNo_L) then begin
                        FieldRef_LFR := RecRef_PTR.Field(NextFieldNo_L);
                        FieldRef_LFR.Value(ItemVariant_LT.Code);
                    end;
                    NextFieldNo_L := NextFieldNo_L + 1;
                until ItemVariant_LT.Next() = 0;
            end;
        end else begin

            SizesAssigned_LT.Reset();
            SizesAssigned_LT.SetCurrentKey("Size Run", Sequence, Size);
            SizesAssigned_LT.SetRange("Size Run", Format(RecRef_PTR.Field(MatrixBuffer_LT.FieldNo("Size Run"))));
            if SizeCode_G <> '' then
                SizesAssigned_LT.SetRange(Size, SizeCode_G);

            if SizesAssigned_LT.Find('-') then begin
                NextFieldNo_L := MatrixBuffer_LT.FieldNo("Field 1");
                repeat
                    if RecRef_PTR.FieldExist(NextFieldNo_L) then begin
                        FieldRef_LFR := RecRef_PTR.Field(NextFieldNo_L);
                        FieldRef_LFR.Value(SizesAssigned_LT.Size);
                    end;
                    NextFieldNo_L := NextFieldNo_L + 1;
                until SizesAssigned_LT.Next() = 0;
            end;
        end;

        RecRef_PTR.Modify();
    end;

    [Scope('OnPrem')]
    procedure SetQuantitiesFromTransferLine(var MatrixBuffer_PT: Record "BET FN Matrix Buffer"; Item_PT: Record Item; RecRefCurrentSize_PTR: RecordRef)
    var
        TransferLine_LT: Record "Transfer Line";
        ItemVariant_LT: Record "Item Variant";
        RecRefQuantity_LTR: RecordRef;
        FieldRef_LFR: FieldRef;
        Index_L: Integer;
        HasChanged_L: Boolean;
    begin
        TransferLine_LT.Reset();
        TransferLine_LT.SetCurrentKey("Document No.", "Item No.", "Variant Code");
        TransferLine_LT.SetRange("Document No.", MatrixBuffer_PT."Source No.");
        TransferLine_LT.SetRange("Item No.", MatrixBuffer_PT."Item No.");

        RecRefQuantity_LTR.GetTable(MatrixBuffer_PT);
        //FN ROP 12.06.18...
        for Index_L := MatrixBuffer_PT.FieldNo("Field 1") to MatrixBuffer_PT.FieldNo("Field 40") do
            //statt:FOR Index_L := MatrixBuffer_PT.FieldNo("Field 1") TO MatrixBuffer_PT.FieldNo("Field 20") do begin
            // ...FN ROP 12.06.18
            if RecRefCurrentSize_PTR.FieldExist(Index_L) then begin

                if Item_PT."BET FN Identification Nos Type" = Item_PT."BET FN Identification Nos Type"::Default then begin
                    ItemVariant_LT.Reset();
                    ItemVariant_LT.SetCurrentKey("Item No.", Code);
                    ItemVariant_LT.SetRange("Item No.", MatrixBuffer_PT."Item No.");
                    ItemVariant_LT.SetRange(Code, Format(RecRefCurrentSize_PTR.Field(Index_L)));
                end else begin

                    ItemVariant_LT.Reset();
                    ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Colour");
                    ItemVariant_LT.SetRange("Item No.", MatrixBuffer_PT."Item No.");
                    ItemVariant_LT.SetRange("BET FN Colour", MatrixBuffer_PT.Colour);
                    ItemVariant_LT.SetRange("BET FN Size Run", MatrixBuffer_PT."Size Run");
                    ItemVariant_LT.SetRange("BET FN Size", Format(RecRefCurrentSize_PTR.Field(Index_L)));
                end;

                if ItemVariant_LT.FindFirst() then begin
                    TransferLine_LT.SetRange("Variant Code", ItemVariant_LT.Code);
                    TransferLine_LT.CalcSums(Quantity);
                    if TransferLine_LT.Quantity <> 0 then begin
                        FieldRef_LFR := RecRefQuantity_LTR.Field(Index_L);
                        FieldRef_LFR.Value(Format(TransferLine_LT.Quantity));
                        HasChanged_L := true;
                    end;
                end;
            end;

        if DefaultItemHasNoItemVariant(MatrixBuffer_PT."Item No.") then begin
            TransferLine_LT.CalcSums(Quantity);
            if TransferLine_LT.Quantity <> 0 then begin
                FieldRef_LFR := RecRefQuantity_LTR.Field(MatrixBuffer_PT.FieldNo("Field 1"));
                FieldRef_LFR.Value(Format(TransferLine_LT.Quantity));
                HasChanged_L := true;
            end;
        end;

        if HasChanged_L then
            RecRefQuantity_LTR.Modify();
    end;

    [Scope('OnPrem')]
    procedure DisbandMatrixIntoTransferLine(var MatrixBuffer_PT: Record "BET FN Matrix Buffer"; TransferLine_PT: Record "Transfer Line")
    var
        TransferLine_LT: Record "Transfer Line";
        TempMatrixBuffer_LTT: Record "BET FN Matrix Buffer" temporary;
        AvailCalcMgt_LC: Codeunit "BET FN Availability Calc Mgt";
        RecRefSize_LTR: RecordRef;
        RecRefQuantity_LTR: RecordRef;
        DecimalBuffer_L: Decimal;
        VariantCode_L: Code[10];
        Index_L: Integer;
    begin
        if TransferLine_LT.Get(TransferLine_PT."Document No.", TransferLine_PT."Line No.") and
         (not DefaultItemHasNoItemVariant(TransferLine_LT."Item No.")) and (TransferLine_LT."Variant Code" = '') then
            TransferLine_LT.Delete(true);


        CopyMatrixBufferTemp(MatrixBuffer_PT, TempMatrixBuffer_LTT);

        MatrixBuffer_PT.Reset();
        MatrixBuffer_PT.SetRange("Line Type", MatrixBuffer_PT."Line Type"::Quantity);
        MatrixBuffer_PT.SetRange("Line Modified", true);
        if MatrixBuffer_PT.FindSet(true, false) then begin
            Clear(DialogMgt_GC);
            DialogMgt_GC.OpenDialog(MatrixBuffer_PT.Count(), DisbandMatrixLbl);
            repeat
                TempMatrixBuffer_LTT.Get(MatrixBuffer_PT."Entry No. Size");
                RecRefSize_LTR.GetTable(TempMatrixBuffer_LTT);
                RecRefQuantity_LTR.GetTable(MatrixBuffer_PT);
                //FN ROP 12.06.18...
                for Index_L := MatrixBuffer_PT.FieldNo("Field 1") to MatrixBuffer_PT.FieldNo("Field 40") do
                    //FOR Index_L := MatrixBuffer_PT.FieldNo("Field 1") TO MatrixBuffer_PT.FieldNo("Field 20") do begin
                    // ...FN ROP 12.06.18

                    if RecRefQuantity_LTR.FieldExist(Index_L) then begin
                        if not Evaluate(DecimalBuffer_L, Format(RecRefQuantity_LTR.Field(Index_L))) then
                            DecimalBuffer_L := 0;

                        VariantCode_L := AvailCalcMgt_LC.GetVariantCode(MatrixBuffer_PT."Item No.", MatrixBuffer_PT.Colour,
                          MatrixBuffer_PT."Size Run", Format(RecRefSize_LTR.Field(Index_L)));

                        if (VariantCode_L <> '') or
                         (DefaultItemHasNoItemVariant(MatrixBuffer_PT."Item No.") and (Index_L = MatrixBuffer_PT.FieldNo("Field 1"))) then
                            CreateOrModifyTransferLine(MatrixBuffer_PT, VariantCode_L, DecimalBuffer_L);
                    end;

                MatrixBuffer_PT."Line Modified" := false;
                MatrixBuffer_PT.Modify();

                DialogMgt_GC.UpdateDialog(1);
            until MatrixBuffer_PT.Next() = 0;
            DialogMgt_GC.CloseDialog();
        end;
    end;

    [Scope('OnPrem')]
    procedure CopyMatrixBufferTemp(var CopyFromRecord_PT: Record "BET FN Matrix Buffer"; var CopyToRecord_PT: Record "BET FN Matrix Buffer")
    begin
        CopyToRecord_PT.Reset();
        CopyToRecord_PT.DeleteAll();

        CopyFromRecord_PT.Reset();
        if CopyFromRecord_PT.Find('-') then
            repeat
                CopyToRecord_PT.Init();
                CopyToRecord_PT.TransferFields(CopyFromRecord_PT);
                CopyToRecord_PT.Insert();
            until CopyFromRecord_PT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure CreateOrModifyTransferLine(MatrixBuffer_PT: Record "BET FN Matrix Buffer"; VariantCode_P: Code[10]; Quantity_P: Decimal)
    var
        TransferLine_LT: Record "Transfer Line";
        ModifyLine_L: Boolean;
    begin
        TransferLine_LT.Reset();
        TransferLine_LT.SetRange("Document No.", MatrixBuffer_PT."Source No.");
        TransferLine_LT.SetRange("Item No.", MatrixBuffer_PT."Item No.");
        TransferLine_LT.SetRange("Variant Code", VariantCode_P);
        TransferLine_LT.LockTable();
        if TransferLine_LT.FindFirst() then begin
            if Quantity_P <> 0 then begin
                if Quantity_P <> TransferLine_LT.Quantity then begin
                    TransferLine_LT.Validate(Quantity, Quantity_P);
                    ModifyLine_L := true;
                end;

                if ModifyLine_L then
                    TransferLine_LT.Modify();
            end else
                TransferLine_LT.Delete(true);
        end else
            if Quantity_P <> 0 then begin
                TransferLine_LT.Init();
                TransferLine_LT."Document No." := MatrixBuffer_PT."Source No.";
                TransferLine_LT."Line No." := 10000;
                TransferLine_LT.Insert(true);

                TransferLine_LT.Validate("Item No.", MatrixBuffer_PT."Item No.");
                TransferLine_LT.Validate("Variant Code", VariantCode_P);
                TransferLine_LT.Validate(Quantity, Quantity_P);
                TransferLine_LT.Modify();
            end;
    end;

    [Scope('OnPrem')]
    procedure UpdateTotals(var RecRefTotal_PTR: RecordRef; var MatrixBuffer_PT: Record "BET FN Matrix Buffer")
    var
        RecRef_LTR: RecordRef;
        FieldRef_LFR: FieldRef;
        DecimalBuffer_L: Decimal;
        Index_L: Integer;
        DecimalBufferTotal_L: Decimal;
        DecimalBufferColsTotal_L: Decimal;
    begin
        RecRef_LTR.GetTable(MatrixBuffer_PT);

        //FN ROP 12.06.18...
        for Index_L := MatrixBuffer_PT.FieldNo("Field 1") to MatrixBuffer_PT.FieldNo("Field 40") do
            //statt:FOR Index_L := MatrixBuffer_PT.FieldNo("Field 1") TO MatrixBuffer_PT.FieldNo("Field 20") do begin
            // ...FN ROP 12.06.18
            if RecRef_LTR.FieldExist(Index_L) then begin
                if not Evaluate(DecimalBuffer_L, Format(RecRef_LTR.Field(Index_L))) then
                    DecimalBuffer_L := 0;
                if DecimalBuffer_L <> 0 then begin
                    FieldRef_LFR := RecRefTotal_PTR.Field(Index_L);
                    if not Evaluate(DecimalBufferTotal_L, Format(FieldRef_LFR.Value())) then
                        DecimalBufferTotal_L := 0;
                    FieldRef_LFR.Value(Format(DecimalBufferTotal_L + DecimalBuffer_L));
                    DecimalBufferColsTotal_L := DecimalBufferColsTotal_L + DecimalBuffer_L;
                end;
            end;

        MatrixBuffer_PT."Quantity Total" := DecimalBufferColsTotal_L;
        MatrixBuffer_PT.Modify();
        UpdateTotalLineAmount(MatrixBuffer_PT);

        FieldRef_LFR := RecRefTotal_PTR.Field(MatrixBuffer_PT.FieldNo("Amount Total"));
        if not Evaluate(DecimalBufferTotal_L, Format(FieldRef_LFR.Value())) then
            DecimalBufferTotal_L := 0;
        FieldRef_LFR.Value(DecimalBufferTotal_L + MatrixBuffer_PT."Amount Total");

        MatrixBuffer_PT.Modify();
    end;

    [Scope('OnPrem')]
    procedure SetTotals(var MatrixBuffer_PT: Record "BET FN Matrix Buffer"; RecRefTotal_PTR: RecordRef)
    var
        RecRef_LTR: RecordRef;
        FieldRef_LFR: FieldRef;
        Index_L: Integer;
        DecimalBuffer_L: Decimal;
        DecimalBufferColsTotal_L: Decimal;
    begin
        RecRef_LTR.GetTable(MatrixBuffer_PT);

        //FN ROP 12.06.18...
        for Index_L := MatrixBuffer_PT.FieldNo("Field 1") to MatrixBuffer_PT.FieldNo("Field 40") do
            //statt:FOR Index_L := MatrixBuffer_PT.FieldNo("Field 1") TO MatrixBuffer_PT.FieldNo("Field 20") do begin
            // ...FN ROP 12.06.18
            if RecRef_LTR.FieldExist(Index_L) then begin
                FieldRef_LFR := RecRef_LTR.Field(Index_L);
                FieldRef_LFR.Value(Format(RecRefTotal_PTR.Field(Index_L)));
                if not Evaluate(DecimalBuffer_L, Format(RecRefTotal_PTR.Field(Index_L))) then
                    DecimalBuffer_L := 0;
                DecimalBufferColsTotal_L := DecimalBufferColsTotal_L + DecimalBuffer_L;
            end;

        FieldRef_LFR := RecRef_LTR.Field(MatrixBuffer_PT.FieldNo("Quantity Total"));
        FieldRef_LFR.Value(DecimalBufferColsTotal_L);

        FieldRef_LFR := RecRef_LTR.Field(MatrixBuffer_PT.FieldNo("Amount Total"));

        if not Evaluate(DecimalBuffer_L, Format(RecRefTotal_PTR.Field(MatrixBuffer_PT.FieldNo("Amount Total")))) then
            DecimalBuffer_L := 0;

        FieldRef_LFR.Value(DecimalBuffer_L);

        RecRef_LTR.Modify();
    end;

    [Scope('OnPrem')]
    procedure CreateTotals(var MatrixBuffer_PT: Record "BET FN Matrix Buffer"; EntryNoSize_P: Integer)
    var
        RecRefTotal_LTR: RecordRef;
    begin
        MatrixBuffer_PT.Reset();
        MatrixBuffer_PT.SetRange("Line Type", MatrixBuffer_PT."Line Type"::Quantity);
        // Fashion beterna SFI 01.08.18 Ansonsten werden die Mengen von dem aktuellen GG auf die Summe geschrieben MatrixBuffer_PT.SetRange("Entry No. Size",EntryNoSize_P);
        if MatrixBuffer_PT.Find('-') then begin
            RecRefTotal_LTR.Open(Database::"BET FN Matrix Buffer");
            repeat
                UpdateTotals(RecRefTotal_LTR, MatrixBuffer_PT);
            until MatrixBuffer_PT.Next() = 0;
        end;

        MatrixBuffer_PT.Reset();
        MatrixBuffer_PT.SetRange("Line Type", MatrixBuffer_PT."Line Type"::Total);
        // Fashion beterna SFI 01.08.18 MatrixBuffer_PT.SetRange("Entry No. Size",EntryNoSize_P);
        if MatrixBuffer_PT.FindFirst() then begin
            SetTotals(MatrixBuffer_PT, RecRefTotal_LTR);
            RecRefTotal_LTR.Close();
        end;

        if MatrixBuffer_PT."Source Type" = Database::"Warehouse Receipt Line" then begin
            MatrixBuffer_PT.Reset();
            MatrixBuffer_PT.SetRange("Line Type", MatrixBuffer_PT."Line Type"::"Quantity to Receive");
            MatrixBuffer_PT.SetRange("Entry No. Size", EntryNoSize_P);
            if MatrixBuffer_PT.Find('-') then begin
                RecRefTotal_LTR.Open(Database::"BET FN Matrix Buffer");
                repeat
                    UpdateTotals(RecRefTotal_LTR, MatrixBuffer_PT);
                until MatrixBuffer_PT.Next() = 0;
            end;
        end;

        MatrixBuffer_PT.Reset();
        MatrixBuffer_PT.SetRange("Line Type", MatrixBuffer_PT."Line Type"::"Total Receipt");
        MatrixBuffer_PT.SetRange("Entry No. Size", EntryNoSize_P);
        if MatrixBuffer_PT.FindFirst() then begin
            SetTotals(MatrixBuffer_PT, RecRefTotal_LTR);
            RecRefTotal_LTR.Close();
        end;
    end;

    [Scope('OnPrem')]
    procedure UpdateSizeCaptions(var SizeCaptions_P: array[40] of Code[30]; MatrixBuffer_PT: Record "BET FN Matrix Buffer")
    var
        RecRef_L: RecordRef;
        I_L: Integer;
    begin
        Clear(SizeCaptions_P);
        RecRef_L.GetTable(MatrixBuffer_PT);
        for I_L := 1 to 40 do
            SizeCaptions_P[I_L] := '11,' + ConvertStr(MatrixBuffer_PT."Size Run", ',', '.') + ',' + Format(I_L) + ',' + Format(RecRef_L.Field(1000 + I_L));
    end;

    [Scope('OnPrem')]
    procedure FormatValue(var Value_P: Code[30]; IsQuantity_P: Boolean)
    var
        DecimalBuffer_L: Decimal;
    begin
        if not Evaluate(DecimalBuffer_L, Value_P) or (DecimalBuffer_L <= 0) then
            Value_P := ''
        else begin
            if IsQuantity_P then
                Value_P := Format(DecimalBuffer_L)
            else
                Value_P := Format(DecimalBuffer_L, 10, '<precision,2:2><Sign><Integer><Decimals>');

            if Value_P = '0' then
                Value_P := '';
        end;
    end;

    [Scope('OnPrem')]
    procedure CheckIfVariantExists(var MatrixBuffer_PT: Record "BET FN Matrix Buffer"; CurrentMatrixBuffer_PT: Record "BET FN Matrix Buffer"; FieldNo_P: Integer): Boolean
    var
        ItemVariant_LT: Record "Item Variant";
        FashionSetup_LT: Record "BET FN Fashion Setup";
        PurchaseLine_LT: Record "Purchase Line";
        Vendor_LT: Record Vendor;
        Item_LT: Record Item;
        RecRef_LTR: RecordRef;
    begin
        if not (CurrentMatrixBuffer_PT."Line Type" in [CurrentMatrixBuffer_PT."Line Type"::Quantity,
                                                       CurrentMatrixBuffer_PT."Line Type"::"Quantity to Receive",
                                                       CurrentMatrixBuffer_PT."Line Type"::"Quantity Lot Base"])
        then
            exit(false);

        if ((CurrentMatrixBuffer_PT."Lot Code" <> '') or (CurrentMatrixBuffer_PT."Line Type" <> CurrentMatrixBuffer_PT."Line Type"::Quantity)) and
          (CurrentMatrixBuffer_PT."Line Type" <> CurrentMatrixBuffer_PT."Line Type"::"Quantity Lot Base") then
            exit(false);

        // BEDAV THK 29.12.15...
        if (CurrentMatrixBuffer_PT."Line Type" = CurrentMatrixBuffer_PT."Line Type"::"Quantity Lot Base") and
           CurrentMatrixBuffer_PT."Lot Exists"
        then
            exit(false);
        // ...BEDAV THK 29.12.15

        if MatrixBuffer_PT."Source Type" = Database::"Purchase Line" then begin
            PurchaseLine_LT.Reset();
            PurchaseLine_LT.SetCurrentKey("Document No.", Type, "No.", "Variant Code", "Location Code", "Expected Receipt Date", "Direct Unit Cost", "Line Discount %", "BET FN Lot Code");
            PurchaseLine_LT.SetRange("Document Type", MatrixBuffer_PT."Source Subtype");
            PurchaseLine_LT.SetRange("Document No.", MatrixBuffer_PT."Source No.");
            PurchaseLine_LT.SetRange(Type, PurchaseLine_LT.Type::Item);  // BEDAV USC 27.02.2017 #878
            PurchaseLine_LT.FindFirst();
            Vendor_LT.Get(PurchaseLine_LT."Buy-from Vendor No.");
            FashionSetup_LT.Get();
            if not Vendor_LT."BET FN Purch Only Allowd Vrnts" then
                exit(true);
        end;

        if MatrixBuffer_PT.Get(CurrentMatrixBuffer_PT."Entry No. Size") then begin
            RecRef_LTR.GetTable(MatrixBuffer_PT);

            Item_LT.Get(MatrixBuffer_PT."Item No.");
            if Item_LT."BET FN Identification Nos Type" = Item_LT."BET FN Identification Nos Type"::Default then begin
                ItemVariant_LT.Reset();
                ItemVariant_LT.SetCurrentKey("Item No.", Code);
                ItemVariant_LT.SetRange("Item No.", CurrentMatrixBuffer_PT."Item No.");
                // BEDAV SF 06.02.17 ...
                if MatrixBuffer_PT."Source Type" = Database::"Purchase Line" then
                    ItemVariant_LT.SetRange("BET FN Blocked For Purchase", false);
                // ...BEDAV SF 06.02.17
                if ItemVariant_LT.IsEmpty() and (FieldNo_P = MatrixBuffer_PT.FieldNo("Field 1")) then
                    exit(true);

                ItemVariant_LT.SetRange(Code, Format(RecRef_LTR.Field(FieldNo_P)));
            end else begin
                ItemVariant_LT.Reset();
                ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Colour");
                ItemVariant_LT.SetRange("Item No.", CurrentMatrixBuffer_PT."Item No.");
                ItemVariant_LT.SetRange("BET FN Colour", CurrentMatrixBuffer_PT.Colour);
                ItemVariant_LT.SetRange("BET FN Size Run", CurrentMatrixBuffer_PT."Size Run");
                ItemVariant_LT.SetRange("BET FN Size", Format(RecRef_LTR.Field(FieldNo_P)));
                // BEDAV SF 06.02.17 ...
                if MatrixBuffer_PT."Source Type" = Database::"Purchase Line" then
                    ItemVariant_LT.SetRange("BET FN Blocked For Purchase", false);
                // ...BEDAV SF 06.02.17
            end;

            exit(not ItemVariant_LT.IsEmpty());
        end else
            exit(false);
    end;

    [Scope('OnPrem')]
    procedure CheckInventory(var MatrixBuffer_PT: Record "BET FN Matrix Buffer"; CurrentMatrixBuffer_PT: Record "BET FN Matrix Buffer"; FieldNo_P: Integer)
    var
        ItemVariant_LT: Record "Item Variant";
        Item_LT: Record Item;
        Item2_LT: Record Item;
        RecRef_LTR: RecordRef;
        DecimalBuffer_L: Decimal;
        YouCanTransferMaximumXItemsErr: Label 'You can transfer maximum %1 item(s).', Comment = '%1';
    begin
        if CurrentMatrixBuffer_PT."Line Type" <> CurrentMatrixBuffer_PT."Line Type"::Quantity then
            exit;

        MatrixBuffer_PT.Get(CurrentMatrixBuffer_PT."Entry No. Size");
        RecRef_LTR.GetTable(MatrixBuffer_PT);
        if RecRef_LTR.FieldExist(FieldNo_P) then begin
            Item2_LT.Get(CurrentMatrixBuffer_PT."Item No.");
            if Item2_LT."BET FN Identification Nos Type" = Item2_LT."BET FN Identification Nos Type"::Default then begin
                Clear(ItemVariant_LT);
                ItemVariant_LT.Reset();
                ItemVariant_LT.SetCurrentKey("Item No.", Code);
                ItemVariant_LT.SetRange("Item No.", CurrentMatrixBuffer_PT."Item No.");
                if not ItemVariant_LT.IsEmpty() then begin
                    ItemVariant_LT.SetRange(Code, Format(RecRef_LTR.Field(FieldNo_P)));
                    ItemVariant_LT.FindFirst();
                end;
            end else begin
                ItemVariant_LT.Reset();
                ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Colour");
                ItemVariant_LT.SetRange("Item No.", CurrentMatrixBuffer_PT."Item No.");
                ItemVariant_LT.SetRange("BET FN Colour", CurrentMatrixBuffer_PT.Colour);
                ItemVariant_LT.SetRange("BET FN Size Run", CurrentMatrixBuffer_PT."Size Run");
                ItemVariant_LT.SetRange("BET FN Size", Format(RecRef_LTR.Field(FieldNo_P)));
                ItemVariant_LT.FindFirst();
            end;
            Item_LT.Get(CurrentMatrixBuffer_PT."Item No.");
            Item_LT.SetFilter("Variant Filter", ItemVariant_LT.Code);
            Item_LT.SetFilter("Location Filter", CurrentMatrixBuffer_PT."Location Code");
            Item_LT.CalcFields(Inventory);
            RecRef_LTR.GetTable(CurrentMatrixBuffer_PT);
            if not Evaluate(DecimalBuffer_L, Format(RecRef_LTR.Field(FieldNo_P))) then
                DecimalBuffer_L := 0;
            if Item_LT.Inventory < DecimalBuffer_L then
                Error(YouCanTransferMaximumXItemsErr, Item_LT.Inventory);
        end;
    end;

    [Scope('OnPrem')]
    procedure CreateMatrixFromPurchaseLine(var PurchaseLine_PT: Record "Purchase Line"; var MatrixBuffer_PT: Record "BET FN Matrix Buffer"; IsCompleteDocument_P: Boolean; ShowAllColours_P: Boolean)
    var
        PurchaseHeader_LT: Record "Purchase Header";
        Item_LT: Record Item;
        NextEntryNo_L: Integer;
    begin
        // BEDAV THK 29.12.15 überarbeitet
        PurchaseLine_PT.TestField(Type, PurchaseLine_PT.Type::Item);
        PurchaseLine_PT.TestField("No.");

        Item_LT.Get(PurchaseLine_PT."No.");
        PurchaseHeader_LT.Get(PurchaseLine_PT."Document Type", PurchaseLine_PT."Document No.");

        NextEntryNo_L := 0;

        // Einzelgrößen
        CreateMatrixSize(PurchaseLine_PT, MatrixBuffer_PT, NextEntryNo_L);

        // Lot
        CreateMatrixLot(PurchaseLine_PT, MatrixBuffer_PT, NextEntryNo_L);

        // Prüfung Eindeutigkeit
        CheckMatrixBuffer(MatrixBuffer_PT);

        MatrixBuffer_PT.Reset();
    end;

    [Scope('OnPrem')]
    procedure EndLoopPurchaseLines(var PurchaseLine_PT: Record "Purchase Line"; PurchaseLineFound_P: Boolean): Boolean
    begin
        if PurchaseLineFound_P then
            exit(PurchaseLine_PT.Next() = 0)
        else
            exit(true);
    end;

    [Scope('OnPrem')]
    procedure SetQuantitiesFromPurchaseLine(var MatrixBuffer_PT: Record "BET FN Matrix Buffer"; Item_PT: Record Item; RecRefCurrentSize_PTR: RecordRef)
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        Vendor_LT: Record Vendor;
        PurchaseLine_LT: Record "Purchase Line";
        ItemVariant_LT: Record "Item Variant";
        RecRefQuantity_LTR: RecordRef;
        FieldRef_LFR: FieldRef;
        Index_L: Integer;
        HasChanged_L: Boolean;
    begin
        FashionSetup_LT.Get();

        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetCurrentKey("Document No.", Type, "No.", "Variant Code", "Location Code", "Expected Receipt Date", "Direct Unit Cost", "Line Discount %", "BET FN Lot Code");
        PurchaseLine_LT.SetRange("Document Type", MatrixBuffer_PT."Source Subtype");
        PurchaseLine_LT.SetRange("Document No.", MatrixBuffer_PT."Source No.");
        PurchaseLine_LT.SetRange(Type, PurchaseLine_LT.Type::Item);
        PurchaseLine_LT.SetRange("No.", MatrixBuffer_PT."Item No.");
        PurchaseLine_LT.SetRange("Location Code", MatrixBuffer_PT."Location Code");
        PurchaseLine_LT.SetRange("Expected Receipt Date", MatrixBuffer_PT."Delivery Date");
        PurchaseLine_LT.SetRange("BET FN Lot Code", MatrixBuffer_PT."Lot Code");

        RecRefQuantity_LTR.GetTable(MatrixBuffer_PT);
        //FN ROP 12.06.18...
        for Index_L := MatrixBuffer_PT.FieldNo("Field 1") to MatrixBuffer_PT.FieldNo("Field 40") do
            //FOR Index_L := MatrixBuffer_PT.FieldNo("Field 1") TO MatrixBuffer_PT.FieldNo("Field 20") do begin
            // ...FN ROP 12.06.18
            if RecRefCurrentSize_PTR.FieldExist(Index_L) then begin
                if Item_PT."BET FN Identification Nos Type" = Item_PT."BET FN Identification Nos Type"::Default then begin
                    ItemVariant_LT.Reset();
                    ItemVariant_LT.SetCurrentKey("Item No.", Code);
                    ItemVariant_LT.SetRange("Item No.", MatrixBuffer_PT."Item No.");
                    ItemVariant_LT.SetRange(Code, Format(RecRefCurrentSize_PTR.Field(Index_L)));
                end else begin
                    ItemVariant_LT.Reset();
                    ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Colour");
                    ItemVariant_LT.SetRange("Item No.", MatrixBuffer_PT."Item No.");
                    ItemVariant_LT.SetRange("BET FN Colour", MatrixBuffer_PT.Colour);
                    ItemVariant_LT.SetRange("BET FN Size Run", MatrixBuffer_PT."Size Run");
                    ItemVariant_LT.SetRange("BET FN Size", Format(RecRefCurrentSize_PTR.Field(Index_L)));
                end;

                if ItemVariant_LT.FindFirst() then begin
                    PurchaseLine_LT.SetRange("Variant Code", ItemVariant_LT.Code);
                    PurchaseLine_LT.CalcSums(Quantity);
                    if PurchaseLine_LT.Quantity <> 0 then begin
                        FieldRef_LFR := RecRefQuantity_LTR.Field(Index_L);
                        FieldRef_LFR.Value(Format(PurchaseLine_LT.Quantity));
                        HasChanged_L := true;

                        // BEDAV THK 29.12.15 - nur, wenn Variante nicht existiert
                        // // BEDAV CLI 23.11.15 ..
                        // end else begin
                        //  Vendor_LT.Get(PurchaseHeader_GT."Buy-from Vendor No."); // BEDAV THK 29.12.15
                        //  //Vendor_LT.Get(PurchaseLine_LT."Buy-from Vendor No."); // BEDAV THK 29.12.15
                        //  IF Vendor_LT."Purchase only allowed Variants" then begin
                        //    FieldRef_LFR := RecRefQuantity_LTR.Field(Index_L);
                        //    FieldRef_LFR.VALUE(FashionSetup_LT."Symb. Invalid Variants Matrix");
                        //    HasChanged_L := TRUE;
                        //  end;
                        // // .. BEDAV CLI 23.11.15

                    end;
                    // BEDAV THK 29.12.15...
                end else begin
                    Vendor_LT.Get(PurchaseHeader_GT."Buy-from Vendor No.");
                    if Vendor_LT."BET FN Purch Only Allowd Vrnts" then begin
                        FieldRef_LFR := RecRefQuantity_LTR.Field(Index_L);
                        FieldRef_LFR.Value(FashionSetup_LT."Symb. Invalid Variants Matrix");
                        HasChanged_L := true;
                    end;
                    // ...BEDAV THK 29.12.15
                end;
            end;

        if DefaultItemHasNoItemVariant(MatrixBuffer_PT."Item No.") then begin
            PurchaseLine_LT.CalcSums(Quantity);
            if PurchaseLine_LT.Quantity <> 0 then begin
                FieldRef_LFR := RecRefQuantity_LTR.Field(MatrixBuffer_PT.FieldNo("Field 1"));
                FieldRef_LFR.Value(Format(PurchaseLine_LT.Quantity));
                HasChanged_L := true;
            end;
        end;

        if MatrixBuffer_PT."Lot Code" <> '' then begin
            PurchaseLine_LT.SetRange("Variant Code");
            PurchaseLine_LT.SetRange("BET FN Colour", MatrixBuffer_PT.Colour);
            if PurchaseLine_LT.FindFirst() then begin
                FieldRef_LFR := RecRefQuantity_LTR.Field(MatrixBuffer_PT.FieldNo("Lot Quantity"));
                FieldRef_LFR.Value := PurchaseLine_LT."BET FN Lot Quantity";
                HasChanged_L := true;
            end;
        end;

        RecRefQuantity_LTR.SetTable(MatrixBuffer_PT); // BEDAV THK 29.12.15
        if HasChanged_L then
            RecRefQuantity_LTR.Modify();
    end;

    [Scope('OnPrem')]
    procedure SetBaseQuantitiesFromPurchaseLine(var MatrixBuffer_PT: Record "BET FN Matrix Buffer"; Item_PT: Record Item; RecRefCurrentSize_PTR: RecordRef)
    var
        PurchaseLine_LT: Record "Purchase Line";
        ItemVariant_LT: Record "Item Variant";
        RecRefQuantity_LTR: RecordRef;
        FieldRef_LFR: FieldRef;
        Index_L: Integer;
        HasChanged_L: Boolean;
        QtyperLot_L: Decimal;
        AmountPerLot_L: Decimal;
    begin
        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetCurrentKey("Document No.", Type, "No.", "Variant Code", "Location Code", "Expected Receipt Date", "Direct Unit Cost", "Line Discount %", "BET FN Lot Code");
        PurchaseLine_LT.SetRange("Document Type", MatrixBuffer_PT."Source Subtype");
        PurchaseLine_LT.SetRange("Document No.", MatrixBuffer_PT."Source No.");
        PurchaseLine_LT.SetRange(Type, PurchaseLine_LT.Type::Item);
        PurchaseLine_LT.SetRange("No.", MatrixBuffer_PT."Item No.");
        PurchaseLine_LT.SetRange("Location Code", MatrixBuffer_PT."Location Code");
        PurchaseLine_LT.SetRange("Expected Receipt Date", MatrixBuffer_PT."Delivery Date");
        PurchaseLine_LT.SetRange("BET FN Lot Code", MatrixBuffer_PT."Lot Code");

        RecRefQuantity_LTR.GetTable(MatrixBuffer_PT);
        //FN ROP 12.06.18...
        for Index_L := MatrixBuffer_PT.FieldNo("Field 1") to MatrixBuffer_PT.FieldNo("Field 40") do
            //FOR Index_L := MatrixBuffer_PT.FieldNo("Field 1") TO MatrixBuffer_PT.FieldNo("Field 20") do begin
            // ...FN ROP 12.06.18
            if RecRefCurrentSize_PTR.FieldExist(Index_L) then begin
                if Item_PT."BET FN Identification Nos Type" = Item_PT."BET FN Identification Nos Type"::Default then begin
                    ItemVariant_LT.Reset();
                    ItemVariant_LT.SetCurrentKey("Item No.", Code);
                    ItemVariant_LT.SetRange("Item No.", MatrixBuffer_PT."Item No.");
                    ItemVariant_LT.SetRange(Code, Format(RecRefCurrentSize_PTR.Field(Index_L)));
                end else begin
                    ItemVariant_LT.Reset();
                    ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Colour");
                    ItemVariant_LT.SetRange("Item No.", MatrixBuffer_PT."Item No.");
                    ItemVariant_LT.SetRange("BET FN Colour", MatrixBuffer_PT.Colour);
                    ItemVariant_LT.SetRange("BET FN Size Run", MatrixBuffer_PT."Size Run");
                    ItemVariant_LT.SetRange("BET FN Size", Format(RecRefCurrentSize_PTR.Field(Index_L)));
                end;

                if ItemVariant_LT.FindFirst() then begin
                    PurchaseLine_LT.SetRange("Variant Code", ItemVariant_LT.Code);
                    PurchaseLine_LT.CalcSums("BET FN Lot Quantity Base", PurchaseLine_LT."Direct Unit Cost");
                    if PurchaseLine_LT."BET FN Lot Quantity Base" <> 0 then begin
                        FieldRef_LFR := RecRefQuantity_LTR.Field(Index_L);
                        FieldRef_LFR.Value(Format(PurchaseLine_LT."BET FN Lot Quantity Base"));

                        QtyperLot_L := QtyperLot_L + PurchaseLine_LT."BET FN Lot Quantity Base";
                        FieldRef_LFR := RecRefQuantity_LTR.Field(MatrixBuffer_PT.FieldNo(MatrixBuffer_PT."Quantity Total"));
                        FieldRef_LFR.Value(Format(QtyperLot_L));

                        AmountPerLot_L := PurchaseLine_LT."Direct Unit Cost" * PurchaseLine_LT."BET FN Lot Quantity Base";
                        FieldRef_LFR := RecRefQuantity_LTR.Field(MatrixBuffer_PT.FieldNo(MatrixBuffer_PT."Amount Total"));
                        FieldRef_LFR.Value(Format(AmountPerLot_L));

                        HasChanged_L := true;
                    end;
                end;
            end;

        if DefaultItemHasNoItemVariant(MatrixBuffer_PT."Item No.") then begin
            PurchaseLine_LT.CalcSums("BET FN Lot Quantity Base");
            if PurchaseLine_LT."BET FN Lot Quantity Base" <> 0 then begin
                FieldRef_LFR := RecRefQuantity_LTR.Field(MatrixBuffer_PT.FieldNo("Field 1"));
                FieldRef_LFR.Value(Format(PurchaseLine_LT."BET FN Lot Quantity Base"));
                HasChanged_L := true;
            end;
        end;

        RecRefQuantity_LTR.SetTable(MatrixBuffer_PT); // BEDAV THK 29.12.15
        if HasChanged_L then
            RecRefQuantity_LTR.Modify();
    end;

    [Scope('OnPrem')]
    procedure DisbandMatrixIntoPurchaseLine(var MatrixBuffer_PT: Record "BET FN Matrix Buffer"; PurchaseLine_PT: Record "Purchase Line")
    var
        PurchaseLine_LT: Record "Purchase Line";
        TempMatrixBuffer_LTT: Record "BET FN Matrix Buffer" temporary;
        FashionSetup_LT: Record "BET FN Fashion Setup";
        Vendor_LT: Record Vendor;
        AvailCalcMgt_LC: Codeunit "BET FN Availability Calc Mgt";
        CreateVariants_LC: Codeunit "BET FN Create Vrnts And More";
        RecRefSize_LTR: RecordRef;
        RecRefQuantity_LTR: RecordRef;
        Index_L: Integer;
        DecimalBuffer_L: Decimal;
        VariantCode_L: Code[10];
    begin
        if PurchaseLine_LT.Get(PurchaseLine_PT."Document Type", PurchaseLine_PT."Document No.", PurchaseLine_PT."Line No.") and
         (not DefaultItemHasNoItemVariant(PurchaseLine_LT."No.")) and (PurchaseLine_LT."Variant Code" = '') then
            PurchaseLine_LT.Delete(true);

        Vendor_LT.Get(PurchaseLine_PT."Buy-from Vendor No.");

        CopyMatrixBufferTemp(MatrixBuffer_PT, TempMatrixBuffer_LTT);

        MatrixBuffer_PT.Reset();
        MatrixBuffer_PT.SetRange("Line Type", MatrixBuffer_PT."Line Type"::Quantity);
        MatrixBuffer_PT.SetRange("Line Modified", true);
        if MatrixBuffer_PT.Find('-') then begin
            Clear(DialogMgt_GC);
            DialogMgt_GC.OpenDialog(MatrixBuffer_PT.Count(), DisbandMatrixLbl);

            FashionSetup_LT.Get();

            repeat
                MatrixBuffer_PT.TestField(Colour);
                MatrixBuffer_PT.TestField("Description 2");

                CheckColoursToCreate(PurchaseLine_PT, MatrixBuffer_PT);

                if MatrixBuffer_PT."Lot Code" <> '' then begin
                    SaveLotHeader(MatrixBuffer_PT, TempMatrixBuffer_LTT);
                    TempMatrixBuffer_LTT.Reset();
                end;

                if MatrixBuffer_PT."Lot Code" = '' then begin
                    TempMatrixBuffer_LTT.Get(MatrixBuffer_PT."Entry No. Size");
                    RecRefSize_LTR.GetTable(TempMatrixBuffer_LTT);
                    RecRefQuantity_LTR.GetTable(MatrixBuffer_PT);
                    //FN ROP 12.06.18...
                    for Index_L := MatrixBuffer_PT.FieldNo("Field 1") to MatrixBuffer_PT.FieldNo("Field 40") do
                        //FOR Index_L := MatrixBuffer_PT.FieldNo("Field 1") TO MatrixBuffer_PT.FieldNo("Field 20") do begin
                        // ...FN ROP 12.06.18

                        if RecRefQuantity_LTR.FieldExist(Index_L) then begin
                            if not Evaluate(DecimalBuffer_L, Format(RecRefQuantity_LTR.Field(Index_L))) then
                                DecimalBuffer_L := 0;

                            VariantCode_L := AvailCalcMgt_LC.GetVariantCode(MatrixBuffer_PT."Item No.", MatrixBuffer_PT.Colour,
                              MatrixBuffer_PT."Size Run", Format(RecRefSize_LTR.Field(Index_L)));

                            if (VariantCode_L = '') and not Vendor_LT."BET FN Purch Only Allowd Vrnts" and (DecimalBuffer_L <> 0) and
                             (not DefaultItemHasNoItemVariant(MatrixBuffer_PT."Item No.")) then
                                VariantCode_L := CreateVariants_LC.CreateNewVariant(MatrixBuffer_PT."Item No.", MatrixBuffer_PT.Colour,
                                  MatrixBuffer_PT."Size Run", Format(RecRefSize_LTR.Field(Index_L)));

                            if (VariantCode_L <> '') or
                             (DefaultItemHasNoItemVariant(MatrixBuffer_PT."Item No.") and (Index_L = MatrixBuffer_PT.FieldNo("Field 1"))) then
                                CreateOrModifyPurchaseLine(MatrixBuffer_PT, VariantCode_L, DecimalBuffer_L);
                        end;
                end else
                    CreateOrModifyPurchaseLine(MatrixBuffer_PT, '', MatrixBuffer_PT."Lot Quantity");

                DialogMgt_GC.UpdateDialog(1);
            until MatrixBuffer_PT.Next() = 0;

            DialogMgt_GC.CloseDialog();

            MatrixBuffer_PT.FindSet(true, false);
            repeat
                PurchaseLine_LT.Reset();
                PurchaseLine_LT.SetRange("Document Type", MatrixBuffer_PT."Source Subtype");
                PurchaseLine_LT.SetRange("Document No.", MatrixBuffer_PT."Source No.");
                PurchaseLine_LT.SetRange(Type, PurchaseLine_LT.Type::Item);
                PurchaseLine_LT.SetRange("No.", MatrixBuffer_PT."Item No.");
                PurchaseLine_LT.SetRange("BET FN Size Run", MatrixBuffer_PT."Size Run");
                PurchaseLine_LT.SetRange("BET FN Colour", MatrixBuffer_PT.Colour);
                PurchaseLine_LT.SetRange("BET FN Lot Code", MatrixBuffer_PT."Lot Code");
                if PurchaseLine_LT.FindSet(true, true) then
                    repeat
                        TempMatrixBuffer_LTT.Reset();
                        TempMatrixBuffer_LTT.SetRange("Item No.", PurchaseLine_LT."No.");
                        TempMatrixBuffer_LTT.SetRange(Colour, PurchaseLine_LT."BET FN Colour");
                        TempMatrixBuffer_LTT.SetRange("Size Run", PurchaseLine_LT."BET FN Size Run");
                        if TempMatrixBuffer_LTT.Price <> 0 then
                            TempMatrixBuffer_LTT.SetRange(Price, PurchaseLine_LT."Direct Unit Cost");
                        if TempMatrixBuffer_LTT."Discount %" <> 0 then
                            TempMatrixBuffer_LTT.SetRange("Discount %", PurchaseLine_LT."Line Discount %");
                        TempMatrixBuffer_LTT.SetRange("Delivery Date", PurchaseLine_LT."Expected Receipt Date");
                        TempMatrixBuffer_LTT.SetRange("Location Code", PurchaseLine_LT."Location Code");
                        TempMatrixBuffer_LTT.SetRange("Line Type", TempMatrixBuffer_LTT."Line Type"::Quantity);
                        if TempMatrixBuffer_LTT.IsEmpty() then
                            PurchaseLine_LT.Delete(true);
                    until PurchaseLine_LT.Next() = 0;

                MatrixBuffer_PT."Line Modified" := false;
                MatrixBuffer_PT.Modify();
            until MatrixBuffer_PT.Next() = 0;
        end;
        UpdateColoursToPurchLine(TempColourEntryBuffer_GTT, PurchaseLine_PT);

        MatrixBuffer_PT.Reset();
    end;

    [Scope('OnPrem')]
    procedure CreateOrModifyPurchaseLine(MatrixBuffer_PT: Record "BET FN Matrix Buffer"; VariantCode_P: Code[10]; Quantity_P: Decimal)
    var
        PurchaseLine_LT: Record "Purchase Line";
        PurchaseLineCheck_LT: Record "Purchase Line";
        PurchaseLineFunctions_LC: Codeunit "BET FN Purchase Line Functions";
        ModifyLine_L: Boolean;
        SaveDiscount_P: Decimal;
        SaveGrossSalesPrice_L: Decimal;
        SavePrice_P: Decimal;
        NextLineNo_L: Integer;
        MustNotBeLessThanErr: Label 'must not be less than %1', Comment = '%1';
    begin
        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document Type", MatrixBuffer_PT."Source Subtype");
        PurchaseLine_LT.SetRange("Document No.", MatrixBuffer_PT."Source No.");
        PurchaseLine_LT.SetRange(Type, PurchaseLine_LT.Type::Item);
        PurchaseLine_LT.SetRange("No.", MatrixBuffer_PT."Item No.");
        if (MatrixBuffer_PT.Price <> 0) then
            PurchaseLine_LT.SetRange("Direct Unit Cost", MatrixBuffer_PT.Price);
        if (MatrixBuffer_PT."Discount %" <> 0) then
            PurchaseLine_LT.SetRange("Line Discount %", MatrixBuffer_PT."Discount %");
        PurchaseLine_LT.SetRange("Expected Receipt Date", MatrixBuffer_PT."Delivery Date");
        PurchaseLine_LT.SetRange("Location Code", MatrixBuffer_PT."Location Code");
        PurchaseLine_LT.SetRange("BET FN Lot Code", MatrixBuffer_PT."Lot Code");
        if MatrixBuffer_PT."Lot Code" = '' then
            PurchaseLine_LT.SetRange("Variant Code", VariantCode_P)
        else
            PurchaseLine_LT.SetRange("BET FN Colour", MatrixBuffer_PT.Colour);

        PurchaseLine_LT.LockTable();

        if Quantity_P = 0 then
            PurchaseLine_LT.DeleteAll(true)
        else
            if not PurchaseLine_LT.IsEmpty() then begin
                PurchaseLine_LT.SetFilter("Quantity Received", '<>%1', 0);
                if PurchaseLine_LT.FindSet(true, false) then begin
                    repeat
                        ModifyLine_L := false;

                        SavePrice_P := PurchaseLine_LT."Direct Unit Cost";
                        SaveDiscount_P := PurchaseLine_LT."Line Discount %";
                        // SaveCustoms_L := PurchaseLine_LT."Customs Surcharge %";
                        // SaveFreight_L := PurchaseLine_LT."Freight Surcharge %";
                        // SaveAgency_L := PurchaseLine_LT."Agency Surcharge %";
                        SaveGrossSalesPrice_L := PurchaseLine_LT."BET FN Gross Sales Price LCY";

                        if MatrixBuffer_PT."Lot Code" = '' then begin
                            PurchaseLineCheck_LT.Copy(PurchaseLine_LT);
                            if PurchaseLineCheck_LT.Next() = 0 then begin
                                if Quantity_P <> PurchaseLine_LT.Quantity then begin
                                    PurchaseLine_LT.Validate(Quantity, Quantity_P);
                                    ModifyLine_L := true;
                                end;
                            end else
                                if Quantity_P > PurchaseLine_LT."Quantity Received" then begin
                                    if PurchaseLine_LT."Quantity Received" <> PurchaseLine_LT.Quantity then begin
                                        PurchaseLine_LT.Validate(Quantity, PurchaseLine_LT."Quantity Received");
                                        ModifyLine_L := true;
                                    end;
                                    Quantity_P := Quantity_P - PurchaseLine_LT."Quantity Received";
                                end else
                                    PurchaseLine_LT.FieldError(Quantity, StrSubstNo(MustNotBeLessThanErr, PurchaseLine_LT.FieldCaption("Quantity Received")));
                        end else begin
                            PurchaseLineCheck_LT.Copy(PurchaseLine_LT);
                            if PurchaseLineCheck_LT.Next() = 0 then begin
                                if Quantity_P <> PurchaseLine_LT."BET FN Lot Quantity" then begin
                                    PurchaseLine_LT.Validate("BET FN Lot Quantity", Quantity_P);
                                    // beterna CLI 06.08.19...
                                    // PurchaseLine_LT.UpdateLotQuantity_FN(PurchaseLine_LT);
                                    PurchaseLineFunctions_LC.UpdateLotQuantity_FN(PurchaseLine_LT);
                                    // ...beterna CLI 06.08.19
                                    ModifyLine_L := true;
                                end;
                            end else
                                if (Quantity_P * PurchaseLine_LT."BET FN Lot Quantity Base") > PurchaseLine_LT."Quantity Received" then begin
                                    if PurchaseLine_LT."Quantity Received" <> PurchaseLine_LT.Quantity then begin
                                        PurchaseLine_LT.Validate("BET FN Lot Quantity", PurchaseLine_LT."Quantity Received" / PurchaseLine_LT."BET FN Lot Quantity Base");
                                        // beterna CLI 06.08.19...
                                        // PurchaseLine_LT.UpdateLotQuantity_FN(PurchaseLine_LT);
                                        PurchaseLineFunctions_LC.UpdateLotQuantity_FN(PurchaseLine_LT);
                                        // ...beterna CLI 06.08.19
                                        ModifyLine_L := true;
                                    end;
                                    Quantity_P := Quantity_P - (PurchaseLine_LT."Quantity Received" / PurchaseLine_LT."BET FN Lot Quantity Base");
                                end else
                                    PurchaseLine_LT.FieldError("BET FN Lot Quantity", StrSubstNo(MustNotBeLessThanErr, PurchaseLine_LT."Quantity Received" /
                                                                                                   PurchaseLine_LT."BET FN Lot Quantity Base"));
                            Quantity_P := 0;
                        end;


                        if SavePrice_P <> PurchaseLine_LT."Direct Unit Cost" then begin
                            PurchaseLine_LT.Validate("Direct Unit Cost", SavePrice_P);
                            ModifyLine_L := true;
                        end;

                        if SaveDiscount_P <> PurchaseLine_LT."Line Discount %" then begin
                            PurchaseLine_LT.Validate("Line Discount %", SaveDiscount_P);
                            ModifyLine_L := true;
                        end;

                        // IF SaveCustoms_L <> PurchaseLine_LT."Customs Surcharge %" then begin
                        // PurchaseLine_LT.Validate("Customs Surcharge %",SaveCustoms_L);
                        // ModifyLine_L := TRUE;
                        // end;

                        // IF SaveFreight_L <> PurchaseLine_LT."Freight Surcharge %" then begin
                        // PurchaseLine_LT.Validate("Freight Surcharge %",SaveFreight_L);
                        // ModifyLine_L := TRUE;
                        // end;

                        // IF SaveAgency_L <> PurchaseLine_LT."Agency Surcharge %" then begin
                        // PurchaseLine_LT.Validate("Agency Surcharge %",SaveAgency_L);
                        // ModifyLine_L := TRUE;
                        // end;

                        if SaveGrossSalesPrice_L <> PurchaseLine_LT."BET FN Gross Sales Price LCY" then begin
                            PurchaseLine_LT.Validate("BET FN Gross Sales Price LCY", SaveGrossSalesPrice_L);
                            ModifyLine_L := true;
                        end;


                        if ModifyLine_L then begin
                            // beterna CLI 07.08.19...
                            // PurchaseLine_LT.SetNOSInHeader_FN(PurchaseLine_LT);
                            PurchaseLineFunctions_LC.SetNOSInHeader_FN(PurchaseLine_LT);
                            // ...beterna CLI 07.08.19
                            PurchaseLine_LT.Modify();
                        end;
                    until (Quantity_P = 0) or (PurchaseLine_LT.Next() = 0);

                    PurchaseLine_LT.SetRange("Quantity Received", 0);
                    PurchaseLine_LT.DeleteAll(true);
                end else begin
                    PurchaseLine_LT.SetRange("Quantity Received");
                    PurchaseLine_LT.LockTable();
                    PurchaseLine_LT.FindFirst();

                    SavePrice_P := PurchaseLine_LT."Direct Unit Cost";
                    SaveDiscount_P := PurchaseLine_LT."Line Discount %";
                    // SaveCustoms_L := PurchaseLine_LT."Customs Surcharge %";
                    // SaveFreight_L := PurchaseLine_LT."Freight Surcharge %";
                    // SaveAgency_L := PurchaseLine_LT."Agency Surcharge %";
                    SaveGrossSalesPrice_L := PurchaseLine_LT."BET FN Gross Sales Price LCY";
                    if MatrixBuffer_PT."Lot Code" = '' then begin
                        if Quantity_P <> PurchaseLine_LT.Quantity then begin
                            PurchaseLine_LT.Validate(Quantity, Quantity_P);
                            ModifyLine_L := true;
                        end;
                    end else
                        if Quantity_P <> PurchaseLine_LT."BET FN Lot Quantity" then begin
                            PurchaseLine_LT.Validate("BET FN Lot Quantity", Quantity_P);
                            // beterna CLI 06.08.19...
                            // PurchaseLine_LT.UpdateLotQuantity_FN(PurchaseLine_LT);
                            PurchaseLineFunctions_LC.UpdateLotQuantity_FN(PurchaseLine_LT);
                            // ...beterna CLI 06.08.19
                            ModifyLine_L := true;
                        end;

                    if SavePrice_P <> PurchaseLine_LT."Direct Unit Cost" then begin
                        PurchaseLine_LT.Validate("Direct Unit Cost", SavePrice_P);
                        ModifyLine_L := true;
                    end;

                    if SaveDiscount_P <> PurchaseLine_LT."Line Discount %" then begin
                        PurchaseLine_LT.Validate("Line Discount %", SaveDiscount_P);
                        ModifyLine_L := true;
                    end;

                    // IF SaveCustoms_L <> PurchaseLine_LT."Customs Surcharge %" then begin
                    // PurchaseLine_LT.Validate("Customs Surcharge %",SaveCustoms_L);
                    // ModifyLine_L := TRUE;
                    // end;

                    // IF SaveFreight_L <> PurchaseLine_LT."Freight Surcharge %" then begin
                    // PurchaseLine_LT.Validate("Freight Surcharge %",SaveFreight_L);
                    // ModifyLine_L := TRUE;
                    // end;

                    // IF SaveAgency_L <> PurchaseLine_LT."Agency Surcharge %" then begin
                    // PurchaseLine_LT.Validate("Agency Surcharge %",SaveAgency_L);
                    // ModifyLine_L := TRUE;
                    // end;

                    if SaveGrossSalesPrice_L <> PurchaseLine_LT."BET FN Gross Sales Price LCY" then begin
                        PurchaseLine_LT.Validate("BET FN Gross Sales Price LCY", SaveGrossSalesPrice_L);
                        ModifyLine_L := true;
                    end;

                    if ModifyLine_L then begin
                        // beterna CLI 07.08.19...
                        // PurchaseLine_LT.SetNOSInHeader_FN(PurchaseLine_LT);
                        PurchaseLineFunctions_LC.SetNOSInHeader_FN(PurchaseLine_LT);
                        // ...beterna CLI 07.08.19
                        PurchaseLine_LT.Modify();
                    end;

                    if MatrixBuffer_PT."Lot Code" = '' then begin
                        PurchaseLine_LT.SetFilter("Line No.", '<>%1', PurchaseLine_LT."Line No.");
                        PurchaseLine_LT.DeleteAll(true);
                    end;
                end;
            end else begin
                PurchaseLine_LT.Reset();
                PurchaseLine_LT.SetRange("Document Type", MatrixBuffer_PT."Source Subtype");
                PurchaseLine_LT.SetRange("Document No.", MatrixBuffer_PT."Source No.");
                if PurchaseLine_LT.FindLast() then
                    NextLineNo_L := PurchaseLine_LT."Line No." + 10000
                else
                    NextLineNo_L := 10000;

                PurchaseLine_LT.Init();
                PurchaseLine_LT."Document Type" := "Purchase Document Type".FromInteger(MatrixBuffer_PT."Source Subtype");
                PurchaseLine_LT."Document No." := MatrixBuffer_PT."Source No.";
                PurchaseLine_LT."Line No." := NextLineNo_L;
                PurchaseLine_LT.Insert(true);
                PurchaseLine_LT.Validate(Type, PurchaseLine_LT.Type::Item);
                PurchaseLine_LT.Validate("No.", MatrixBuffer_PT."Item No.");
                if MatrixBuffer_PT."Lot Code" = '' then begin
                    PurchaseLine_LT.Validate("Variant Code", VariantCode_P);
                    PurchaseLine_LT."BET FN Vendor Colour Code" := MatrixBuffer_PT."Vendor Colour Code";               // BEDAV THK 30.12.15
                    PurchaseLine_LT."BET FN Vendor Colour Desc" := MatrixBuffer_PT."Vendor Colour Description"; // BEDAV THK 30.12.15
                    MatrixBuffer_PT.CalcFields("Statistic Colour Code");  // beterna CLI 11.10.19 #1349
                    PurchaseLine_LT."BET FN Statistic Colour Code" := MatrixBuffer_PT."Statistic Colour Code";   //beterna MTH 15.02.17
                    PurchaseLine_LT.Validate(Quantity, Quantity_P);
                end else begin
                    PurchaseLine_LT.Validate("BET FN Lot Code", MatrixBuffer_PT."Lot Code");
                    //PurchaseLine_LT.Modify();
                    PurchaseLine_LT.Validate("BET FN Lot Quantity", Quantity_P);
                    // beterna CLI 06.08.19...
                    // PurchaseLine_LT.UpdateLotQuantity_FN(PurchaseLine_LT);
                    PurchaseLineFunctions_LC.UpdateLotQuantity_FN(PurchaseLine_LT);
                    // ...beterna CLI 06.08.19
                end;
                PurchaseLine_LT.Validate("Location Code", MatrixBuffer_PT."Location Code");
                PurchaseLine_LT.Validate("Expected Receipt Date", MatrixBuffer_PT."Delivery Date");
                // beterna CLI 07.08.19...
                // PurchaseLine_LT.SetNOSInHeader_FN(PurchaseLine_LT);
                PurchaseLineFunctions_LC.SetNOSInHeader_FN(PurchaseLine_LT);
                // ...beterna CLI 07.08.19
                PurchaseLine_LT.Modify();
            end;
    end;

    [Scope('OnPrem')]
    procedure SetUpNewPurchMatrixLine(var NewMatrixBuffer_PT: Record "BET FN Matrix Buffer"; LastMatrixBuffer_PT: Record "BET FN Matrix Buffer"; var MatrixBuffer_PT: Record "BET FN Matrix Buffer"; ActiveFieldNo_P: Integer)
    var
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        PurchaseHeader_LT: Record "Purchase Header";
        Item_LT: Record Item;
        TempColourEntryBuffer_LTT: Record "BET FN Colour Entry Buffer" temporary;
        RecRef_LTR: RecordRef;
        RecRefCurrentSize_LTR: RecordRef;
        xSizeRunGroup_L: Code[10];
        NextEntryNo_L: Integer;
        CurrentEntryNoSize_L: Integer;
        NewMatrix_L: Boolean;
        TotalPerColour_L: Boolean;
        CreateMatrixLine_L: Boolean;
        SingleSizeFound_L: Boolean;
        MatrixLineCreated_L: Boolean;
    begin
        //BEDAV THK 15.12.15 - überarbeitet
        //BEDAV FD 29.04.16 LastColourCode_L Code10 -> Code35
        TempColourEntryBuffer_GTT.Reset();
        if TempColourEntryBuffer_GTT.IsEmpty() then
            exit;

        MatrixBuffer_PT.Reset();
        MatrixBuffer_PT.SetRange("Item No.", PurchLine_GT."No.");
        MatrixBuffer_PT.SetRange("Line Type", MatrixBuffer_PT."Line Type"::Quantity);
        NewMatrix_L := MatrixBuffer_PT.IsEmpty();

        MatrixBuffer_PT.SetRange("Lot Code", '');
        SingleSizeFound_L := not MatrixBuffer_PT.IsEmpty();

        //Überschrift
        Clear(NextEntryNo_L);
        if not SingleSizeFound_L then begin
            if NewMatrix_L then
                NextEntryNo_L += 10000
            else
                NextEntryNo_L += 10;

            CreatePurchMatrixLine(MatrixBuffer_PT, NextEntryNo_L, PurchLine_GT, MatrixBuffer_PT."Line Type"::Space,
                                  0, '', '', TempColourEntryBuffer_LTT, '', false, 0, SingleQuantitiesLbl)
        end;

        Item_LT.Get(PurchLine_GT."No.");
        PurchaseHeader_LT.Get(PurchLine_GT."Document Type", PurchLine_GT."Document No.");
        SizeRunsAssigned_LT.Reset();
        SizeRunsAssigned_LT.SetCurrentKey("Item No.", "Size Run Group Sequence");
        SizeRunsAssigned_LT.SetRange("Item No.", PurchLine_GT."No.");
        TotalPerColour_L := SizeRunsAssigned_LT.Find('-') and (SizeRunsAssigned_LT.Next() <> 0);

        //Farben
        TempColourEntryBuffer_GTT.FindSet();
        repeat
            if TotalPerColour_L then
                Clear(xSizeRunGroup_L);

            CreateMatrixLine_L := true;
            if not NewMatrix_L and SingleSizeFound_L then begin
                MatrixBuffer_PT.Reset();
                MatrixBuffer_PT.SetRange("Item No.", PurchLine_GT."No.");
                if not TotalPerColour_L then
                    MatrixBuffer_PT.SetRange("Line Type", MatrixBuffer_PT."Line Type"::Quantity);
                MatrixBuffer_PT.SetRange("Lot Code", '');
                if MatrixBuffer_PT.FindLast() then
                    NextEntryNo_L := MatrixBuffer_PT."Entry No." + 1
                else
                    NextEntryNo_L := 1;

                MatrixBuffer_PT.Reset();
                MatrixBuffer_PT.SetRange("Item No.", PurchLine_GT."No.");
                MatrixBuffer_PT.SetRange("Line Type", MatrixBuffer_PT."Line Type"::Quantity);
                MatrixBuffer_PT.SetRange(Colour, TempColourEntryBuffer_GTT."Colour Code");
                MatrixBuffer_PT.SetRange("Delivery Date", PurchaseHeader_LT."Expected Receipt Date");
                MatrixBuffer_PT.SetRange("Location Code", PurchaseHeader_LT."Location Code");
                MatrixBuffer_PT.SetRange("Lot Code", '');
                CreateMatrixLine_L := MatrixBuffer_PT.IsEmpty();
            end;

            if CreateMatrixLine_L then begin
                //Größengänge
                SizeRunsAssigned_LT.Reset();
                SizeRunsAssigned_LT.SetCurrentKey("Item No.", "Size Run Group Sequence");
                SizeRunsAssigned_LT.SetRange("Item No.", PurchLine_GT."No.");
                if SizeRunsAssigned_LT.FindSet() then
                    repeat
                        SizeRunsAssigned_LT.CalcFields("Size Run Group");

                        //Größenzeile
                        if (xSizeRunGroup_L <> SizeRunsAssigned_LT."Size Run Group")
                           or (SizeRunsAssigned_LT."Size Run Group" = '') //BEDAV THK 14.12.15
                        then begin
                            MatrixBuffer_PT.Reset();
                            MatrixBuffer_PT.SetRange("Item No.", PurchLine_GT."No.");
                            MatrixBuffer_PT.SetRange("Size Run", SizeRunsAssigned_LT."Size Run");
                            MatrixBuffer_PT.SetRange("Line Type", MatrixBuffer_PT."Line Type"::Size);
                            MatrixBuffer_PT.SetRange("Lot Code", '');
                            if not MatrixBuffer_PT.FindLast() or TotalPerColour_L then begin
                                if NewMatrix_L then
                                    NextEntryNo_L += 10000
                                else
                                    if SingleSizeFound_L then
                                        NextEntryNo_L += 1
                                    else
                                        NextEntryNo_L += 10;

                                CreatePurchMatrixLine(MatrixBuffer_PT,
                                                      NextEntryNo_L,
                                                      PurchLine_GT,
                                                      MatrixBuffer_PT."Line Type"::Size,
                                                      0,
                                                      SizeRunsAssigned_LT."Size Run",
                                                      SizeRunsAssigned_LT."Size Run Group",
                                                      TempColourEntryBuffer_GTT,
                                                      '',
                                                      false,
                                                      NextEntryNo_L,
                                                      '');
                            end;

                            CurrentEntryNoSize_L := MatrixBuffer_PT."Entry No.";

                            RecRef_LTR.GetTable(MatrixBuffer_PT);
                            SetSizes(RecRef_LTR, Item_LT);
                            RecRefCurrentSize_LTR := RecRef_LTR;
                        end;

                        //Mengenzeile
                        MatrixBuffer_PT.Reset();
                        MatrixBuffer_PT.SetRange("Item No.", PurchLine_GT."No.");
                        MatrixBuffer_PT.SetRange("Size Run Group", SizeRunsAssigned_LT."Size Run Group");
                        MatrixBuffer_PT.SetRange("Line Type", MatrixBuffer_PT."Line Type"::Quantity);
                        MatrixBuffer_PT.SetRange("Delivery Date", PurchaseHeader_LT."Expected Receipt Date");
                        MatrixBuffer_PT.SetRange("Location Code", PurchaseHeader_LT."Location Code");
                        MatrixBuffer_PT.SetRange("Lot Code", '');
                        if MatrixBuffer_PT.FindLast() then begin
                            NextEntryNo_L := MatrixBuffer_PT."Entry No." + 1;
                            CurrentEntryNoSize_L := MatrixBuffer_PT."Entry No. Size";
                        end;
                        MatrixBuffer_PT.SetRange(Colour, TempColourEntryBuffer_GTT."Colour Code");
                        MatrixBuffer_PT.SetRange("Size Run", SizeRunsAssigned_LT."Size Run");

                        if MatrixBuffer_PT.IsEmpty() then begin
                            if NewMatrix_L then
                                NextEntryNo_L += 1
                            else
                                if SingleSizeFound_L then
                                    NextEntryNo_L += 10
                                else
                                    NextEntryNo_L += 100;

                            CreatePurchMatrixLine(MatrixBuffer_PT,
                                                  NextEntryNo_L,
                                                  PurchLine_GT,
                                                  MatrixBuffer_PT."Line Type"::Quantity,
                                                  0,
                                                  SizeRunsAssigned_LT."Size Run",
                                                  SizeRunsAssigned_LT."Size Run Group",
                                                  TempColourEntryBuffer_GTT,
                                                  '',
                                                  false,
                                                  CurrentEntryNoSize_L,
                                                  TempColourEntryBuffer_GTT."Colour Description");
                        end;

                        xSizeRunGroup_L := SizeRunsAssigned_LT."Size Run Group";
                        MatrixLineCreated_L := true;
                    until SizeRunsAssigned_LT.Next() = 0;
            end;
        until TempColourEntryBuffer_GTT.Next() = 0;

        if MatrixLineCreated_L then begin
            if NewMatrix_L then
                NextEntryNo_L := NextEntryNo_L + 10000
            else
                NextEntryNo_L := NextEntryNo_L + 100;

            CreatePurchMatrixLine(MatrixBuffer_PT, NextEntryNo_L, PurchLine_GT, MatrixBuffer_PT."Line Type"::Total,
                                  0, '', '', TempColourEntryBuffer_LTT, '', false, CurrentEntryNoSize_L, '');

            if NewMatrix_L then
                NextEntryNo_L := NextEntryNo_L + 10000
            else
                NextEntryNo_L := NextEntryNo_L + 100;

            CreatePurchMatrixLine(MatrixBuffer_PT, NextEntryNo_L, PurchLine_GT, MatrixBuffer_PT."Line Type"::Space,
                                  0, '', '', TempColourEntryBuffer_LTT, '', false, CurrentEntryNoSize_L, '');

        end;

        CheckMatrixBuffer(MatrixBuffer_PT);
    end;

    [Scope('OnPrem')]
    procedure CheckIfColourIsToCreate(var MatrixBuffer_PT: Record "BET FN Matrix Buffer")
    var
        VendorColours_LT: Record "BET FN Vendor Colour";
        PurchaseHeader_LT: Record "Purchase Header";
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
    begin
        if MatrixBuffer_PT.Colour = '' then
            exit;

        PurchaseHeader_LT.Get(MatrixBuffer_PT."Source Subtype", MatrixBuffer_PT."Source No.");

        if VendorColours_LT.Get(PurchaseHeader_LT."Buy-from Vendor No.", MatrixBuffer_PT.Colour) then
            if not ColoursAssigned_LT.Get(MatrixBuffer_PT."Item No.", MatrixBuffer_PT.Colour) then begin
                ColoursAssigned_LT.Init();
                ColoursAssigned_LT."Item No." := MatrixBuffer_PT."Item No.";
                ColoursAssigned_LT."Colour Code" := MatrixBuffer_PT.Colour;
                ColoursAssigned_LT.Insert();
            end else begin
                if ColoursAssigned_LT."Statistic Colour Code" = '' then begin  // BEDAV USC 16.10.15
                    MatrixBuffer_PT.CalcFields("Statistic Colour Code");  // beterna CLI 11.10.19 #1349
                    ColoursAssigned_LT.Validate("Statistic Colour Code", MatrixBuffer_PT."Statistic Colour Code");  // BEDAV USC 16.10.15
                end;  // beterna CLI 11.10.19 #1349
                ColoursAssigned_LT.Modify();
            end;
    end;

    [Scope('OnPrem')]
    procedure LookupVendorColours(var MatrixBuffer_PT: Record "BET FN Matrix Buffer")
    var
        VendorColours_LT: Record "BET FN Vendor Colour";
        PurchaseHeader_LT: Record "Purchase Header";
    begin
        PurchaseHeader_LT.Get(MatrixBuffer_PT."Source Subtype", MatrixBuffer_PT."Source No.");
        VendorColours_LT.Reset();
        VendorColours_LT.SetRange("Vendor No.", PurchaseHeader_LT."Buy-from Vendor No.");
        if Page.RunModal(0, VendorColours_LT) = Action::LookupOK then begin
            MatrixBuffer_PT.Colour := VendorColours_LT."Vendor Colour Code";
            CheckIfColourIsToCreate(MatrixBuffer_PT);
        end;
    end;

    [Scope('OnPrem')]
    procedure GetMaxSizeRange(var MatrixBuffer_PT: Record "BET FN Matrix Buffer"): Integer
    var
        TempSizeRunsTotal_LTT: Record "BET FN Size Runs Total" temporary;
        SizesAssigned_LT: Record "BET FN Sizes Assigned";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        IntegerBuffer_L: Integer;
        Max_L: Integer;
    begin
        if MatrixBuffer_PT.Find('-') then
            repeat
                Item_LT.Get(MatrixBuffer_PT."Item No.");
                if Item_LT."BET FN Identification Nos Type" = Item_LT."BET FN Identification Nos Type"::Default then begin
                    ItemVariant_LT.Reset();
                    ItemVariant_LT.SetCurrentKey("Item No.");
                    ItemVariant_LT.SetRange("Item No.", Item_LT."No.");
                    if ItemVariant_LT.IsEmpty() then
                        IntegerBuffer_L := 1
                    else
                        IntegerBuffer_L := ItemVariant_LT.Count();
                    if IntegerBuffer_L > Max_L then
                        Max_L := IntegerBuffer_L;
                end else
                    if not TempSizeRunsTotal_LTT.Get(MatrixBuffer_PT."Size Run") then begin
                        TempSizeRunsTotal_LTT.Init();
                        TempSizeRunsTotal_LTT.Code := MatrixBuffer_PT."Size Run";
                        TempSizeRunsTotal_LTT.Insert();
                    end;
            until MatrixBuffer_PT.Next() = 0;

        TempSizeRunsTotal_LTT.Reset();
        if TempSizeRunsTotal_LTT.Find('-') then
            repeat
                SizesAssigned_LT.Reset();
                SizesAssigned_LT.SetRange("Size Run", TempSizeRunsTotal_LTT.Code);
                IntegerBuffer_L := SizesAssigned_LT.Count();
                if IntegerBuffer_L > Max_L then
                    Max_L := IntegerBuffer_L;
            until TempSizeRunsTotal_LTT.Next() = 0;
        exit(Max_L);
    end;

    [Scope('OnPrem')]
    procedure CheckMatrixBuffer(var MatrixBuffer_PT: Record "BET FN Matrix Buffer")
    var
        TempMatrixBuffer_LTT: Record "BET FN Matrix Buffer" temporary;
        DifferentConditionsFoundErr: Label 'Different conditions have been found for: %1 %2, %3 %4, %5 %6, %7 %8, %9 %10, %11 %12.', Comment = '%1 %2 %3 %4 %5 %6 %7 %8 %9 %10 %11 %12';
    begin
        MatrixBuffer_PT.Reset();
        MatrixBuffer_PT.SetRange("Line Type", MatrixBuffer_PT."Line Type"::Quantity);
        if MatrixBuffer_PT.Find('-') then
            repeat
                TempMatrixBuffer_LTT.Reset();
                TempMatrixBuffer_LTT.SetRange("Item No.", MatrixBuffer_PT."Item No.");
                TempMatrixBuffer_LTT.SetRange(Colour, MatrixBuffer_PT.Colour);
                TempMatrixBuffer_LTT.SetRange("Size Run", MatrixBuffer_PT."Size Run");
                TempMatrixBuffer_LTT.SetRange("Delivery Date", MatrixBuffer_PT."Delivery Date");
                TempMatrixBuffer_LTT.SetRange("Location Code", MatrixBuffer_PT."Location Code");
                TempMatrixBuffer_LTT.SetRange("Source Type", MatrixBuffer_PT."Source Type");
                TempMatrixBuffer_LTT.SetRange("Source Subtype", MatrixBuffer_PT."Source Subtype");
                TempMatrixBuffer_LTT.SetRange("Source No.", MatrixBuffer_PT."Source No.");
                TempMatrixBuffer_LTT.SetRange("Delivery Date 2", MatrixBuffer_PT."Delivery Date 2");
                TempMatrixBuffer_LTT.SetRange("Lot Code", MatrixBuffer_PT."Lot Code");
                TempMatrixBuffer_LTT.SetRange("Line Type", MatrixBuffer_PT."Line Type");

                if TempMatrixBuffer_LTT.IsEmpty() then begin
                    TempMatrixBuffer_LTT.Init();
                    TempMatrixBuffer_LTT.TransferFields(MatrixBuffer_PT);
                    TempMatrixBuffer_LTT.Insert();
                end else
                    Error(DifferentConditionsFoundErr, MatrixBuffer_PT.FieldCaption("Item No."), MatrixBuffer_PT."Item No.",
                      MatrixBuffer_PT.FieldCaption(Colour), MatrixBuffer_PT.Colour,
                      MatrixBuffer_PT.FieldCaption("Size Run"), MatrixBuffer_PT."Size Run",
                      MatrixBuffer_PT.FieldCaption("Location Code"), MatrixBuffer_PT."Location Code",
                      MatrixBuffer_PT.FieldCaption("Delivery Date"), MatrixBuffer_PT."Delivery Date",
                      MatrixBuffer_PT.FieldCaption("Delivery Date 2"), MatrixBuffer_PT."Delivery Date 2");
            until MatrixBuffer_PT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure CreateMatrixCompleteDocument(var MatrixBuffer_PT: Record "BET FN Matrix Buffer"; TableID_P: Integer; DocumentType_P: Enum "Purchase Document Type"; DocumentNo_P: Code[20])
    var
        SalesLine_LT: Record "Sales Line";
        PurchLine_LT: Record "Purchase Line";
        TempItem_LTT: Record Item temporary;
    begin
        case TableID_P of
            Database::"Sales Line":
                begin
                    SalesLine_LT.Reset();
                    SalesLine_LT.SetCurrentKey("Document No.", "Line No.");
                    SalesLine_LT.SetRange("Document Type", DocumentType_P);
                    SalesLine_LT.SetRange("Document No.", DocumentNo_P);
                    SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
                    SalesLine_LT.SetFilter("No.", '<>%1', '');
                    if SalesLine_LT.Find('-') then begin
                        Clear(DialogMgt_GC);
                        DialogMgt_GC.OpenDialog(SalesLine_LT.Count(), CalculateMatrixLbl);
                        repeat
                            if not TempItem_LTT.Get(SalesLine_LT."No.") then begin
                                CreateMatrixFromSalesLine(SalesLine_LT, MatrixBuffer_PT, true, false);
                                TempItem_LTT.Init();
                                TempItem_LTT."No." := SalesLine_LT."No.";
                                TempItem_LTT.Insert();
                            end;
                            DialogMgt_GC.UpdateDialog(10);
                        until SalesLine_LT.Next() = 0;
                        DialogMgt_GC.CloseDialog();
                    end;
                end;
            Database::"Purchase Line":
                begin
                    PurchLine_LT.Reset();
                    PurchLine_LT.SetCurrentKey("Document No.", "Line No.");
                    PurchLine_LT.SetRange("Document Type", DocumentType_P);
                    PurchLine_LT.SetRange("Document No.", DocumentNo_P);
                    PurchLine_LT.SetRange(Type, PurchLine_LT.Type::Item);
                    PurchLine_LT.SetFilter("No.", '<>%1', '');
                    if PurchLine_LT.Find('-') then begin
                        Clear(DialogMgt_GC);
                        DialogMgt_GC.OpenDialog(SalesLine_LT.Count(), CalculateMatrixLbl);
                        repeat
                            if not TempItem_LTT.Get(PurchLine_LT."No.") then begin
                                CreateMatrixFromPurchaseLine(PurchLine_LT, MatrixBuffer_PT, true, false);
                                TempItem_LTT.Init();
                                TempItem_LTT."No." := PurchLine_LT."No.";
                                TempItem_LTT.Insert();
                            end;
                            DialogMgt_GC.UpdateDialog(10);
                        until PurchLine_LT.Next() = 0;
                        DialogMgt_GC.CloseDialog();
                    end;
                end;
        end;
    end;

    [Scope('OnPrem')]
    procedure CreateMatrixFromSalesLine(var SalesLine_PT: Record "Sales Line"; var MatrixBuffer_PT: Record "BET FN Matrix Buffer"; IsCompleteDocument_P: Boolean; ShowAllColours_P: Boolean)
    var
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        SalesLine_LT: Record "Sales Line";
        TempSalesLine_LTT: Record "Sales Line" temporary;
        SalesHeader_LT: Record "Sales Header";
        SizeRunsTotal_LT: Record "BET FN Size Runs Total";
        TempSizeRunsTotal_LTT: Record "BET FN Size Runs Total" temporary;
        ShipmentDate_LT: Record "BET FN Shipment Date";
        Item_LT: Record Item;
        FashionSetup_LT: Record "BET FN Fashion Setup";
        TempColoursAssigned_LTT: Record "BET FN Colours Assigned" temporary;
        SeasonColour_LT: Record "BET FN Season Colour";
        Location_LT: Record Location;
        SalesHeaderFunctions_LC: Codeunit "BET FN Sales Header Functions";
        RecRef_LTR: RecordRef;
        RecRefCurrentSize_LTR: RecordRef;
        RecRefTotal_LTR: RecordRef;
        LinesWritten_L: Boolean;
        NextEntryNo_L: Integer;
        CurrentEntryNoSize_L: Integer;
        SalesLineFound_L: Boolean;
        FilterSizeRunCode_L: Code[10];
        IsSizeRunGroup_L: Boolean;
        NextLineNo_L: Integer;
        OneLoop_L: Boolean;
        Text_L: array[2] of Text[250];
        LocationFilter_L: Text;
        SkipPrintReferences_L: Boolean;
    begin
        FashionSetup_LT.Get();

        SalesLine_PT.TestField(Type, SalesLine_PT.Type::Item);
        SalesLine_PT.TestField("No.");
        SalesLine_PT.TestField("Location Code");

        Item_LT.Get(SalesLine_PT."No.");

        if not SalesHeaderSet_G then
            SalesHeader_LT.Get(SalesLine_PT."Document Type", SalesLine_PT."Document No.")
        else
            SalesHeader_LT := SalesHeader_GT;

        NextEntryNo_L := 10000;

        if IsCompleteDocument_P then begin
            MatrixBuffer_PT.Reset();
            if MatrixBuffer_PT.FindLast() then
                NextEntryNo_L := MatrixBuffer_PT."Entry No." + 10000
        end;

        SizeRunsAssigned_LT.Reset();
        SizeRunsAssigned_LT.SetCurrentKey("Item No.", "Size Run Group Sequence");
        SizeRunsAssigned_LT.SetRange("Item No.", SalesLine_PT."No.");

        if SizeRunFilter_G <> '' then
            SizeRunsAssigned_LT.SetFilter("Size Run", SizeRunFilter_G);

        OneLoop_L := Item_LT."BET FN Identification Nos Type" = Item_LT."BET FN Identification Nos Type"::Default;
        if SizeRunsAssigned_LT.Find('-') or OneLoop_L then begin
            GetLocationFilter(SalesLine_PT."Location Code", LocationFilter_L);  // beterna THK 07.07.17
            if not (IsCompleteDocument_P or NoWindows_G) then begin
                Clear(DialogMgt_GC);
                Clear(Counter_G);

                if OneLoop_L then
                    Counter_G[1] := 1
                else
                    Counter_G[1] := SizeRunsAssigned_LT.Count();

                DialogMgt_GC.OpenDialog(SizeRunsAssigned_LT.Count(), CalculateMatrixLbl);

            end;

            if not OneLoop_L then begin
                SizeRunsTotal_LT.Get(SizeRunsAssigned_LT."Size Run");
                if SizeRunsTotal_LT."Size Run Group" <> '' then begin
                    repeat
                        SizeRunsTotal_LT.Get(SizeRunsAssigned_LT."Size Run");
                        TempSizeRunsTotal_LTT.Init();
                        TempSizeRunsTotal_LTT.TransferFields(SizeRunsTotal_LT);
                        TempSizeRunsTotal_LTT.Insert();
                    until SizeRunsAssigned_LT.Next() = 0;
                    SizeRunsAssigned_LT.SetRange("Size Run", SizeRunsTotal_LT.Code);
                    SizeRunsAssigned_LT.Find('-');
                    IsSizeRunGroup_L := true;
                end else begin
                    TempSizeRunsTotal_LTT.Init();
                    TempSizeRunsTotal_LTT.Code := '';
                    TempSizeRunsTotal_LTT.Insert();
                end;
            end;

            TempSizeRunsTotal_LTT.SetCurrentKey("Size Run Group", "Size Run Group Sequence");

            repeat
                LinesWritten_L := false;

                MatrixBuffer_PT.Reset();
                MatrixBuffer_PT.SetRange("Item No.", SalesLine_PT."No.");
                MatrixBuffer_PT.SetRange("Size Run", SizeRunsAssigned_LT."Size Run");
                MatrixBuffer_PT.SetRange("Line Type", MatrixBuffer_PT."Line Type"::Size);
                if not MatrixBuffer_PT.Find('-') then begin
                    // Fashion beterna SFI 29.06.18 auskommentiert, da bei N Größengängen nur der 1. Größengang funktioniert
                    // MatrixBuffer_PT.Init();
                    // MatrixBuffer_PT."Entry No." := NextEntryNo_L;
                    // NextEntryNo_L := NextEntryNo_L + 10000;
                    // MatrixBuffer_PT."Item No." := SalesLine_PT."No.";
                    // MatrixBuffer_PT."Size Run" := SizeRunsAssigned_LT."Size Run";
                    // MatrixBuffer_PT."Line Type" := MatrixBuffer_PT."Line Type"::Size;
                    // MatrixBuffer_PT."Source Type" := Database::"Sales Line";
                    // MatrixBuffer_PT."Source Subtype" := SalesLine_PT."Document Type";
                    // MatrixBuffer_PT."Source No." := SalesLine_PT."Document No.";
                    // MatrixBuffer_PT."Entry No. Size" := MatrixBuffer_PT."Entry No.";
                    // MatrixBuffer_PT.Insert();
                    //
                    // CurrentEntryNoSize_L := MatrixBuffer_PT."Entry No.";
                    //
                    // RecRef_LTR.GetTable(MatrixBuffer_PT);
                    //
                    // SetSizes(RecRef_LTR,Item_LT);
                    //
                    // RecRefCurrentSize_LTR := RecRef_LTR;

                    RecRefTotal_LTR.Open(Database::"BET FN Matrix Buffer");

                    ColoursAssigned_LT.Reset();
                    ColoursAssigned_LT.SetRange("Item No.", SalesLine_PT."No.");

                    if ColourFilter_G <> '' then
                        ColoursAssigned_LT.SetFilter("Colour Code", ColourFilter_G);

                    if ColoursAssigned_LT.Find('-') then begin
                        TempColoursAssigned_LTT.Reset();
                        TempColoursAssigned_LTT.DeleteAll();

                        repeat
                            // Fashion beterna SFI 09.07.18...
                            if SalesHeaderFunctions_LC.CheckSeasonColour(1, SalesHeader_LT."BET FN Order Type Variable") then begin
                                //NOS Farben immer mitnehmen
                                if ColoursAssigned_LT.NOS then begin
                                    TempColoursAssigned_LTT.Init();
                                    TempColoursAssigned_LTT.TransferFields(ColoursAssigned_LT);
                                    TempColoursAssigned_LTT.Insert();
                                end else begin
                                    //Seasonfarben prüfen
                                    if SeasonColour_LT.Get(ColoursAssigned_LT."Item No.", ColoursAssigned_LT."Colour Code",
                                        SalesLine_PT."BET FN Order Season")
                                    then begin
                                        TempColoursAssigned_LTT.Init();
                                        TempColoursAssigned_LTT.TransferFields(ColoursAssigned_LT);
                                        TempColoursAssigned_LTT.Insert();
                                    end;
                                end;
                            end else begin
                                TempColoursAssigned_LTT.Init();
                                TempColoursAssigned_LTT.TransferFields(ColoursAssigned_LT);
                                TempColoursAssigned_LTT.Insert();
                            end;
                        // ... Fashion beterna SFI 09.07.18
                        //STATT:
                        // IF ShowAllColours_P OR IsCompleteDocument_P then begin
                        //  IF IsCompleteDocument_P then begin
                        //    SalesLine_LT.Reset();
                        //    SalesLine_LT.SetCurrentKey("Document No.","No.");
                        //    SalesLine_LT.SetRange("Document Type",SalesLine_PT."Document Type");
                        //    SalesLine_LT.SetRange("Document No.",SalesLine_PT."Document No.");
                        //    SalesLine_LT.SetRange(Type,SalesLine_LT.Type::Item);
                        //    SalesLine_LT.SetRange("No.",SalesLine_PT."No.");
                        //    SalesLine_LT.SetRange(Colour,ColoursAssigned_LT."Colour Code");
                        //    if not SalesLine_LT.IsEmpty() then begin
                        //      TempColoursAssigned_LTT.Init();
                        //      TempColoursAssigned_LTT.TRANSFERFIELDS(ColoursAssigned_LT);
                        //      TempColoursAssigned_LTT.Insert();
                        //    end;
                        //  end else begin
                        //    TempColoursAssigned_LTT.Init();
                        //    TempColoursAssigned_LTT.TRANSFERFIELDS(ColoursAssigned_LT);
                        //    TempColoursAssigned_LTT.Insert();
                        //  end;
                        // end else begin
                        //  IF SalesHeader_LT."Order Type (variable)" = FashionSetup_LT."Sales Reorder Order Type" then begin
                        //    SeasonColour_LT.Reset();
                        //    SeasonColour_LT.SetRange("Item No.",SalesLine_PT."No.");
                        //    SeasonColour_LT.SetRange("Colour Code",ColoursAssigned_LT."Colour Code");
                        //    SeasonColour_LT.SetFilter("Season Code",GetSeasonFilterTillCurrSeason(SalesLine_PT."Order Season"));
                        //    if not SeasonColour_LT.IsEmpty() then begin
                        //      TempColoursAssigned_LTT.Init();
                        //      TempColoursAssigned_LTT.TRANSFERFIELDS(ColoursAssigned_LT);
                        //      TempColoursAssigned_LTT.Insert();
                        //    end;
                        //  end else begin
                        //    IF SeasonColour_LT.Get(SalesLine_PT."No.",ColoursAssigned_LT."Colour Code",
                        //        SalesLine_PT."Order Season") then begin
                        //      TempColoursAssigned_LTT.Init();
                        //      TempColoursAssigned_LTT.TRANSFERFIELDS(ColoursAssigned_LT);
                        //      TempColoursAssigned_LTT.Insert();
                        //    end;
                        //  end;
                        // end;
                        until ColoursAssigned_LT.Next() = 0;
                    end;

                    TempColoursAssigned_LTT.Reset();

                    if TempColoursAssigned_LTT.Find('-') or OneLoop_L then begin
                        if OneLoop_L then
                            Counter_G[2] := 1
                        else
                            Counter_G[2] := TempColoursAssigned_LTT.Count();

                        repeat
                            if not OneLoop_L then
                                TempSizeRunsTotal_LTT.Find('-');
                            repeat
                                TempSalesLine_LTT.Reset();
                                TempSalesLine_LTT.DeleteAll();

                                if IsSizeRunGroup_L then
                                    FilterSizeRunCode_L := TempSizeRunsTotal_LTT.Code
                                else
                                    FilterSizeRunCode_L := SizeRunsAssigned_LT."Size Run";

                                // Fashion beterna SFI 29.06.18 ...
                                MatrixBuffer_PT.Init();
                                MatrixBuffer_PT."Entry No." := NextEntryNo_L;
                                NextEntryNo_L := NextEntryNo_L + 10000;
                                MatrixBuffer_PT."Item No." := SalesLine_PT."No.";
                                MatrixBuffer_PT."Size Run" := FilterSizeRunCode_L;
                                MatrixBuffer_PT."Line Type" := MatrixBuffer_PT."Line Type"::Size;
                                MatrixBuffer_PT."Source Type" := Database::"Sales Line";
                                MatrixBuffer_PT."Source Subtype" := SalesLine_PT."Document Type".AsInteger();
                                MatrixBuffer_PT."Source No." := SalesLine_PT."Document No.";
                                MatrixBuffer_PT."Entry No. Size" := MatrixBuffer_PT."Entry No.";
                                MatrixBuffer_PT.Insert();

                                CurrentEntryNoSize_L := MatrixBuffer_PT."Entry No.";

                                RecRef_LTR.GetTable(MatrixBuffer_PT);

                                SetSizes(RecRef_LTR, Item_LT);

                                RecRefCurrentSize_LTR := RecRef_LTR;
                                if Counter_G[1] > 1 then
                                    SkipPrintReferences_L := false;
                                // ... Fashion beterna SFI 29.06.18

                                SalesLine_LT.Reset();
                                SalesLine_LT.SetCurrentKey("Document No.", "No.");
                                SalesLine_LT.SetRange("Document Type", SalesLine_PT."Document Type");
                                SalesLine_LT.SetRange("Document No.", SalesLine_PT."Document No.");
                                SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
                                SalesLine_LT.SetRange("No.", SalesLine_PT."No.");
                                SalesLine_LT.SetRange("BET FN Size Run", FilterSizeRunCode_L);
                                SalesLine_LT.SetRange("BET FN Colour", TempColoursAssigned_LTT."Colour Code");
                                // beterna THK 07.07.17...
                                SalesLine_LT.SetFilter("Location Code", LocationFilter_L);
                                // statt:
                                //SalesLine_LT.SetRange("Location Code",SalesLine_PT."Location Code");  // BEDAV USC 17.07.14
                                // ...beterna THK 07.07.17
                                if SalesLine_LT.Find('-') then begin
                                    SalesLineFound_L := true;
                                    TempSalesLine_LTT.Reset();
                                    TempSalesLine_LTT.DeleteAll();
                                    repeat
                                        TempSalesLine_LTT.Reset();
                                        TempSalesLine_LTT.SetCurrentKey("Document No.", "No.", "Variant Code", "Location Code", "Shipment Date",
                                          "BET FN Latest Shipment Date", "Unit Price", "BET FN Suggested Retail Price", "Line Discount %", Type);
                                        TempSalesLine_LTT.SetRange("Document Type", SalesLine_LT."Document Type");
                                        TempSalesLine_LTT.SetRange("Document No.", SalesLine_LT."Document No.");
                                        TempSalesLine_LTT.SetRange(Type, TempSalesLine_LTT.Type::Item);
                                        TempSalesLine_LTT.SetRange("No.", SalesLine_LT."No.");
                                        TempSalesLine_LTT.SetRange("BET FN Size Run", SalesLine_LT."BET FN Size Run");
                                        TempSalesLine_LTT.SetRange("BET FN Colour", SalesLine_LT."BET FN Colour");
                                        TempSalesLine_LTT.SetRange("Location Code", SalesLine_LT."Location Code");
                                        TempSalesLine_LTT.SetRange("Shipment Date", SalesLine_LT."Shipment Date");
                                        TempSalesLine_LTT.SetRange("BET FN Latest Shipment Date", SalesLine_LT."BET FN Latest Shipment Date");
                                        if not TempSalesLine_LTT.FindFirst() then begin
                                            TempSalesLine_LTT.Init();
                                            TempSalesLine_LTT.TransferFields(SalesLine_LT);
                                            TempSalesLine_LTT."Unit Price" := 0;
                                            TempSalesLine_LTT."Line Discount %" := 0;
                                            TempSalesLine_LTT."BET FN Suggested Retail Price" := 0;
                                            TempSalesLine_LTT.Insert();
                                        end;
                                    until SalesLine_LT.Next() = 0;

                                    TempSalesLine_LTT.Reset();
                                    TempSalesLine_LTT.FindFirst();

                                end else
                                    SalesLineFound_L := false;

                                if (SalesLine_PT."BET FN Order Type Variable" = FashionSetup_LT."Sales Preorder Order Type") and not
                                   IsCompleteDocument_P then begin
                                    ShipmentDate_LT.Reset();
                                    if ShipmentDate_LT.Find('-') then begin
                                        SalesLineFound_L := true;
                                        TempSalesLine_LTT.Reset();
                                        if TempSalesLine_LTT.FindLast() then
                                            NextLineNo_L := TempSalesLine_LTT."Line No." + 10000
                                        else
                                            NextLineNo_L := 10000;

                                        repeat
                                            TempSalesLine_LTT.Reset();
                                            TempSalesLine_LTT.SetCurrentKey("Document No.", "No.", "Variant Code", "Location Code", "Shipment Date",
                                              "BET FN Latest Shipment Date", "Unit Price", "BET FN Suggested Retail Price", "Line Discount %", Type);
                                            TempSalesLine_LTT.SetRange("Document Type", SalesLine_PT."Document Type");
                                            TempSalesLine_LTT.SetRange("Document No.", SalesLine_PT."Document No.");
                                            TempSalesLine_LTT.SetRange(Type, TempSalesLine_LTT.Type::Item);
                                            TempSalesLine_LTT.SetRange("No.", SalesLine_PT."No.");
                                            TempSalesLine_LTT.SetRange("BET FN Size Run", FilterSizeRunCode_L);
                                            TempSalesLine_LTT.SetRange("BET FN Colour", TempColoursAssigned_LTT."Colour Code");
                                            TempSalesLine_LTT.SetRange("Location Code", SalesLine_PT."Location Code");
                                            TempSalesLine_LTT.SetRange("Shipment Date", ShipmentDate_LT."Shipment Date");
                                            TempSalesLine_LTT.SetRange("BET FN Latest Shipment Date", ShipmentDate_LT."Latest Shipment Date");
                                            if not TempSalesLine_LTT.FindFirst() then begin
                                                TempSalesLine_LTT.Init();
                                                TempSalesLine_LTT."Document Type" := SalesLine_PT."Document Type";
                                                TempSalesLine_LTT."Document No." := SalesLine_PT."Document No.";
                                                TempSalesLine_LTT."Line No." := NextLineNo_L;
                                                NextLineNo_L := NextLineNo_L + 10000;
                                                TempSalesLine_LTT.Type := TempSalesLine_LTT.Type::Item;
                                                TempSalesLine_LTT."No." := SalesLine_PT."No.";
                                                TempSalesLine_LTT."BET FN Size Run" := FilterSizeRunCode_L;
                                                TempSalesLine_LTT."BET FN Colour" := TempColoursAssigned_LTT."Colour Code";
                                                TempSalesLine_LTT."Location Code" := SalesLine_PT."Location Code";
                                                TempSalesLine_LTT."Shipment Date" := ShipmentDate_LT."Shipment Date";
                                                TempSalesLine_LTT."BET FN Latest Shipment Date" := ShipmentDate_LT."Latest Shipment Date";
                                                TempSalesLine_LTT.Insert();
                                            end;

                                            TempSalesLine_LTT.Reset();
                                            TempSalesLine_LTT.FindFirst();
                                        until ShipmentDate_LT.Next() = 0;
                                    end;
                                end;

                                if (IsCompleteDocument_P and SalesLineFound_L) or not IsCompleteDocument_P then begin
                                    // beterna ZN THK 07.07.17...
                                    Location_LT.Reset();
                                    Location_LT.SetFilter(Code, LocationFilter_L);
                                    if Location_LT.FindSet() then
                                        repeat
                                            // ...beterna ZN THK 07.07.17
                                            repeat
                                                MatrixBuffer_PT.Reset();
                                                MatrixBuffer_PT.SetCurrentKey("Item No.", Colour, "Size Run");
                                                MatrixBuffer_PT.SetRange("Item No.", SalesLine_PT."No.");
                                                MatrixBuffer_PT.SetRange("Size Run", FilterSizeRunCode_L);
                                                MatrixBuffer_PT.SetRange("Line Type", MatrixBuffer_PT."Line Type"::Quantity);
                                                MatrixBuffer_PT.SetRange(Colour, TempColoursAssigned_LTT."Colour Code");
                                                MatrixBuffer_PT.SetRange("Location Code", Location_LT.Code);  // beterna THK 07.07.17

                                                if SalesLineFound_L then begin
                                                    MatrixBuffer_PT.SetRange("Delivery Date", TempSalesLine_LTT."Shipment Date");
                                                    MatrixBuffer_PT.SetRange("Delivery Date 2", TempSalesLine_LTT."BET FN Latest Shipment Date");
                                                    //MatrixBuffer_PT.SetRange("Location Code",TempSalesLine_LTT."Location Code");  // beterna THK 07.07.17
                                                end else begin
                                                    MatrixBuffer_PT.SetRange("Delivery Date", SalesLine_PT."Shipment Date");
                                                    MatrixBuffer_PT.SetRange("Delivery Date 2", SalesLine_PT."BET FN Latest Shipment Date");
                                                    //MatrixBuffer_PT.SetRange("Location Code",SalesLine_PT."Location Code");  // BEDAV USC 17.07.14 SalesLine_PT anstatt SalesHeader_LT  // beterna THK 07.07.17
                                                end;

                                                if MatrixBuffer_PT.IsEmpty() then begin
                                                    //FN ROP 27.06.18...
                                                    if not SkipPrintReferences_L then
                                                        SkipPrintReferences_L := not CheckMatrixForInsertRefSizes(RecRefCurrentSize_LTR, MatrixBuffer_PT, Item_LT."No.", FilterSizeRunCode_L, TempColourEntryBuffer_GTT."Colour Code", SalesLine_PT."BET FN Ship To Cntry Rgn Code");

                                                    if not SkipPrintReferences_L then begin
                                                        MatrixBuffer_PT.Init();
                                                        MatrixBuffer_PT."Entry No." := NextEntryNo_L;
                                                        NextEntryNo_L := NextEntryNo_L + 10000;
                                                        MatrixBuffer_PT."Item No." := SalesLine_PT."No.";
                                                        MatrixBuffer_PT.Colour := TempColoursAssigned_LTT."Colour Code";
                                                        MatrixBuffer_PT.Description := SalesLine_PT.Description;
                                                        MatrixBuffer_PT."Description 2" := TempColoursAssigned_LTT."Colour Description";
                                                        MatrixBuffer_PT."Size Run" := FilterSizeRunCode_L;
                                                        if SalesLineFound_L then begin
                                                            MatrixBuffer_PT."Delivery Date" := TempSalesLine_LTT."Shipment Date";
                                                            MatrixBuffer_PT."Delivery Date 2" := TempSalesLine_LTT."BET FN Latest Shipment Date";
                                                        end else begin
                                                            MatrixBuffer_PT."Delivery Date" := SalesLine_PT."Shipment Date";
                                                            MatrixBuffer_PT."Delivery Date 2" := SalesLine_PT."BET FN Latest Shipment Date";
                                                        end;
                                                        MatrixBuffer_PT."Location Code" := Location_LT.Code;
                                                        MatrixBuffer_PT."Line Type" := MatrixBuffer_PT."Line Type"::"Reference Size";
                                                        MatrixBuffer_PT."Entry No. Size" := CurrentEntryNoSize_L;
                                                        MatrixBuffer_PT."Source Type" := Database::"Sales Line";
                                                        MatrixBuffer_PT."Source Subtype" := SalesLine_PT."Document Type".AsInteger();
                                                        MatrixBuffer_PT."Source No." := SalesLine_PT."Document No.";
                                                        MatrixBuffer_PT.Insert();
                                                        SetReferenceSizes(RecRefCurrentSize_LTR, MatrixBuffer_PT, Item_LT, NextEntryNo_L, SalesLine_PT."BET FN Ship To Cntry Rgn Code");
                                                    end;

                                                    //nur einmal drucken, bei einem Größengang
                                                    if Counter_G[1] = 1 then
                                                        SkipPrintReferences_L := true;
                                                    //...FN ROP 27.06.18

                                                    MatrixBuffer_PT.Init();
                                                    MatrixBuffer_PT."Entry No." := NextEntryNo_L;
                                                    NextEntryNo_L := NextEntryNo_L + 10000;
                                                    MatrixBuffer_PT."Item No." := SalesLine_PT."No.";
                                                    MatrixBuffer_PT.Colour := TempColoursAssigned_LTT."Colour Code";
                                                    MatrixBuffer_PT.Description := SalesLine_PT.Description;
                                                    MatrixBuffer_PT."Description 2" := TempColoursAssigned_LTT."Colour Description";
                                                    MatrixBuffer_PT."Size Run" := FilterSizeRunCode_L;
                                                    if SalesLineFound_L then begin
                                                        MatrixBuffer_PT."Delivery Date" := TempSalesLine_LTT."Shipment Date";
                                                        MatrixBuffer_PT."Delivery Date 2" := TempSalesLine_LTT."BET FN Latest Shipment Date";
                                                        //MatrixBuffer_PT."Location Code" := TempSalesLine_LTT."Location Code";  // beterna THK 07.07.17
                                                    end else begin
                                                        MatrixBuffer_PT."Delivery Date" := SalesLine_PT."Shipment Date";
                                                        MatrixBuffer_PT."Delivery Date 2" := SalesLine_PT."BET FN Latest Shipment Date";
                                                        //MatrixBuffer_PT."Location Code" := SalesLine_PT."Location Code";  // BEDAV USC 17.07.14 SalesLine_PT anstatt SalesHeader_LT  // beterna THK 07.07.17
                                                    end;
                                                    MatrixBuffer_PT."Location Code" := Location_LT.Code;  // beterna THK 07.07.17
                                                    MatrixBuffer_PT."Line Type" := MatrixBuffer_PT."Line Type"::Quantity;
                                                    MatrixBuffer_PT."Entry No. Size" := CurrentEntryNoSize_L;
                                                    MatrixBuffer_PT."Source Type" := Database::"Sales Line";
                                                    MatrixBuffer_PT."Source Subtype" := SalesLine_PT."Document Type".AsInteger();
                                                    MatrixBuffer_PT."Source No." := SalesLine_PT."Document No.";
                                                    MatrixBuffer_PT.Insert();

                                                    LinesWritten_L := true;

                                                    SetMatrixViewForNonEditable(MatrixBuffer_PT, RecRefCurrentSize_LTR);//BEDAV SF 04.03.16

                                                    SetQuantitiesFromSalesLine(MatrixBuffer_PT, Item_LT, RecRefCurrentSize_LTR);
                                                    MatrixBuffer_PT.Get(MatrixBuffer_PT."Entry No.");
                                                    UpdateTotals(RecRefTotal_LTR, MatrixBuffer_PT);
                                                end;
                                            until EndLoopSalesLines(TempSalesLine_LTT, SalesLineFound_L);
                                        // beterna THK 07.07.17...
                                        until Location_LT.Next() = 0;
                                    // ...beterna THK 07.07.17
                                end;
                            until TempSizeRunsTotal_LTT.Next() = 0;


                        until TempColoursAssigned_LTT.Next() = 0;
                    end;

                    if (IsCompleteDocument_P and LinesWritten_L) or not IsCompleteDocument_P then begin
                        MatrixBuffer_PT.Init();
                        MatrixBuffer_PT."Entry No." := NextEntryNo_L;
                        NextEntryNo_L := NextEntryNo_L + 10000;
                        MatrixBuffer_PT."Item No." := SalesLine_PT."No.";
                        // beterna SFI 01.08.18 MatrixBuffer_PT."Size Run" := FilterSizeRunCode_L;
                        MatrixBuffer_PT."Line Type" := MatrixBuffer_PT."Line Type"::Total;
                        MatrixBuffer_PT."Source Type" := Database::"Sales Line";
                        MatrixBuffer_PT."Source Subtype" := SalesLine_PT."Document Type".AsInteger();
                        MatrixBuffer_PT."Source No." := SalesLine_PT."Document No.";
                        MatrixBuffer_PT."Entry No. Size" := CurrentEntryNoSize_L;
                        MatrixBuffer_PT.Insert();
                        SetTotals(MatrixBuffer_PT, RecRefTotal_LTR);

                        MatrixBuffer_PT.Init();
                        MatrixBuffer_PT."Entry No." := NextEntryNo_L;
                        NextEntryNo_L := NextEntryNo_L + 10000;
                        MatrixBuffer_PT."Item No." := SalesLine_PT."No.";
                        // beterna SFI 01.08.18 MatrixBuffer_PT."Size Run" := FilterSizeRunCode_L;
                        MatrixBuffer_PT."Line Type" := MatrixBuffer_PT."Line Type"::Space;
                        MatrixBuffer_PT."Source Type" := Database::"Sales Line";
                        MatrixBuffer_PT."Source Subtype" := SalesLine_PT."Document Type".AsInteger();
                        MatrixBuffer_PT."Source No." := SalesLine_PT."Document No.";
                        MatrixBuffer_PT."Entry No. Size" := CurrentEntryNoSize_L;
                        MatrixBuffer_PT.Insert();
                    end;

                    RecRefTotal_LTR.Close();
                end;

                if not (IsCompleteDocument_P or NoWindows_G) then
                    DialogMgt_GC.UpdateDialog(0);

            until SizeRunsAssigned_LT.Next() = 0;
            DialogMgt_GC.CloseDialog();
        end;

        CheckMatrixBuffer(MatrixBuffer_PT);
        MatrixBuffer_PT.Reset();  // beterna USC 07.04.17 (#889)
    end;

    [Scope('OnPrem')]
    procedure EndLoopSalesLines(var SalesLine_PT: Record "Sales Line"; SalesLineFound_P: Boolean): Boolean
    begin
        if SalesLineFound_P then
            exit(SalesLine_PT.Next() = 0)
        else
            exit(true);
    end;

    [Scope('OnPrem')]
    procedure SetQuantitiesFromSalesLine(var MatrixBuffer_PT: Record "BET FN Matrix Buffer"; Item_PT: Record Item; RecRefCurrentSize_PTR: RecordRef)
    var
        SalesLine_LT: Record "Sales Line";
        ItemVariant_LT: Record "Item Variant";
        RecRefQuantity_LTR: RecordRef;
        FieldRef_LFR: FieldRef;
        Index_L: Integer;
        HasChanged_L: Boolean;
    begin
        SalesLine_LT.Reset();
        SalesLine_LT.SetCurrentKey("Document No.", "No.", "Variant Code", "Location Code", "Shipment Date",
          "BET FN Latest Shipment Date", "Unit Price", "BET FN Suggested Retail Price", "Line Discount %", Type);
        SalesLine_LT.SetRange("Document Type", MatrixBuffer_PT."Source Subtype");
        SalesLine_LT.SetRange("Document No.", MatrixBuffer_PT."Source No.");
        SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
        SalesLine_LT.SetRange("No.", MatrixBuffer_PT."Item No.");
        SalesLine_LT.SetRange("Location Code", MatrixBuffer_PT."Location Code");
        SalesLine_LT.SetRange("Shipment Date", MatrixBuffer_PT."Delivery Date");
        SalesLine_LT.SetRange("BET FN Latest Shipment Date", MatrixBuffer_PT."Delivery Date 2");
        RecRefQuantity_LTR.GetTable(MatrixBuffer_PT);
        //FN ROP 12.06.18...
        for Index_L := MatrixBuffer_PT.FieldNo("Field 1") to MatrixBuffer_PT.FieldNo("Field 40") do
            //statt:FOR Index_L := MatrixBuffer_PT.FieldNo("Field 1") TO MatrixBuffer_PT.FieldNo("Field 20") do begin
            // ...FN ROP 12.06.18
            if RecRefCurrentSize_PTR.FieldExist(Index_L) then begin
                if Item_PT."BET FN Identification Nos Type" = Item_PT."BET FN Identification Nos Type"::Default then begin
                    ItemVariant_LT.Reset();
                    ItemVariant_LT.SetCurrentKey("Item No.", Code);
                    ItemVariant_LT.SetRange("Item No.", MatrixBuffer_PT."Item No.");
                    ItemVariant_LT.SetRange(Code, Format(RecRefCurrentSize_PTR.Field(Index_L)));
                end else begin
                    ItemVariant_LT.Reset();
                    ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Colour");
                    ItemVariant_LT.SetRange("Item No.", MatrixBuffer_PT."Item No.");
                    ItemVariant_LT.SetRange("BET FN Colour", MatrixBuffer_PT.Colour);
                    ItemVariant_LT.SetRange("BET FN Size Run", MatrixBuffer_PT."Size Run");
                    ItemVariant_LT.SetRange("BET FN Size", Format(RecRefCurrentSize_PTR.Field(Index_L)));
                end;

                if ItemVariant_LT.FindFirst() then begin
                    SalesLine_LT.SetRange("Variant Code", ItemVariant_LT.Code);
                    SalesLine_LT.CalcSums(Quantity);
                    if SalesLine_LT.Quantity <> 0 then begin
                        FieldRef_LFR := RecRefQuantity_LTR.Field(Index_L);
                        FieldRef_LFR.Value(Format(SalesLine_LT.Quantity));
                        HasChanged_L := true;
                    end;
                end;
            end;

        if DefaultItemHasNoItemVariant(MatrixBuffer_PT."Item No.") then begin
            SalesLine_LT.CalcSums(Quantity);
            if SalesLine_LT.Quantity <> 0 then begin
                FieldRef_LFR := RecRefQuantity_LTR.Field(MatrixBuffer_PT.FieldNo("Field 1"));
                FieldRef_LFR.Value(Format(SalesLine_LT.Quantity));
                HasChanged_L := true;
            end;
        end;

        if HasChanged_L then
            RecRefQuantity_LTR.Modify();
    end;

    [Scope('OnPrem')]
    procedure DisbandMatrixIntoSalesLine(var MatrixBuffer_PT: Record "BET FN Matrix Buffer"; SalesLine_PT: Record "Sales Line"): Boolean
    var
        SalesLine_LT: Record "Sales Line";
        TempMatrixBuffer_LTT: Record "BET FN Matrix Buffer" temporary;
        SalesHeader_LT: Record "Sales Header";
        AvailCalcMgt_LC: Codeunit "BET FN Availability Calc Mgt";
        RecRefSize_LTR: RecordRef;
        RecRefQuantity_LTR: RecordRef;
        Index_L: Integer;
        DecimalBuffer_L: Decimal;
        VariantCode_L: Code[10];
    begin
        SalesLine_LT.LockTable();
        if SalesLine_LT.Get(SalesLine_PT."Document Type", SalesLine_PT."Document No.", SalesLine_PT."Line No.") and
         (not DefaultItemHasNoItemVariant(SalesLine_LT."No.")) and (SalesLine_LT."Variant Code" = '') then
            SalesLine_LT.Delete(true);

        SalesHeader_LT.Get(SalesLine_PT."Document Type", SalesLine_PT."Document No.");
        CopyMatrixBufferTemp(MatrixBuffer_PT, TempMatrixBuffer_LTT);
        MatrixBuffer_PT.Reset();
        MatrixBuffer_PT.SetRange("Line Type", MatrixBuffer_PT."Line Type"::Quantity);
        MatrixBuffer_PT.SetRange("Line Modified", true);
        if MatrixBuffer_PT.FindSet(true, false) then begin
            Clear(DialogMgt_GC);
            DialogMgt_GC.OpenDialog(MatrixBuffer_PT.Count(), DisbandMatrixLbl);
            repeat
                TempMatrixBuffer_LTT.Get(MatrixBuffer_PT."Entry No. Size");
                RecRefSize_LTR.GetTable(TempMatrixBuffer_LTT);
                RecRefQuantity_LTR.GetTable(MatrixBuffer_PT);
                //FN ROP 12.06.18...
                for Index_L := MatrixBuffer_PT.FieldNo("Field 1") to MatrixBuffer_PT.FieldNo("Field 40") do
                    //statt:FOR Index_L := MatrixBuffer_PT.FieldNo("Field 1") TO MatrixBuffer_PT.FieldNo("Field 20") do begin
                    // ...FN ROP 12.06.18
                    if RecRefQuantity_LTR.FieldExist(Index_L) then begin
                        if not Evaluate(DecimalBuffer_L, Format(RecRefQuantity_LTR.Field(Index_L))) then
                            DecimalBuffer_L := 0;

                        VariantCode_L := AvailCalcMgt_LC.GetVariantCode(MatrixBuffer_PT."Item No.", MatrixBuffer_PT.Colour,
                          MatrixBuffer_PT."Size Run", Format(RecRefSize_LTR.Field(Index_L)));

                        if (VariantCode_L <> '') or
                         (DefaultItemHasNoItemVariant(MatrixBuffer_PT."Item No.") and (Index_L = MatrixBuffer_PT.FieldNo("Field 1"))) then
                            CreateOrModifySalesLine(MatrixBuffer_PT, VariantCode_L, DecimalBuffer_L);
                    end;

                DialogMgt_GC.UpdateDialog(1);
            until MatrixBuffer_PT.Next() = 0;
            DialogMgt_GC.CloseDialog();

            MatrixBuffer_PT.FindSet(true, false);
            repeat
                SalesLine_LT.Reset();
                SalesLine_LT.SetRange("Document Type", MatrixBuffer_PT."Source Subtype");
                SalesLine_LT.SetRange("Document No.", MatrixBuffer_PT."Source No.");
                SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
                SalesLine_LT.SetRange("No.", MatrixBuffer_PT."Item No.");
                SalesLine_LT.SetRange("BET FN Size Run", MatrixBuffer_PT."Size Run");
                SalesLine_LT.SetRange("BET FN Colour", MatrixBuffer_PT.Colour);
                SalesLine_LT.SetRange("Location Code", MatrixBuffer_PT."Location Code");  // BEDAV USC 17.07.14
                if SalesLine_LT.FindSet(true, true) then
                    repeat
                        TempMatrixBuffer_LTT.Reset();
                        TempMatrixBuffer_LTT.SetRange("Item No.", SalesLine_LT."No.");
                        TempMatrixBuffer_LTT.SetRange(Colour, SalesLine_LT."BET FN Colour");
                        TempMatrixBuffer_LTT.SetRange("Size Run", SalesLine_LT."BET FN Size Run");
                        if TempMatrixBuffer_LTT.Price <> 0 then
                            TempMatrixBuffer_LTT.SetRange(Price, SalesLine_LT."Unit Price");
                        if TempMatrixBuffer_LTT."Discount %" <> 0 then
                            TempMatrixBuffer_LTT.SetRange("Discount %", SalesLine_LT."Line Discount %");
                        TempMatrixBuffer_LTT.SetRange("Delivery Date", SalesLine_LT."Shipment Date");
                        TempMatrixBuffer_LTT.SetRange("Delivery Date 2", SalesLine_LT."BET FN Latest Shipment Date");
                        if TempMatrixBuffer_LTT."Price 2" <> 0 then
                            TempMatrixBuffer_LTT.SetRange("Price 2", SalesLine_LT."BET FN Suggested Retail Price");
                        TempMatrixBuffer_LTT.SetRange("Location Code", SalesLine_LT."Location Code");
                        TempMatrixBuffer_LTT.SetRange("Line Type", TempMatrixBuffer_LTT."Line Type"::Quantity);
                        if TempMatrixBuffer_LTT.IsEmpty() then
                            SalesLine_LT.Delete(true);
                    until SalesLine_LT.Next() = 0;

                MatrixBuffer_PT."Line Modified" := false;
                MatrixBuffer_PT.Modify();
            until MatrixBuffer_PT.Next() = 0;
        end;
        exit(true);
    end;

    [Scope('OnPrem')]
    procedure CreateOrModifySalesLine(MatrixBuffer_PT: Record "BET FN Matrix Buffer"; VariantCode_P: Code[10]; Quantity_P: Decimal)
    var
        SalesLine_LT: Record "Sales Line";
        SalesLineCheck_LT: Record "Sales Line";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        NextLineNo_L: Integer;
        SavePrice_P: Decimal;
        SaveDiscount_P: Decimal;
        ModifyLine_L: Boolean;
        SaveSuggestedRetailPrice_P: Decimal;
        MustBeLessThanErr: Label 'must not be less than %1', Comment = '%1';
    begin
        Item_LT.Get(MatrixBuffer_PT."Item No.");

        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", MatrixBuffer_PT."Source Subtype");
        SalesLine_LT.SetRange("Document No.", MatrixBuffer_PT."Source No.");
        SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
        SalesLine_LT.SetRange("No.", MatrixBuffer_PT."Item No.");
        if (MatrixBuffer_PT.Price <> 0) then
            SalesLine_LT.SetRange("Unit Price", MatrixBuffer_PT.Price);
        if (MatrixBuffer_PT."Discount %" <> 0) then
            SalesLine_LT.SetRange("Line Discount %", MatrixBuffer_PT."Discount %");
        SalesLine_LT.SetRange("Shipment Date", MatrixBuffer_PT."Delivery Date");
        SalesLine_LT.SetRange("BET FN Latest Shipment Date", MatrixBuffer_PT."Delivery Date 2");
        if (MatrixBuffer_PT."Price 2" <> 0) then
            SalesLine_LT.SetRange("BET FN Suggested Retail Price", MatrixBuffer_PT."Price 2");
        SalesLine_LT.SetRange("Location Code", MatrixBuffer_PT."Location Code");

        if Item_LT."BET FN Identification Nos Type" = Item_LT."BET FN Identification Nos Type" then begin
            ItemVariant_LT.Reset();
            ItemVariant_LT.SetCurrentKey("Item No.");
            ItemVariant_LT.SetRange("Item No.", Item_LT."No.");
            if not ItemVariant_LT.IsEmpty() then
                SalesLine_LT.SetRange("Variant Code", VariantCode_P);
        end else
            SalesLine_LT.SetRange("Variant Code", VariantCode_P);
        SalesLine_LT.LockTable();

        if Quantity_P = 0 then
            SalesLine_LT.DeleteAll(true)
        else
            if not SalesLine_LT.IsEmpty() then begin
                SalesLine_LT.SetFilter("Quantity Shipped", '<>%1', 0);
                if SalesLine_LT.FindSet(true, false) then begin
                    repeat
                        ModifyLine_L := false;

                        SavePrice_P := SalesLine_LT."Unit Price";
                        SaveDiscount_P := SalesLine_LT."Line Discount %";
                        SaveSuggestedRetailPrice_P := SalesLine_LT."BET FN Suggested Retail Price";

                        SalesLine_LT.SetHideValidationDialog(true);

                        SalesLineCheck_LT.Copy(SalesLine_LT);
                        if SalesLineCheck_LT.Next() = 0 then begin
                            if Quantity_P <> SalesLine_LT.Quantity then begin
                                SalesLine_LT.Validate(Quantity, Quantity_P);
                                ModifyLine_L := true;
                            end;
                        end else
                            if Quantity_P > SalesLine_LT."Quantity Shipped" then begin
                                if SalesLine_LT."Quantity Shipped" <> SalesLine_LT.Quantity then begin
                                    SalesLine_LT.Validate(Quantity, SalesLine_LT."Quantity Shipped");
                                    ModifyLine_L := true;
                                end;
                                Quantity_P := Quantity_P - SalesLine_LT."Quantity Shipped";
                            end else
                                SalesLine_LT.FieldError(Quantity, StrSubstNo(MustBeLessThanErr, SalesLine_LT.FieldCaption("Quantity Shipped")));

                        if SalesLine_LT."BET FN Price From Sales Inv No" = '' then begin //BEDAV SF 18.02.16
                            if SavePrice_P <> SalesLine_LT."Unit Price" then begin
                                SalesLine_LT.Validate("Unit Price", SavePrice_P);
                                ModifyLine_L := true;
                            end;

                            if SaveDiscount_P <> SalesLine_LT."Line Discount %" then begin
                                SalesLine_LT.Validate("Line Discount %", SaveDiscount_P);
                                ModifyLine_L := true;
                            end;
                        end;  //BEDAV SF 18.02.16

                        if SaveSuggestedRetailPrice_P <> SalesLine_LT."BET FN Suggested Retail Price" then begin
                            SalesLine_LT.Validate("BET FN Suggested Retail Price", SaveSuggestedRetailPrice_P);
                            ModifyLine_L := true;
                        end;

                        if ModifyLine_L then
                            SalesLine_LT.Modify(true);
                    until (Quantity_P = 0) or (SalesLine_LT.Next() = 0);

                    SalesLine_LT.SetRange("Quantity Shipped", 0);
                    SalesLine_LT.DeleteAll(true);
                end else begin
                    SalesLine_LT.SetRange("Quantity Shipped");
                    SalesLine_LT.LockTable();
                    SalesLine_LT.FindFirst();

                    SavePrice_P := SalesLine_LT."Unit Price";
                    SaveDiscount_P := SalesLine_LT."Line Discount %";
                    SaveSuggestedRetailPrice_P := SalesLine_LT."BET FN Suggested Retail Price";

                    SalesLine_LT.SetHideValidationDialog(true);

                    if Quantity_P <> SalesLine_LT.Quantity then begin
                        SalesLine_LT.Validate(Quantity, Quantity_P);
                        ModifyLine_L := true;
                    end;

                    if SalesLine_LT."BET FN Price From Sales Inv No" = '' then begin //BEDAV SF 18.02.16
                        if SavePrice_P <> SalesLine_LT."Unit Price" then begin
                            SalesLine_LT.Validate("Unit Price", SavePrice_P);
                            ModifyLine_L := true;
                        end;

                        if SaveDiscount_P <> SalesLine_LT."Line Discount %" then begin
                            SalesLine_LT.Validate("Line Discount %", SaveDiscount_P);
                            ModifyLine_L := true;
                        end;
                    end; //BEDAV SF 18.02.16

                    if SaveSuggestedRetailPrice_P <> SalesLine_LT."BET FN Suggested Retail Price" then begin
                        SalesLine_LT.Validate("BET FN Suggested Retail Price", SaveSuggestedRetailPrice_P);
                        ModifyLine_L := true;
                    end;

                    if ModifyLine_L then
                        SalesLine_LT.Modify(true);

                    SalesLine_LT.SetFilter("Line No.", '<>%1', SalesLine_LT."Line No.");
                    SalesLine_LT.DeleteAll(true);
                end;
            end else begin
                SalesLine_LT.Reset();
                SalesLine_LT.SetRange("Document Type", MatrixBuffer_PT."Source Subtype");
                SalesLine_LT.SetRange("Document No.", MatrixBuffer_PT."Source No.");
                if SalesLine_LT.FindLast() then
                    NextLineNo_L := SalesLine_LT."Line No." + 10000
                else
                    NextLineNo_L := 10000;

                SalesLine_LT.Init();
                SalesLine_LT."Document Type" := "Sales Document Type".FromInteger(MatrixBuffer_PT."Source Subtype");
                SalesLine_LT."Document No." := MatrixBuffer_PT."Source No.";
                SalesLine_LT."Line No." := NextLineNo_L;
                SalesLine_LT.Insert(true);

                SalesLine_LT.SetHideValidationDialog(true);
                SalesLine_LT.Validate(Type, SalesLine_LT.Type::Item);
                SalesLine_LT.Validate("No.", MatrixBuffer_PT."Item No.");
                SalesLine_LT.Validate("Variant Code", VariantCode_P);
                SalesLine_LT.Validate(Quantity, Quantity_P);
                SalesLine_LT.Validate("Location Code", MatrixBuffer_PT."Location Code");
                if SalesLine_LT."BET FN Price From Sales Inv No" = '' then begin //BEDAV SF 18.02.16
                    if (MatrixBuffer_PT.Price <> 0) then
                        SalesLine_LT.Validate("Unit Price", MatrixBuffer_PT.Price);
                    if (MatrixBuffer_PT."Discount %" <> 0) then
                        SalesLine_LT.Validate("Line Discount %", MatrixBuffer_PT."Discount %");
                end;//BEDAV SF 18.02.16
                if (MatrixBuffer_PT."Price 2" <> 0) then
                    SalesLine_LT.Validate("BET FN Suggested Retail Price", MatrixBuffer_PT."Price 2");
                SalesLine_LT.Validate("Shipment Date", MatrixBuffer_PT."Delivery Date");
                SalesLine_LT."BET FN Latest Shipment Date" := MatrixBuffer_PT."Delivery Date 2";
                SalesLine_LT.Modify(true);
            end;
    end;

    [Scope('OnPrem')]
    procedure GetSeasonFilterTillCurrSeason(CurrentSeasonCode_P: Code[10]) SeasonFilterText_P: Text[1024]
    var
        Season_LT: Record "BET FN Season";
    begin
        Season_LT.Get(CurrentSeasonCode_P);

        Season_LT.Reset();
        Season_LT.SetCurrentKey("Starting Date");
        Season_LT.SetFilter("Starting Date", '..%1', Season_LT."Starting Date");
        if Season_LT.Find('-') then
            repeat
                if SeasonFilterText_P = '' then
                    SeasonFilterText_P := Season_LT.Code
                else
                    SeasonFilterText_P := SeasonFilterText_P + '|' + Season_LT.Code;
            until Season_LT.Next() = 0;

        exit(SeasonFilterText_P);
    end;

    [Scope('OnPrem')]
    procedure CopyQuantitiesToShpmtDate(var MatrixBuffer_PT: Record "BET FN Matrix Buffer"; FromShipmentDate_P: Date; FromLatestShipmentDate_P: Date; ToShipmentDate_P: Date; ToLatestShipmentDate_P: Date; var Integer_PT: Record "Integer")
    var
        TempMatrixBuffer_LTT: Record "BET FN Matrix Buffer" temporary;
        MatrixBuffer_LT: Record "BET FN Matrix Buffer";
        RecRefFrom_LTR: RecordRef;
        RecRefTo_LTR: RecordRef;
        FieldRef_LFR: FieldRef;
        Index_L: Integer;
        DecimalBuffer_L: Decimal;
        CopyAllQuantitiesQst: Label 'Copying all quantities from %1 till %2 to %3 till %4. Continue?', Comment = '%1 %2 %3 %4';
    begin
        if not Confirm(CopyAllQuantitiesQst, false, FromShipmentDate_P, FromLatestShipmentDate_P, ToShipmentDate_P, ToLatestShipmentDate_P) then
            exit;

        Integer_PT.Reset();
        Integer_PT.DeleteAll();

        MatrixBuffer_PT.Reset();
        MatrixBuffer_PT.SetRange("Line Type", MatrixBuffer_PT."Line Type"::Quantity);
        MatrixBuffer_PT.SetRange("Delivery Date", FromShipmentDate_P);
        MatrixBuffer_PT.SetRange("Delivery Date 2", FromLatestShipmentDate_P);
        if MatrixBuffer_PT.Find('-') then begin
            repeat
                if not Integer_PT.Get(MatrixBuffer_PT."Entry No. Size") then begin
                    Integer_PT.Init();
                    Integer_PT.Number := MatrixBuffer_PT."Entry No. Size";
                    Integer_PT.Insert();
                end;

                TempMatrixBuffer_LTT.Init();
                TempMatrixBuffer_LTT.TransferFields(MatrixBuffer_PT);
                TempMatrixBuffer_LTT.Insert();
            until MatrixBuffer_PT.Next() = 0;

            TempMatrixBuffer_LTT.Reset();
            TempMatrixBuffer_LTT.Find('-');
            repeat
                MatrixBuffer_PT.Reset();
                MatrixBuffer_PT.SetRange("Item No.", TempMatrixBuffer_LTT."Item No.");
                MatrixBuffer_PT.SetRange(Colour, TempMatrixBuffer_LTT.Colour);
                MatrixBuffer_PT.SetRange("Size Run", TempMatrixBuffer_LTT."Size Run");
                MatrixBuffer_PT.SetRange(Price, TempMatrixBuffer_LTT.Price);
                MatrixBuffer_PT.SetRange("Discount %", TempMatrixBuffer_LTT."Discount %");
                MatrixBuffer_PT.SetRange("Delivery Date", ToShipmentDate_P);
                MatrixBuffer_PT.SetRange("Location Code", TempMatrixBuffer_LTT."Location Code");
                MatrixBuffer_PT.SetRange("Line Type", TempMatrixBuffer_LTT."Line Type");
                MatrixBuffer_PT.SetRange("Entry No. Size", TempMatrixBuffer_LTT."Entry No. Size");
                MatrixBuffer_PT.SetRange("Location Code", TempMatrixBuffer_LTT."Location Code");
                MatrixBuffer_PT.SetRange("Source Type", TempMatrixBuffer_LTT."Source Type");
                MatrixBuffer_PT.SetRange("Source Subtype", TempMatrixBuffer_LTT."Source Subtype");
                MatrixBuffer_PT.SetRange("Source No.", TempMatrixBuffer_LTT."Source No.");
                MatrixBuffer_PT.SetRange("Delivery Date 2", ToLatestShipmentDate_P);
                if MatrixBuffer_PT.FindFirst() then begin
                    RecRefFrom_LTR.GetTable(TempMatrixBuffer_LTT);
                    RecRefTo_LTR.GetTable(MatrixBuffer_PT);
                    //FN ROP 12.06.18...
                    for Index_L := MatrixBuffer_PT.FieldNo("Field 1") to MatrixBuffer_PT.FieldNo("Field 40") do begin
                        //statt:FOR Index_L := MatrixBuffer_PT.FieldNo("Field 1") TO MatrixBuffer_PT.FieldNo("Field 20") do begin
                        // ...FN ROP 12.06.18
                        MatrixBuffer_LT := MatrixBuffer_PT;
                        if CheckIfVariantExists(MatrixBuffer_PT, MatrixBuffer_PT, Index_L) then begin
                            FieldRef_LFR := RecRefTo_LTR.Field(Index_L);
                            FieldRef_LFR.Value(Format(RecRefFrom_LTR.Field(Index_L)));
                        end;
                        MatrixBuffer_PT.Get(MatrixBuffer_LT."Entry No.");
                    end;

                    FieldRef_LFR := RecRefTo_LTR.Field(MatrixBuffer_PT.FieldNo("Quantity Total"));
                    if not Evaluate(DecimalBuffer_L, Format(RecRefFrom_LTR.Field(MatrixBuffer_PT.FieldNo("Quantity Total")))) then
                        DecimalBuffer_L := 0;
                    FieldRef_LFR.Value(DecimalBuffer_L);

                    FieldRef_LFR := RecRefTo_LTR.Field(MatrixBuffer_PT.FieldNo("Line Modified"));
                    FieldRef_LFR.Value(true);

                    RecRefTo_LTR.Modify();
                end;
            until TempMatrixBuffer_LTT.Next() = 0;
        end;
    end;

    [Scope('OnPrem')]
    procedure DeleteQuantitiesForShpmtDate(var MatrixBuffer_PT: Record "BET FN Matrix Buffer"; ShipmentDate_P: Date; LatestShipmentDate_P: Date; var Integer_PT: Record "Integer")
    var
        RecRef_LTR: RecordRef;
        FieldRef_LFR: FieldRef;
        Index_L: Integer;
        DecimalBuffer_L: Decimal;
        DeleteAllQuantitiesQst: Label 'Deleting all quantities for Order %1 Item %2, %3 till %4. Continue?', Comment = '%1 %2 %3 %4';
    begin
        if not Confirm(DeleteAllQuantitiesQst, false, MatrixBuffer_PT."Source No.", MatrixBuffer_PT."Item No.", ShipmentDate_P, LatestShipmentDate_P) then
            exit;

        Integer_PT.Reset();
        Integer_PT.DeleteAll();

        MatrixBuffer_PT.Reset();
        MatrixBuffer_PT.SetRange("Line Type", MatrixBuffer_PT."Line Type"::Quantity);
        MatrixBuffer_PT.SetRange("Delivery Date", ShipmentDate_P);
        MatrixBuffer_PT.SetRange("Delivery Date 2", LatestShipmentDate_P);
        if MatrixBuffer_PT.FindSet(true, false) then
            repeat
                if not Integer_PT.Get(MatrixBuffer_PT."Entry No. Size") then begin
                    Integer_PT.Init();
                    Integer_PT.Number := MatrixBuffer_PT."Entry No. Size";
                    Integer_PT.Insert();
                end;

                RecRef_LTR.GetTable(MatrixBuffer_PT);
                //FN ROP 12.06.18...
                for Index_L := MatrixBuffer_PT.FieldNo("Field 1") to MatrixBuffer_PT.FieldNo("Field 40") do
                    //statt:FOR Index_L := MatrixBuffer_PT.FieldNo("Field 1") TO MatrixBuffer_PT.FieldNo("Field 20") do begin
                    // ...FN ROP 12.06.18
                    if Evaluate(DecimalBuffer_L, Format(RecRef_LTR.Field(Index_L))) then begin
                        FieldRef_LFR := RecRef_LTR.Field(Index_L);
                        FieldRef_LFR.Value('');
                    end;

                FieldRef_LFR := RecRef_LTR.Field(MatrixBuffer_PT.FieldNo("Line Modified"));
                FieldRef_LFR.Value(true);

                RecRef_LTR.Modify();
            until MatrixBuffer_PT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure CopyQuantitiesToColourSizeRun(var MatrixBuffer_PT: Record "BET FN Matrix Buffer"; FromColour_P: Code[35]; FromSizeRun_P: Code[10]; ToColour_P: Code[35]; ToSizeRun_P: Code[10])
    var
        TempMatrixBuffer_LTT: Record "BET FN Matrix Buffer" temporary;
        MatrixBuffer_LT: Record "BET FN Matrix Buffer";
        RecRefFrom_LTR: RecordRef;
        RecRefTo_LTR: RecordRef;
        FieldRef_LFR: FieldRef;
        Index_L: Integer;
        DecimalBuffer_L: Decimal;
    begin
        // BEDAV USC 03.11.15 FromColour_P, ToColour_P  Code 10=>Code35
        MatrixBuffer_PT.Reset();
        MatrixBuffer_PT.SetRange("Line Type", MatrixBuffer_PT."Line Type"::Quantity);
        MatrixBuffer_PT.SetRange(Colour, FromColour_P);
        MatrixBuffer_PT.SetRange("Size Run", FromSizeRun_P);
        if MatrixBuffer_PT.Find('-') then begin
            repeat
                TempMatrixBuffer_LTT.Init();
                TempMatrixBuffer_LTT.TransferFields(MatrixBuffer_PT);
                TempMatrixBuffer_LTT.Insert();
            until MatrixBuffer_PT.Next() = 0;

            TempMatrixBuffer_LTT.Reset();
            TempMatrixBuffer_LTT.Find('-');
            repeat
                MatrixBuffer_PT.Reset();
                MatrixBuffer_PT.SetRange("Item No.", TempMatrixBuffer_LTT."Item No.");
                MatrixBuffer_PT.SetRange(Colour, ToColour_P);
                MatrixBuffer_PT.SetRange("Size Run", ToSizeRun_P);
                MatrixBuffer_PT.SetRange(Price, TempMatrixBuffer_LTT.Price);
                MatrixBuffer_PT.SetRange("Discount %", TempMatrixBuffer_LTT."Discount %");
                MatrixBuffer_PT.SetRange("Delivery Date", TempMatrixBuffer_LTT."Delivery Date");
                MatrixBuffer_PT.SetRange("Location Code", TempMatrixBuffer_LTT."Location Code");
                MatrixBuffer_PT.SetRange("Line Type", TempMatrixBuffer_LTT."Line Type");
                MatrixBuffer_PT.SetRange("Entry No. Size", TempMatrixBuffer_LTT."Entry No. Size");
                MatrixBuffer_PT.SetRange("Location Code", TempMatrixBuffer_LTT."Location Code");
                MatrixBuffer_PT.SetRange("Source Type", TempMatrixBuffer_LTT."Source Type");
                MatrixBuffer_PT.SetRange("Source Subtype", TempMatrixBuffer_LTT."Source Subtype");
                MatrixBuffer_PT.SetRange("Source No.", TempMatrixBuffer_LTT."Source No.");
                MatrixBuffer_PT.SetRange("Delivery Date 2", TempMatrixBuffer_LTT."Delivery Date 2");
                if MatrixBuffer_PT.FindFirst() then begin
                    RecRefFrom_LTR.GetTable(TempMatrixBuffer_LTT);
                    RecRefTo_LTR.GetTable(MatrixBuffer_PT);
                    //FN ROP 12.06.18...
                    for Index_L := MatrixBuffer_PT.FieldNo("Field 1") to MatrixBuffer_PT.FieldNo("Field 40") do begin
                        //statt:FOR Index_L := MatrixBuffer_PT.FieldNo("Field 1") TO MatrixBuffer_PT.FieldNo("Field 20") do begin
                        // ...FN ROp 12.06.18
                        MatrixBuffer_LT := MatrixBuffer_PT;
                        if CheckIfVariantExists(MatrixBuffer_PT, MatrixBuffer_PT, Index_L) then begin
                            FieldRef_LFR := RecRefTo_LTR.Field(Index_L);
                            FieldRef_LFR.Value(Format(RecRefFrom_LTR.Field(Index_L)));
                        end;
                        MatrixBuffer_PT.Get(MatrixBuffer_LT."Entry No.");
                    end;

                    FieldRef_LFR := RecRefTo_LTR.Field(MatrixBuffer_PT.FieldNo("Quantity Total"));
                    if not Evaluate(DecimalBuffer_L, Format(RecRefFrom_LTR.Field(MatrixBuffer_PT.FieldNo("Quantity Total")))) then
                        DecimalBuffer_L := 0;
                    FieldRef_LFR.Value(DecimalBuffer_L);

                    FieldRef_LFR := RecRefTo_LTR.Field(MatrixBuffer_PT.FieldNo("Line Modified"));
                    FieldRef_LFR.Value(true);

                    RecRefTo_LTR.Modify();
                end;
            until TempMatrixBuffer_LTT.Next() = 0;
        end;
    end;

    [Scope('OnPrem')]
    procedure DeleteQuantitiesForColSizeRun(var MatrixBuffer_PT: Record "BET FN Matrix Buffer"; Colour_P: Code[35]; SizeRun_P: Code[10])
    var
        RecRef_LTR: RecordRef;
        FieldRef_LFR: FieldRef;
        Index_L: Integer;
        DecimalBuffer_L: Decimal;
        DeleteAllQuantitiesQst: Label 'Delete all quantities for Order %1 Item %2, Colour %3, Size Run %4. Continue?', Comment = '%1 %2 %3 %4';
    begin
        // BEDAV USC 03.11.15 Colour_P Code 10=>Code35
        if not Confirm(DeleteAllQuantitiesQst, false, MatrixBuffer_PT."Source No.", MatrixBuffer_PT."Item No.", Colour_P, SizeRun_P) then
            exit;

        MatrixBuffer_PT.Reset();
        MatrixBuffer_PT.SetRange("Line Type", MatrixBuffer_PT."Line Type"::Quantity);
        MatrixBuffer_PT.SetRange(Colour, Colour_P);
        MatrixBuffer_PT.SetRange("Size Run", SizeRun_P);
        if MatrixBuffer_PT.FindSet(true, false) then
            repeat
                RecRef_LTR.GetTable(MatrixBuffer_PT);
                //FN ROP 12.06.18...
                for Index_L := MatrixBuffer_PT.FieldNo("Field 1") to MatrixBuffer_PT.FieldNo("Field 40") do
                    //FOR Index_L := MatrixBuffer_PT.FieldNo("Field 1") TO MatrixBuffer_PT.FieldNo("Field 20") do begin
                    // ...FN ROP 12.06.18
                    if Evaluate(DecimalBuffer_L, Format(RecRef_LTR.Field(Index_L))) then begin
                        FieldRef_LFR := RecRef_LTR.Field(Index_L);
                        FieldRef_LFR.Value('');
                    end;

                FieldRef_LFR := RecRef_LTR.Field(MatrixBuffer_PT.FieldNo("Line Modified"));
                FieldRef_LFR.Value(true);

                RecRef_LTR.Modify();
            until MatrixBuffer_PT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure SetNoWindows(NoWindows_P: Boolean)
    begin
        NoWindows_G := NoWindows_P;
    end;

    [Scope('OnPrem')]
    procedure SetAttributeFilters(ColourFilter_P: Text[80]; SizeRunFilter_P: Text[80]; SizeCode_P: Code[10])
    begin
        ColourFilter_G := ColourFilter_P;
        SizeRunFilter_G := SizeRunFilter_P;
        SizeCode_G := SizeCode_P;
    end;

    [Scope('OnPrem')]
    procedure SetSalesHeader(SalesHeader_PT: Record "Sales Header")
    begin
        SalesHeader_GT := SalesHeader_PT;
        SalesHeaderSet_G := true;
    end;

    [Scope('OnPrem')]
    procedure DefaultItemHasNoItemVariant(ItemNo_P: Code[20]): Boolean
    var
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
    begin
        Item_LT.Get(ItemNo_P);
        if Item_LT."BET FN Identification Nos Type" <> Item_LT."BET FN Identification Nos Type"::Default then
            exit(false);

        ItemVariant_LT.Reset();
        ItemVariant_LT.SetCurrentKey("Item No.");
        ItemVariant_LT.SetRange("Item No.", Item_LT."No.");
        exit(ItemVariant_LT.IsEmpty());
    end;

    [Scope('OnPrem')]
    procedure CreateTotalsForField(var MatrixBuffer_PT: Record "BET FN Matrix Buffer"; EntryNoSize_P: Integer; xMatrixBuffer_PT: Record "BET FN Matrix Buffer"; FieldNo_P: Integer)
    var
        TempMatrixBuffer_LTT: Record "BET FN Matrix Buffer" temporary;
        RecRefQuantityLine_LTR: RecordRef;
        xRecRefQuantityLine_LTR: RecordRef;
        RecRefSumLine_LTR: RecordRef;
        FieldRefSumLine_LFR: FieldRef;
        FieldRefQuantityLine_LFR: FieldRef;
        xFieldRefQuantityLine_LFR: FieldRef;
        DecimalBuffer_L: Decimal;
        xDecimalBuffer_L: Decimal;
        SumDecimalBuffer_L: Decimal;
    begin
        TempMatrixBuffer_LTT.CopyFilters(MatrixBuffer_PT);
        TempMatrixBuffer_LTT := MatrixBuffer_PT;

        if not (MatrixBuffer_PT."Line Type" in [MatrixBuffer_PT."Line Type"::Quantity,
                                                MatrixBuffer_PT."Line Type"::"Quantity to Receive",
                                                MatrixBuffer_PT."Line Type"::"Quantity Lot Base"])
        then
            exit;

        if (FieldNo_P < MatrixBuffer_PT.FieldNo("Field 1")) or
          //FN ROP 12.06.18...
          (FieldNo_P > MatrixBuffer_PT.FieldNo("Field 40"))
        //statt:(FieldNo_P > MatrixBuffer_PT.FieldNo("Field 20"))
        // ...FN ROP 12.06.18
        then
            exit;

        //Zeilensumme
        RecRefQuantityLine_LTR.GetTable(MatrixBuffer_PT);
        FieldRefQuantityLine_LFR := RecRefQuantityLine_LTR.Field(FieldNo_P);

        xRecRefQuantityLine_LTR.GetTable(xMatrixBuffer_PT);
        xFieldRefQuantityLine_LFR := xRecRefQuantityLine_LTR.Field(FieldNo_P);

        Clear(DecimalBuffer_L);
        Clear(xDecimalBuffer_L);
        Clear(SumDecimalBuffer_L);

        if not Evaluate(DecimalBuffer_L, Format(FieldRefQuantityLine_LFR)) then
            DecimalBuffer_L := 0;

        if not Evaluate(xDecimalBuffer_L, Format(xFieldRefQuantityLine_LFR)) then
            xDecimalBuffer_L := 0;

        MatrixBuffer_PT."Quantity Total" := MatrixBuffer_PT."Quantity Total" - xDecimalBuffer_L + DecimalBuffer_L;
        MatrixBuffer_PT.Modify();
        UpdateLineAmountForField(MatrixBuffer_PT, FieldNo_P, xDecimalBuffer_L, DecimalBuffer_L);

        //Gesamtsumme
        MatrixBuffer_PT.Reset();
        if MatrixBuffer_PT."Line Type" = MatrixBuffer_PT."Line Type"::Quantity then
            MatrixBuffer_PT.SetRange("Line Type", MatrixBuffer_PT."Line Type"::Total)
        else
            MatrixBuffer_PT.SetRange("Line Type", MatrixBuffer_PT."Line Type"::"Total Receipt");
        // beterna DAN 17.11.17..
        //MatrixBuffer_PT.SetRange("Entry No. Size",EntryNoSize_P);
        MatrixBuffer_PT.SetRange("Item No.", TempMatrixBuffer_LTT."Item No.");
        // ..beterna DAN 17.11.17
        MatrixBuffer_PT.SetRange("Lot Code", TempMatrixBuffer_LTT."Lot Code"); // BEDAV THK 29.12.15
        if MatrixBuffer_PT.FindFirst() then begin
            RecRefSumLine_LTR.GetTable(MatrixBuffer_PT);
            FieldRefSumLine_LFR := RecRefSumLine_LTR.Field(FieldNo_P);

            if not Evaluate(SumDecimalBuffer_L, Format(FieldRefSumLine_LFR)) then
                SumDecimalBuffer_L := 0;

            if (SumDecimalBuffer_L - xDecimalBuffer_L + DecimalBuffer_L) <> 0 then
                FieldRefSumLine_LFR.Value(Format(SumDecimalBuffer_L - xDecimalBuffer_L + DecimalBuffer_L))
            else
                FieldRefSumLine_LFR.Value(Format(''));

            FieldRefSumLine_LFR := RecRefSumLine_LTR.Field(MatrixBuffer_PT.FieldNo("Quantity Total"));

            FieldRefSumLine_LFR.Value(MatrixBuffer_PT."Quantity Total" - xDecimalBuffer_L + DecimalBuffer_L);
            RecRefSumLine_LTR.Modify();
            RecRefSumLine_LTR.SetTable(MatrixBuffer_PT);
            UpdateLineAmountForField(MatrixBuffer_PT, FieldNo_P, xDecimalBuffer_L, DecimalBuffer_L);
        end;

        //Cursor setzen
        MatrixBuffer_PT.Reset();
        MatrixBuffer_PT.CopyFilters(TempMatrixBuffer_LTT);
        MatrixBuffer_PT.Get(TempMatrixBuffer_LTT."Entry No.");
    end;

    [Scope('OnPrem')]
    procedure UpdateLineAmountForField(var MatrixBuffer_PT: Record "BET FN Matrix Buffer"; FieldNo_P: Integer; xQuantity_P: Decimal; Quantity_P: Decimal)
    var
        SalesHeader_LT: Record "Sales Header";
        PurchHeader_LT: Record "Purchase Header";
        WhseRcptLine_LT: Record "Warehouse Receipt Line";
        AdviceHeader_LT: Record "BET FN Advice Header";
        TempSalesLine_LTT: Record "Sales Line" temporary;
        TempPurchLine_LTT: Record "Purchase Line" temporary;
        ItemVariant_LT: Record "Item Variant";
        SalesPriceCalcFunctions_LC: Codeunit "BET FN Sales Price Calc Funcs";
        PurchPriceCalcFunctions_LC: Codeunit "BET FN Purchase Pr Calc Funcs";
        RecRef_LTR: RecordRef;
        RecRefSize_LTR: RecordRef;
        RecRefPrice_LTR: RecordRef;
        DecimalBuffer_L: Decimal;
        Price_L: Decimal;
        RetPrice_L: Decimal;
        LineAmountTotal_L: Decimal;
        Size_L: Code[10];
        Index_L: Integer;
        CurrentEntryNo_L: Integer;
        EntryNoPrice_L: Integer;
        EntryNoSize_L: Integer;
        CalcPrices_L: Boolean;
        VendorNo_L: Code[20];
        Colour_L: Code[35];
        SizeRun_L: Code[10];
    begin
        // BEDAV USC 03.11.15 Colour_L Code 10=>Code35
        if (MatrixBuffer_PT."Source Type" = Database::"Transfer Line") or
           (MatrixBuffer_PT."Source Type" = Database::"BET FN Distribution Line Purch")
        then
            exit;

        CurrentEntryNo_L := MatrixBuffer_PT."Entry No.";
        EntryNoPrice_L := MatrixBuffer_PT."Entry No. Price";
        EntryNoSize_L := MatrixBuffer_PT."Entry No. Size";
        Colour_L := MatrixBuffer_PT.Colour;
        SizeRun_L := MatrixBuffer_PT."Size Run";

        if (EntryNoSize_L = 0) or
           (MatrixBuffer_PT."Source No." = '')
        then
            exit;

        RecRef_LTR.GetTable(MatrixBuffer_PT);
        if EntryNoPrice_L = 0 then
            CalcPrices_L := true
        else begin
            MatrixBuffer_PT.Get(EntryNoPrice_L);
            RecRefPrice_LTR.GetTable(MatrixBuffer_PT);
        end;

        MatrixBuffer_PT.Get(EntryNoSize_L);
        RecRefSize_LTR.GetTable(MatrixBuffer_PT);

        Index_L := FieldNo_P;
        Clear(Size_L);
        Clear(DecimalBuffer_L);
        Clear(Price_L);


        if RecRef_LTR.FieldExist(Index_L) then begin
            if not Evaluate(DecimalBuffer_L, Format(RecRef_LTR.Field(Index_L))) then
                DecimalBuffer_L := 0;
            if Evaluate(Size_L, Format(RecRefSize_LTR.Field(Index_L))) and
               (Size_L <> '')
            then begin
                if not CalcPrices_L then begin
                    if not Evaluate(Price_L, Format(RecRefPrice_LTR.Field(Index_L))) then
                        Price_L := 0;
                end else begin
                    ItemVariant_LT.Reset();
                    ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
                    ItemVariant_LT.SetRange("Item No.", MatrixBuffer_PT."Item No.");
                    ItemVariant_LT.SetRange("BET FN Size Run", SizeRun_L);
                    ItemVariant_LT.SetRange("BET FN Colour", Colour_L);
                    ItemVariant_LT.SetRange("BET FN Size", Size_L);
                    if ItemVariant_LT.FindFirst() then;

                    if MatrixBuffer_PT."Source Type" = Database::"Sales Line" then begin
                        if not GetPriceFromSalesLine(MatrixBuffer_PT, ItemVariant_LT.Code, Price_L, RetPrice_L) then begin
                            Clear(TempSalesLine_LTT);
                            SalesHeader_LT.Get(MatrixBuffer_PT."Source Subtype", MatrixBuffer_PT."Source No.");
                            SalesPriceCalcFunctions_LC.GetSalesPrice_FN(TempSalesLine_LTT, SalesHeader_LT."Sell-to Customer No.",
                                                                  MatrixBuffer_PT."Item No.", ItemVariant_LT,
                                                                  SalesHeader_LT."Currency Code", SalesHeader_LT."BET FN Order Season",
                                                                  SalesHeader_LT."Customer Price Group", SalesHeader_LT."Order Date");
                            Price_L := TempSalesLine_LTT."Unit Price";
                        end;
                    end else
                        if MatrixBuffer_PT."Source Type" <> Database::"Warehouse Receipt Line" then begin
                            if not GetPriceFromPurchLine(MatrixBuffer_PT, ItemVariant_LT.Code, Price_L) then begin
                                Clear(TempPurchLine_LTT);
                                PurchHeader_LT.Get(MatrixBuffer_PT."Source Subtype", MatrixBuffer_PT."Source No.");
                                PurchPriceCalcFunctions_LC.SetPurchHeader_FN(PurchHeader_LT);
                                PurchPriceCalcFunctions_LC.GetPurchPrice_FN(TempPurchLine_LTT, PurchHeader_LT."Pay-to Vendor No.",
                                                                      MatrixBuffer_PT."Item No.", ItemVariant_LT,
                                                                      PurchHeader_LT."Currency Code", PurchHeader_LT."Order Date", '',
                                                                      PurchHeader_LT."BET FN Order Season");
                                Price_L := TempPurchLine_LTT."Direct Unit Cost";
                            end;
                        end else
                            if not GetPriceFromRcptLine(MatrixBuffer_PT, ItemVariant_LT.Code, 1, Price_L) then begin
                                Clear(TempPurchLine_LTT);
                                Clear(VendorNo_L);
                                WhseRcptLine_LT.Reset();
                                WhseRcptLine_LT.SetRange("No.", MatrixBuffer_PT."Source No.");
                                if WhseRcptLine_LT.FindFirst() then begin
                                    case WhseRcptLine_LT."Source Type" of
                                        Database::"Purchase Line":
                                            begin
                                                PurchHeader_LT.Get(WhseRcptLine_LT."Source Subtype",
                                                                   WhseRcptLine_LT."Source No.");
                                                VendorNo_L := PurchHeader_LT."Pay-to Vendor No.";
                                            end;
                                        Database::"BET FN Advice Line":
                                            begin
                                                AdviceHeader_LT.Get(WhseRcptLine_LT."Source No.");
                                                if PurchHeader_LT.Get(PurchHeader_LT."Document Type"::Order, AdviceHeader_LT."First Order No.") then // BEDAV THK 14.04.16 statt "Order No."
                                                    VendorNo_L := PurchHeader_LT."Pay-to Vendor No.";
                                            end;
                                    end;

                                    if VendorNo_L <> '' then begin
                                        PurchPriceCalcFunctions_LC.SetPurchHeader_FN(PurchHeader_LT);
                                        PurchPriceCalcFunctions_LC.GetPurchPrice_FN(TempPurchLine_LTT, VendorNo_L,
                                                                              MatrixBuffer_PT."Item No.", ItemVariant_LT,
                                                                              PurchHeader_LT."Currency Code", PurchHeader_LT."Order Date", '',
                                                                              PurchHeader_LT."BET FN Order Season");
                                        Price_L := TempPurchLine_LTT."Direct Unit Cost";
                                    end;
                                end;
                            end;
                end;

                LineAmountTotal_L := LineAmountTotal_L + (DecimalBuffer_L * Price_L);
            end;
        end;

        MatrixBuffer_PT.Get(CurrentEntryNo_L);
        Price_L := Price_L - Round(Price_L * MatrixBuffer_PT."Discount %" / 100, 0.01);


        MatrixBuffer_PT."Amount Total" := MatrixBuffer_PT."Amount Total" -
                                          (xQuantity_P * Price_L) +
                                          (Quantity_P * Price_L);
        MatrixBuffer_PT.Modify();
    end;

    [Scope('OnPrem')]
    procedure UpdateTotalLineAmount(var MatrixBuffer_PT: Record "BET FN Matrix Buffer")
    var
        SalesHeader_LT: Record "Sales Header";
        PurchHeader_LT: Record "Purchase Header";
        WhseRcptLine_LT: Record "Warehouse Receipt Line";
        AdviceHeader_LT: Record "BET FN Advice Header";
        TempSalesLine_LTT: Record "Sales Line" temporary;
        TempPurchLine_LTT: Record "Purchase Line" temporary;
        ItemVariant_LT: Record "Item Variant";
        SalesPriceCalcFunctions_LC: Codeunit "BET FN Sales Price Calc Funcs";
        PurchPriceCalcFunctions_LC: Codeunit "BET FN Purchase Pr Calc Funcs";
        RecRef_LTR: RecordRef;
        RecRefSize_LTR: RecordRef;
        RecRefPrice_LTR: RecordRef;
        DecimalBuffer_L: Decimal;
        Price_L: Decimal;
        RetPrice_L: Decimal;
        LineAmountTotal_L: Decimal;
        LineDiscountAmount_L: Decimal;
        Size_L: Code[10];
        Index_L: Integer;
        CurrentEntryNo_L: Integer;
        EntryNoPrice_L: Integer;
        EntryNoSize_L: Integer;
        CalcPrices_L: Boolean;
        VendorNo_L: Code[20];
        Colour_L: Code[10];
        SizeRun_L: Code[10];
    begin
        if MatrixBuffer_PT."Source Type" = Database::"Transfer Line" then
            exit;

        CurrentEntryNo_L := MatrixBuffer_PT."Entry No.";
        EntryNoPrice_L := MatrixBuffer_PT."Entry No. Price";
        EntryNoSize_L := MatrixBuffer_PT."Entry No. Size";
        SizeRun_L := MatrixBuffer_PT."Size Run";

        if (EntryNoSize_L = 0) or
           (MatrixBuffer_PT."Source No." = '')
        then
            exit;

        RecRef_LTR.GetTable(MatrixBuffer_PT);
        if EntryNoPrice_L = 0 then
            CalcPrices_L := true
        else begin
            MatrixBuffer_PT.Get(EntryNoPrice_L);
            RecRefPrice_LTR.GetTable(MatrixBuffer_PT);
        end;

        MatrixBuffer_PT.Get(EntryNoSize_L);
        RecRefSize_LTR.GetTable(MatrixBuffer_PT);

        //FN ROP 12.06.18...
        for Index_L := MatrixBuffer_PT.FieldNo("Field 1") to MatrixBuffer_PT.FieldNo("Field 40") do begin
            //statt:FOR Index_L := MatrixBuffer_PT.FieldNo("Field 1") TO MatrixBuffer_PT.FieldNo("Field 20") do begin
            // ...FN ROP 12.06.18
            Clear(Size_L);
            Clear(DecimalBuffer_L);
            Clear(Price_L);

            if RecRef_LTR.FieldExist(Index_L) then begin
                if not Evaluate(DecimalBuffer_L, Format(RecRef_LTR.Field(Index_L))) then
                    DecimalBuffer_L := 0;
                if Evaluate(Size_L, Format(RecRefSize_LTR.Field(Index_L))) and
                   (Size_L <> '')
                then begin
                    if not CalcPrices_L then
                        if not Evaluate(Price_L, Format(RecRefPrice_LTR.Field(Index_L))) then
                            Price_L := 0
                        else begin
                            ItemVariant_LT.Reset();
                            ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
                            ItemVariant_LT.SetRange("Item No.", MatrixBuffer_PT."Item No.");
                            ItemVariant_LT.SetRange("BET FN Size Run", SizeRun_L);
                            ItemVariant_LT.SetRange("BET FN Colour", Colour_L);
                            ItemVariant_LT.SetRange("BET FN Size", Size_L);
                            if ItemVariant_LT.FindFirst() then;

                            if MatrixBuffer_PT."Source Type" = Database::"Sales Line" then
                                if not GetPriceFromSalesLine(MatrixBuffer_PT, ItemVariant_LT.Code, Price_L, RetPrice_L) then begin
                                    Clear(TempSalesLine_LTT);
                                    SalesHeader_LT.Get(MatrixBuffer_PT."Source Subtype", MatrixBuffer_PT."Source No.");
                                    SalesPriceCalcFunctions_LC.GetSalesPrice_FN(TempSalesLine_LTT, SalesHeader_LT."Sell-to Customer No.",
                                                                          MatrixBuffer_PT."Item No.", ItemVariant_LT,
                                                                          SalesHeader_LT."Currency Code", SalesHeader_LT."BET FN Order Season",
                                                                          SalesHeader_LT."Customer Price Group", SalesHeader_LT."Order Date");
                                    Price_L := TempSalesLine_LTT."Unit Price";
                                end
                                else
                                    if MatrixBuffer_PT."Source Type" <> Database::"Warehouse Receipt Line" then
                                        if not GetPriceFromPurchLine(MatrixBuffer_PT, ItemVariant_LT.Code, Price_L) then begin
                                            Clear(TempPurchLine_LTT);
                                            PurchHeader_LT.Get(MatrixBuffer_PT."Source Subtype", MatrixBuffer_PT."Source No.");
                                            PurchPriceCalcFunctions_LC.GetPurchPrice_FN(TempPurchLine_LTT, PurchHeader_LT."Pay-to Vendor No.",
                                                                                  MatrixBuffer_PT."Item No.", ItemVariant_LT,
                                                                                  PurchHeader_LT."Currency Code", PurchHeader_LT."Order Date", '', '');
                                            Price_L := TempPurchLine_LTT."Direct Unit Cost";
                                        end
                                        else
                                            if not GetPriceFromRcptLine(MatrixBuffer_PT, ItemVariant_LT.Code, 1, Price_L) then begin
                                                Clear(TempPurchLine_LTT);
                                                Clear(VendorNo_L);
                                                WhseRcptLine_LT.Reset();
                                                WhseRcptLine_LT.SetRange("No.", MatrixBuffer_PT."Source No.");
                                                if WhseRcptLine_LT.FindFirst() then begin
                                                    case WhseRcptLine_LT."Source Type" of
                                                        Database::"Purchase Line":
                                                            begin
                                                                PurchHeader_LT.Get(WhseRcptLine_LT."Source Subtype",
                                                                                   WhseRcptLine_LT."Source No.");
                                                                VendorNo_L := PurchHeader_LT."Pay-to Vendor No.";
                                                            end;
                                                        Database::"BET FN Advice Line":
                                                            begin
                                                                AdviceHeader_LT.Get(WhseRcptLine_LT."Source No.");
                                                                if PurchHeader_LT.Get(PurchHeader_LT."Document Type"::Order, AdviceHeader_LT."First Order No.") then // BEDAV THK 14.04.16 statt "Order No."
                                                                    VendorNo_L := PurchHeader_LT."Pay-to Vendor No.";
                                                            end;
                                                    end;

                                                    if VendorNo_L <> '' then begin
                                                        PurchPriceCalcFunctions_LC.GetPurchPrice_FN(TempPurchLine_LTT, VendorNo_L,
                                                                                              MatrixBuffer_PT."Item No.", ItemVariant_LT,
                                                                                              PurchHeader_LT."Currency Code", PurchHeader_LT."Order Date", '', '');
                                                        Price_L := TempPurchLine_LTT."Direct Unit Cost";
                                                    end;
                                                end;
                                            end;
                        end;

                    LineAmountTotal_L := LineAmountTotal_L + (DecimalBuffer_L * Price_L);
                end;
            end;
        end;

        MatrixBuffer_PT.Get(CurrentEntryNo_L);
        LineDiscountAmount_L := Round(Round(MatrixBuffer_PT."Quantity Total" * MatrixBuffer_PT.Price, 0.01) *
          MatrixBuffer_PT."Discount %" / 100, 0.01);
        MatrixBuffer_PT."Amount Total" := LineAmountTotal_L - LineDiscountAmount_L;
        MatrixBuffer_PT.Modify();
    end;

    [Scope('OnPrem')]
    procedure GetPriceFromSalesLine(var MatrixBuffer_PT: Record "BET FN Matrix Buffer"; VariantCode_P: Code[10]; var Price_P: Decimal; var RetPrice_P: Decimal): Boolean
    var
        SalesLine_LT: Record "Sales Line";
    begin
        Clear(Price_P);
        Clear(RetPrice_P);

        SalesLine_LT.Reset();
        SalesLine_LT.SetRange("Document Type", MatrixBuffer_PT."Source Subtype");
        SalesLine_LT.SetRange("Document No.", MatrixBuffer_PT."Source No.");
        SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
        SalesLine_LT.SetRange("No.", MatrixBuffer_PT."Item No.");
        SalesLine_LT.SetRange("Variant Code", VariantCode_P);
        SalesLine_LT.LockTable();
        if SalesLine_LT.FindFirst() then begin
            Price_P := SalesLine_LT."Unit Price";
            RetPrice_P := SalesLine_LT."BET FN Suggested Retail Price";
            exit(true);
        end else
            exit(false);
    end;

    [Scope('OnPrem')]
    procedure GetPriceFromPurchLine(var MatrixBuffer_PT: Record "BET FN Matrix Buffer"; VariantCode_P: Code[10]; var Price_P: Decimal): Boolean
    var
        PurchLine_LT: Record "Purchase Line";
    begin
        PurchLine_LT.Reset();
        PurchLine_LT.SetRange("Document Type", MatrixBuffer_PT."Source Subtype");
        PurchLine_LT.SetRange("Document No.", MatrixBuffer_PT."Source No.");
        PurchLine_LT.SetRange(Type, PurchLine_LT.Type::Item);
        PurchLine_LT.SetRange("No.", MatrixBuffer_PT."Item No.");
        PurchLine_LT.SetRange("Variant Code", VariantCode_P);
        PurchLine_LT.LockTable();
        if PurchLine_LT.FindFirst() then begin
            Price_P := PurchLine_LT."Direct Unit Cost";
            exit(true);
        end else
            exit(false);
    end;

    [Scope('OnPrem')]
    procedure GetPriceFromRcptLine(var MatrixBuffer_PT: Record "BET FN Matrix Buffer"; VariantCode_P: Code[10]; InsertWhat_P: Option Both,"Whole Sales Price","Suggested Retail Price"; var Price_P: Decimal): Boolean
    var
        WhseRcptLine_LT: Record "Warehouse Receipt Line";
    begin
        WhseRcptLine_LT.Reset();
        WhseRcptLine_LT.SetRange("No.", MatrixBuffer_PT."Source No.");
        WhseRcptLine_LT.SetRange("Item No.", MatrixBuffer_PT."Item No.");
        WhseRcptLine_LT.SetRange("Variant Code", VariantCode_P);
        if WhseRcptLine_LT.FindFirst() then begin
            Price_P := WhseRcptLine_LT."BET FN Direct Unit Cost";
            exit(true);
        end else
            exit(false);
    end;

    [Scope('OnPrem')]
    procedure GetCountrySizeTranslations(SizesAssigned_PT: Record "BET FN Sizes Assigned"; CountryArray_P: array[10] of Code[10]; var ReferenceSizeArray_P: array[10] of Code[10])
    var
        CountrySizeTranslation_LT: Record "BET FN Country Size Tranln";
        Index_L: Integer;
    begin
        //Für die aktivierten Länder die Referenzgrößen ermitteln
        Clear(ReferenceSizeArray_P);
        for Index_L := 1 to ArrayLen(CountryArray_P) do
            if CountryArray_P[Index_L] <> '' then
                if CountrySizeTranslation_LT.Get(SizesAssigned_PT."Size Run", SizesAssigned_PT.Size, CountryArray_P[Index_L]) then
                    ReferenceSizeArray_P[Index_L] := CountrySizeTranslation_LT."Reference Size";
    end;

    [Scope('OnPrem')]
    procedure SetCountrySizeTranslation(SizesAssigned_PT: Record "BET FN Sizes Assigned"; Country_P: Code[10]; ReferenceSize_P: Code[10])
    var
        CountrySizeTranslation_LT: Record "BET FN Country Size Tranln";
    begin
        if ReferenceSize_P <> '' then begin
            ExistsCountrySizeTranslation(SizesAssigned_PT, Country_P, ReferenceSize_P, true);
            if CountrySizeTranslation_LT.Get(SizesAssigned_PT."Size Run", SizesAssigned_PT.Size, Country_P) then begin
                CountrySizeTranslation_LT."Reference Size" := ReferenceSize_P;
                CountrySizeTranslation_LT.Modify();
            end else begin
                CountrySizeTranslation_LT.Init();
                CountrySizeTranslation_LT."Size Run" := SizesAssigned_PT."Size Run";
                CountrySizeTranslation_LT.Size := SizesAssigned_PT.Size;
                CountrySizeTranslation_LT."Country Code" := Country_P;
                CountrySizeTranslation_LT."Reference Size" := ReferenceSize_P;
                CountrySizeTranslation_LT.Insert();
            end;
        end else
            if CountrySizeTranslation_LT.Get(SizesAssigned_PT."Size Run", SizesAssigned_PT.Size, Country_P) then
                CountrySizeTranslation_LT.Delete();
    end;

    [Scope('OnPrem')]
    procedure ExistsCountrySizeTranslation(SizesAssigned_PT: Record "BET FN Sizes Assigned"; Country_P: Code[10]; ReferenceSize_P: Code[10]; ThrowError_P: Boolean): Boolean
    var
        CountrySizeTranslation_LT: Record "BET FN Country Size Tranln";
        ReferenceSizeExistsForCountryErr: Label 'The reference Size %2 exists for the country %1.', Comment = '%1 %2';
    begin
        // Fashion beterna SFI 29.06.18
        if ReferenceSize_P = '' then
            exit(false);

        CountrySizeTranslation_LT.Reset();
        CountrySizeTranslation_LT.SetRange("Size Run", SizesAssigned_PT."Size Run");
        //CountrySizeTranslation_LT.SetRange(Size,SizesAssigned_PT.Size);
        CountrySizeTranslation_LT.SetRange("Country Code", Country_P);
        CountrySizeTranslation_LT.SetRange("Reference Size", ReferenceSize_P);
        if CountrySizeTranslation_LT.IsEmpty() then
            exit(false);

        if ThrowError_P then
            Error(ReferenceSizeExistsForCountryErr, Country_P, ReferenceSize_P);

        exit(true);
    end;

    [Scope('OnPrem')]
    procedure CheckCountryForSizeTranslation(var CountryRegion_PT: Record "Country/Region"; ThrowError_P: Boolean)
    var
        CountrySizeTranslation_LT: Record "BET FN Country Size Tranln";
        CountryRegion_LT: Record "Country/Region";
        DeleteAllQst: Label 'Deleting all %1 for %2 %3. Continue?', Comment = '%1 %2 %3';
        FurtherCreationNotSupportedErr: Label 'Creating of further %1 is not supported.', Comment = '%1';
    begin
        if CountryRegion_PT."BET FN Reference Size" then begin
            //Aktuell ist über die Matrix-Erfassung der Übersetzungen ein Array DIM 10 hinterlegt
            Clear(CountryRegion_LT);
            CountryRegion_LT.SetCurrentKey("BET FN Reference Size");
            CountryRegion_LT.SetRange("BET FN Reference Size", true);
            if CountryRegion_LT.Count() >= 10 then
                if ThrowError_P then
                    Error(FurtherCreationNotSupportedErr, CountrySizeTranslation_LT.TableCaption())
                else begin
                    CountryRegion_PT."BET FN Reference Size" := false;
                    exit;
                end;

        end else begin
            Clear(CountrySizeTranslation_LT);
            CountrySizeTranslation_LT.SetCurrentKey("Country Code");
            CountrySizeTranslation_LT.SetRange("Country Code", CountryRegion_PT.Code);
            CountrySizeTranslation_LT.SetFilter(Size, '<>%1', '');
            if not CountrySizeTranslation_LT.IsEmpty() then begin
                if not Confirm(DeleteAllQst, true, CountrySizeTranslation_LT.TableCaption(), CountryRegion_PT.TableCaption(), CountryRegion_PT.Code) then
                    exit;

                CountrySizeTranslation_LT.FindSet(true, false);
                repeat
                    CountrySizeTranslation_LT.Delete();
                until CountrySizeTranslation_LT.Next() = 0;
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure GetCountriesForSizeTranslation(SizeRun_P: Code[10]; var CountryArray_P: array[10] of Code[10])
    var
        CountryRegion_LT: Record "Country/Region";
        Index_L: Integer;
    begin
        Clear(CountryArray_P);
        CountryRegion_LT.Reset();
        CountryRegion_LT.SetCurrentKey("BET FN Reference Size");
        CountryRegion_LT.SetRange("BET FN Reference Size", true);

        if not CountryRegion_LT.IsEmpty() then begin
            CountryRegion_LT.FindSet(false, false);
            Index_L := 0;
            repeat
                Index_L += 1;
                CountryArray_P[Index_L] := CountryRegion_LT.Code;
            until (CountryRegion_LT.Next() = 0) or (Index_L = ArrayLen(CountryArray_P));
        end;
    end;

    [Scope('OnPrem')]
    procedure GetSizeTranslationByCountry(SizeRunCode_P: Code[10]; Size_P: Code[10]; Country_P: Code[10]; PrintReferenceSize_P: Boolean): Code[10]
    var
        CountrySizeTranslation_LT: Record "BET FN Country Size Tranln";
    begin
        // Aufruf zum Befüllen des Print Matrix Containers
        Clear(CountrySizeTranslation_LT);
        if (CountrySizeTranslation_LT.Get(SizeRunCode_P, Size_P, Country_P))
        and (CountrySizeTranslation_LT."Reference Size" <> '')
        and PrintReferenceSize_P
        then
            exit(CountrySizeTranslation_LT."Reference Size")
        else
            exit(Size_P);
    end;

    [Scope('OnPrem')]
    procedure GetSizeRunExtensionTranslationByCountry(SizeRunCode_P: Code[10]; Country_P: Code[10]; PrintReferenceSize_P: Boolean): Text[10]
    var
        CountrySizeTranslation_LT: Record "BET FN Country Size Tranln";
        Code_L: Code[10];
        FormatTxt: Label ' %1%2', Comment = '%1 %2';
    begin
        Clear(CountrySizeTranslation_LT);
        CountrySizeTranslation_LT.SetRange("Size Run", SizeRunCode_P);
        CountrySizeTranslation_LT.SetRange("Country Code", Country_P);
        CountrySizeTranslation_LT.SetFilter("Reference Size", '<>$1', '');

        if (not CountrySizeTranslation_LT.IsEmpty())
        and PrintReferenceSize_P
        then begin
            Code_L := StrSubstNo(FormatTxt, '-', Country_P);
            exit(Code_L);
        end else
            exit('');
    end;

    [Scope('OnPrem')]
    procedure CheckMatrixForInsertRefSizes(RecordRefSize_PRR: RecordRef; var MatrixBuffer_PTT: Record "BET FN Matrix Buffer" temporary; ItemNo_P: Code[20]; SizeRun_P: Code[10]; Colour_P: Code[10]; CountryRegionCode_P: Code[10]): Boolean
    var
        MatrixBuffer_LT: Record "BET FN Matrix Buffer";
        MatrixBufferSize_LT: Record "BET FN Matrix Buffer";
        CountrySizeTranslation_LT: Record "BET FN Country Size Tranln";
        ReadyToInsert_L: Boolean;
    begin
        CountrySizeTranslation_LT.Reset();
        CountrySizeTranslation_LT.SetFilter("Size Run", SizeRun_P);
        CountrySizeTranslation_LT.SetRange("Country Code", CountryRegionCode_P);
        if CountrySizeTranslation_LT.IsEmpty() then
            exit(false);

        Clear(ReadyToInsert_L);
        MatrixBuffer_LT.CopyFilters(MatrixBuffer_PTT);
        RecordRefSize_PRR.SetTable(MatrixBufferSize_LT);

        MatrixBuffer_PTT.Reset();
        MatrixBuffer_PTT.SetRange("Source Type", MatrixBufferSize_LT."Source Type");
        MatrixBuffer_PTT.SetRange("Source Subtype", MatrixBufferSize_LT."Source Subtype");
        MatrixBuffer_PTT.SetRange("Source No.", MatrixBufferSize_LT."Source No.");

        MatrixBuffer_PTT.SetRange("Line Type", MatrixBuffer_LT."Line Type"::"Reference Size");
        MatrixBuffer_PTT.SetRange("Item No.", ItemNo_P);
        MatrixBuffer_PTT.SetRange("Size Run", SizeRun_P);
        MatrixBuffer_PTT.SetRange(Colour, Colour_P);

        ReadyToInsert_L := MatrixBuffer_PTT.IsEmpty();
        MatrixBuffer_PTT.CopyFilters(MatrixBuffer_LT);

        exit(ReadyToInsert_L);
    end;

    [Scope('OnPrem')]
    procedure SetReferenceSizes(RecordRef_PRR: RecordRef; var MatrixBuffer_PTT: Record "BET FN Matrix Buffer" temporary; Item_PT: Record Item; var NextEntryNo_P: Integer; CountryRegionCode_P: Code[10])
    var
        CountrySizeTranslation_LT: Record "BET FN Country Size Tranln";
        RecordRef_LRR: RecordRef;
        FieldRef_LFR: FieldRef;
        FieldRefSize_LFR: FieldRef;
        Index_L: Integer;
        Size_L: Code[10];
    begin
        CountrySizeTranslation_LT.Reset();
        CountrySizeTranslation_LT.SetFilter("Size Run", MatrixBuffer_PTT.GetFilter("Size Run"));
        CountrySizeTranslation_LT.SetRange("Country Code", CountryRegionCode_P);
        if CountrySizeTranslation_LT.IsEmpty() then
            exit;

        RecordRef_LRR.GetTable(MatrixBuffer_PTT);
        for Index_L := MatrixBuffer_PTT.FieldNo("Field 1") to MatrixBuffer_PTT.FieldNo("Field 40") do
            if RecordRef_PRR.FieldExist(Index_L)
            then begin
                //Größe
                FieldRefSize_LFR := RecordRef_PRR.Field(Index_L);
                Size_L := FieldRefSize_LFR.Value();
                FieldRef_LFR := RecordRef_LRR.Field(Index_L);

                if CountrySizeTranslation_LT.Get(MatrixBuffer_PTT."Size Run", Size_L, CountryRegionCode_P)
                then
                    //Eintragen der Referenz-Größe
                    FieldRef_LFR.Value(CountrySizeTranslation_LT."Reference Size")
                else
                    FieldRef_LFR.Value('');//Sonst Größe von der internen GG Zeile
            end;
        RecordRef_LRR.Modify();
    end;

    [Scope('OnPrem')]
    procedure SetReferenceSizesPurch(RecordRef_PRR: RecordRef; PurchaseLineMatrix_PT: Record "BET FN Purchase Line Matrix"; Item_PT: Record Item; var NextEntryNo_P: Integer; CountryRegionCode_P: Code[10])
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        PurchaseLineMatrix_LT: Record "BET FN Purchase Line Matrix";
        PurchaseLineMatrix2_LT: Record "BET FN Purchase Line Matrix";
        CountrySizeTranslation_LT: Record "BET FN Country Size Tranln";
        RecordRef_LRR: RecordRef;
        FieldRef_LFR: FieldRef;
        FieldRefSize_LFR: FieldRef;
        Index_L: Integer;
        Size_L: Code[10];
    begin
        //Aufruf aus Tabelle Purchase Line Matrix
        Clear(PurchaseLineMatrix_LT);
        RecordRef_PRR.SetTable(PurchaseLineMatrix_LT);

        CountrySizeTranslation_LT.Reset();
        CountrySizeTranslation_LT.SetFilter("Size Run", PurchaseLineMatrix_LT."Size Run");
        CountrySizeTranslation_LT.SetRange("Country Code", CountryRegionCode_P);
        if CountrySizeTranslation_LT.IsEmpty() then
            exit;

        Clear(PurchaseLineMatrix2_LT);
        PurchaseLineMatrix2_LT.SetRange("Document Class", PurchaseLineMatrix_LT."Document Class");
        PurchaseLineMatrix2_LT.SetRange("Document Type", PurchaseLineMatrix_LT."Document Type");
        PurchaseLineMatrix2_LT.SetRange("Document No.", PurchaseLineMatrix_LT."Document No.");

        PurchaseLineMatrix2_LT.SetFilter("Item No.", PurchaseLineMatrix_LT."Item No.");
        PurchaseLineMatrix2_LT.SetFilter(Colour, PurchaseLineMatrix_LT.Colour);
        PurchaseLineMatrix2_LT.SetFilter("Size Run", PurchaseLineMatrix_LT."Size Run");
        PurchaseLineMatrix2_LT.SetRange("Line Type", PurchaseLineMatrix_LT."Line Type"::"Reference Size");
        if not PurchaseLineMatrix2_LT.IsEmpty() then
            exit;

        Clear(ColoursAssigned_LT);
        ColoursAssigned_LT.SetFilter("Item No.", PurchaseLineMatrix_LT."Item No.");
        ColoursAssigned_LT.SetFilter("Colour Code", PurchaseLineMatrix_PT.GetFilter(Colour));

        // Fashion beterna SFI 29.06.18...
        PurchaseLineMatrix_PT.Init();
        PurchaseLineMatrix_PT."Document Class" := PurchaseLineMatrix_PT."Document Class"::Purchase;
        PurchaseLineMatrix_PT."Document Type" := PurchaseLineMatrix_LT."Document Type";
        PurchaseLineMatrix_PT."Document No." := PurchaseLineMatrix_LT."Document No.";
        NextEntryNo_P += 1;
        PurchaseLineMatrix_PT."Entry No." := NextEntryNo_P;
        PurchaseLineMatrix_PT."Item Category Code" := PurchaseLineMatrix_LT."Item Category Code";
        PurchaseLineMatrix_PT."Item No." := PurchaseLineMatrix_LT."Item No.";
        PurchaseLineMatrix_PT."Buy-from Vendor No." := PurchaseLineMatrix_LT."Buy-from Vendor No.";
        PurchaseLineMatrix_PT."Vendor Item No." := PurchaseLineMatrix_LT."Vendor Item No.";
        PurchaseLineMatrix_PT."Assigned Order Line No." := PurchaseLineMatrix_LT."Assigned Order Line No.";
        PurchaseLineMatrix_PT."Line Type" := PurchaseLineMatrix_LT."Line Type"::"Reference Size";
        PurchaseLineMatrix_PT."Size Run" := PurchaseLineMatrix_LT."Size Run";
        PurchaseLineMatrix_PT."Size Line Line No." := PurchaseLineMatrix_LT."Size Line Line No.";
        PurchaseLineMatrix_PT."Lot Code" := PurchaseLineMatrix_LT."Lot Code";
        PurchaseLineMatrix_PT.Prefacing := PurchaseLineMatrix_LT.Prefacing;
        PurchaseLineMatrix_PT."Colour Description" := CountryRegionCode_P;
        PurchaseLineMatrix_PT.Insert();
        // ... Fashion beterna SFI 29.06.18

        RecordRef_LRR.GetTable(PurchaseLineMatrix_PT);
        for Index_L := PurchaseLineMatrix_PT.FieldNo("Field 1") to PurchaseLineMatrix_PT.FieldNo("Field 40") do
            if RecordRef_PRR.FieldExist(Index_L)
            then begin
                //Größe
                FieldRefSize_LFR := RecordRef_PRR.Field(Index_L);
                Size_L := FieldRefSize_LFR.Value();
                FieldRef_LFR := RecordRef_LRR.Field(Index_L);

                if CountrySizeTranslation_LT.Get(PurchaseLineMatrix_PT."Size Run", Size_L, CountryRegionCode_P)
                then
                    //Eintragen der Referenz-Größe
                    FieldRef_LFR.Value(CountrySizeTranslation_LT."Reference Size")
                else
                    FieldRef_LFR.Value('');//Sonst Größe von der internen GG Zeile
            end;
        RecordRef_LRR.Modify();
    end;

    [Scope('OnPrem')]
    procedure GetPurchLineMatrixValueForSizeTranslation(PurchaseLine_PT: Record "Purchase Line"; var RecordRef_PRR: RecordRef; var Item_PT: Record Item; SizeLineNo_P: Integer; var Vendor_PT: Record Vendor): Boolean
    var
        PurchaseLineMatrix_LT: Record "BET FN Purchase Line Matrix";
    begin
        //Größenzeile finden
        Clear(PurchaseLineMatrix_LT);
        PurchaseLineMatrix_LT.SetRange("Document Class", PurchaseLineMatrix_LT."Document Class"::Purchase);
        PurchaseLineMatrix_LT.SetRange("Document No.", PurchaseLine_PT."Document No.");
        PurchaseLineMatrix_LT.SetRange("Item No.", PurchaseLine_PT."No.");
        PurchaseLineMatrix_LT.SetRange("Entry No.", SizeLineNo_P);
        PurchaseLineMatrix_LT.SetRange("Line Type", PurchaseLineMatrix_LT."Line Type"::Size);
        if not PurchaseLineMatrix_LT.FindFirst() then
            exit;

        RecordRef_PRR.GetTable(PurchaseLineMatrix_LT);

        if not Vendor_PT.Get(PurchaseLine_PT."Buy-from Vendor No.") then
            exit(false);

        if not Item_PT.Get(PurchaseLine_PT."No.") then
            exit(false);

        exit(true);
    end;

    [Scope('OnPrem')]
    procedure UpdateLineFromLot(var MatrixBufferTemp_PT: Record "BET FN Matrix Buffer"; var MatrixBuffer_PT: Record "BET FN Matrix Buffer"; xMatrixBuffer_PT: Record "BET FN Matrix Buffer"; EntryNoSize_P: Integer; CallFromQtyLotBase_P: Boolean)
    var
        TempMatrixBufferSave_LTTT: Record "BET FN Matrix Buffer" temporary;
        xMatrixBuffer_LT: Record "BET FN Matrix Buffer";
        CurrMatrixBuffer_LT: Record "BET FN Matrix Buffer";
        TempMatrixBuffer_LTT: Record "BET FN Matrix Buffer" temporary;
        MatrixSizeRecRef_LRR: RecordRef;
        MatrixQtyLotBaseRecRef_LRR: RecordRef;
        MatrixQtyRecRef_LRR: RecordRef;
        FieldRef_LFR: FieldRef;
        Size_L: Code[10];
        QtyBase_L: Decimal;
        Qty_L: Decimal;
        i: Integer;
    begin
        if (MatrixBuffer_PT."Line Type" <> MatrixBuffer_PT."Line Type"::Quantity) or (MatrixBuffer_PT."Lot Code" = '') then
            exit;

        if not CallFromQtyLotBase_P then
            if MatrixBuffer_PT."Lot Quantity" = xMatrixBuffer_PT."Lot Quantity" then
                exit;

        // BEDAV THK 29.12.15...
        CurrMatrixBuffer_LT := MatrixBuffer_PT;
        CopyMatrixBufferTemp(MatrixBufferTemp_PT, TempMatrixBuffer_LTT);
        TempMatrixBuffer_LTT.Reset();
        TempMatrixBuffer_LTT.SetRange("Item No.", MatrixBuffer_PT."Item No.");
        TempMatrixBuffer_LTT.SetRange("Lot Code", MatrixBuffer_PT."Lot Code");
        TempMatrixBuffer_LTT.SetRange("Line Type", TempMatrixBuffer_LTT."Line Type"::Quantity);
        if TempMatrixBuffer_LTT.FindSet() then
            repeat
                MatrixBuffer_PT.Get(TempMatrixBuffer_LTT."Entry No.");
                // ...BEDAV THK 29.12.15

                //Größenzeile ermitteln
                MatrixBufferTemp_PT.Reset();
                MatrixBufferTemp_PT.Get(EntryNoSize_P);
                MatrixSizeRecRef_LRR.GetTable(MatrixBufferTemp_PT);

                //Lot-Basismengenzeile ermitteln
                MatrixBufferTemp_PT.Reset();
                MatrixBufferTemp_PT.SetRange("Item No.", MatrixBuffer_PT."Item No.");
                MatrixBufferTemp_PT.SetRange("Lot Code", MatrixBuffer_PT."Lot Code");
                MatrixBufferTemp_PT.SetRange(Colour, MatrixBuffer_PT.Colour);
                MatrixBufferTemp_PT.SetRange("Size Run", MatrixBuffer_PT."Size Run"); // BEDAV THK 29.12.15
                MatrixBufferTemp_PT.SetRange("Line Type", MatrixBufferTemp_PT."Line Type"::"Quantity Lot Base");
                MatrixBufferTemp_PT.FindFirst();
                MatrixQtyLotBaseRecRef_LRR.GetTable(MatrixBufferTemp_PT);

                MatrixBufferTemp_PT.Reset();
                MatrixBufferTemp_PT.SetRange("Item No.", MatrixBuffer_PT."Item No.");
                MatrixBufferTemp_PT.SetRange("Lot Code", MatrixBuffer_PT."Lot Code");
                MatrixBufferTemp_PT.SetRange(Colour, MatrixBuffer_PT.Colour);
                MatrixBufferTemp_PT.SetRange("Size Run", MatrixBuffer_PT."Size Run"); // BEDAV THK 29.12.15
                MatrixBufferTemp_PT.SetRange("Line Type", MatrixBuffer_PT."Line Type");
                if MatrixBufferTemp_PT.Find('-') then begin
                    TempMatrixBufferSave_LTTT.Reset();
                    TempMatrixBufferSave_LTTT.CopyFilters(MatrixBufferTemp_PT);
                    repeat
                        TempMatrixBufferSave_LTTT := MatrixBufferTemp_PT;

                        i := MatrixBufferTemp_PT.FieldNo("Field 1");
                        //FN ROP 12.06.18...
                        for i := MatrixBufferTemp_PT.FieldNo("Field 1") to MatrixBufferTemp_PT.FieldNo("Field 40") do begin
                            //statt:FOR i := MatrixBufferTemp_PT.FieldNo("Field 1") TO MatrixBufferTemp_PT.FieldNo("Field 20") do begin
                            // ...FN ROP 12.06.18
                            MatrixQtyRecRef_LRR.GetTable(MatrixBufferTemp_PT);
                            if not Evaluate(Size_L, Format(MatrixSizeRecRef_LRR.Field(i))) then
                                Size_L := '';

                            if Size_L <> '' then begin
                                if not Evaluate(QtyBase_L, Format(MatrixQtyLotBaseRecRef_LRR.Field(i))) then
                                    QtyBase_L := 0;

                                if QtyBase_L <> 0 then begin
                                    xMatrixBuffer_LT := MatrixBufferTemp_PT;

                                    Qty_L := QtyBase_L * CurrMatrixBuffer_LT."Lot Quantity"; // BEDAV THK 29.12.15 statt MatrixBuffer_PT

                                    FieldRef_LFR := MatrixQtyRecRef_LRR.Field(i);
                                    if Qty_L = 0 then
                                        FieldRef_LFR.Value := ''
                                    else
                                        FieldRef_LFR.Value := Format(Qty_L);

                                    FieldRef_LFR := MatrixQtyRecRef_LRR.Field(MatrixBufferTemp_PT.FieldNo("Lot Quantity"));
                                    if CurrMatrixBuffer_LT."Lot Quantity" <> 0 then             // BEDAV THK 29.12.15 statt MatrixBuffer_PT
                                        FieldRef_LFR.Value := CurrMatrixBuffer_LT."Lot Quantity"  // BEDAV THK 29.12.15 statt MatrixBuffer_PT
                                    else
                                        FieldRef_LFR.Value := 0;

                                    FieldRef_LFR := MatrixQtyRecRef_LRR.Field(MatrixBufferTemp_PT.FieldNo("Line Modified"));
                                    FieldRef_LFR.Value := true;
                                    MatrixQtyRecRef_LRR.Modify();
                                    MatrixQtyRecRef_LRR.SetTable(MatrixBufferTemp_PT);

                                    CreateTotalsForField(MatrixBufferTemp_PT, MatrixBuffer_PT."Entry No. Size", xMatrixBuffer_LT, i);

                                    MatrixBufferTemp_PT.Reset();
                                    MatrixBufferTemp_PT.CopyFilters(TempMatrixBufferSave_LTTT);
                                    MatrixBufferTemp_PT.Get(TempMatrixBufferSave_LTTT."Entry No.");
                                end;
                            end;
                        end;
                    until MatrixBufferTemp_PT.Next() = 0;
                end;
            until TempMatrixBuffer_LTT.Next() = 0;  // BEDAV THK 29.12.15

        //Cusor setzen
        MatrixBuffer_PT.Get(CurrMatrixBuffer_LT."Entry No."); // BEDAV THK 29.12.15
        MatrixBufferTemp_PT.Get(MatrixBuffer_PT."Entry No.");
        MatrixBuffer_PT := MatrixBufferTemp_PT;
    end;

    [Scope('OnPrem')]
    procedure SetColours(var ColourEntryBuffer_PT: Record "BET FN Colour Entry Buffer")
    begin
        TempColourEntryBuffer_GTT.Reset();
        TempColourEntryBuffer_GTT.DeleteAll();

        ColourEntryBuffer_PT.Reset();
        if ColourEntryBuffer_PT.Find('-') then
            repeat
                TempColourEntryBuffer_GTT.Init();
                TempColourEntryBuffer_GTT.TransferFields(ColourEntryBuffer_PT);
                TempColourEntryBuffer_GTT.Insert();
            until ColourEntryBuffer_PT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure SetPurchLine(PurchLine_PT: Record "Purchase Line")
    begin
        PurchLine_GT := PurchLine_PT;
    end;

    [Scope('OnPrem')]
    procedure UpdateColoursToPurchLine(var ColourEntryBuffer_PT: Record "BET FN Colour Entry Buffer"; PurchLine_PT: Record "Purchase Line")
    var
        PurchLine_LT: Record "Purchase Line";
        PurchHeader_LT: Record "Purchase Header";
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        TempMatrixBuffer_LTT: Record "BET FN Matrix Buffer" temporary;
        NextLineNo_L: Integer;
        Found_L: Boolean;
        UpdateColour_L: Boolean;
    begin
        PurchHeader_LT.Get(PurchLine_PT."Document Type", PurchLine_PT."Document No.");

        ColourEntryBuffer_PT.Reset();
        if ColourEntryBuffer_PT.Find('-') then begin
            PurchLine_LT.Reset();
            PurchLine_LT.SetRange("Document Type", PurchHeader_LT."Document Type");
            PurchLine_LT.SetRange("Document No.", PurchHeader_LT."No.");
            if PurchLine_LT.FindLast() then
                NextLineNo_L := PurchLine_LT."Line No." + 10000
            else
                NextLineNo_L := 10000;

            repeat
                // Farben anlegen/aktualisieren
                UpdateColour_L := false;
                if not ColoursAssigned_LT.Get(ColourEntryBuffer_PT."Item No.", ColourEntryBuffer_PT."Colour Code") then begin
                    ColoursAssigned_LT.Init();
                    ColoursAssigned_LT."Item No." := ColourEntryBuffer_PT."Item No.";
                    ColoursAssigned_LT.Validate("Colour Code", ColourEntryBuffer_PT."Colour Code");
                    ColoursAssigned_LT."Statistic Colour Code" := ColourEntryBuffer_PT."Statistic Colour Code";  // BEDAV USC 16.10.15
                    ColoursAssigned_LT."Colour Description" := ColourEntryBuffer_PT."Colour Description";
                    ColoursAssigned_LT.Insert();

                    TempMatrixBuffer_LTT.Reset();
                    TempMatrixBuffer_LTT.DeleteAll();

                    TempMatrixBuffer_LTT.Init();
                    TempMatrixBuffer_LTT."Item No." := ColourEntryBuffer_PT."Item No.";
                    TempMatrixBuffer_LTT.Colour := ColourEntryBuffer_PT."Colour Code";
                    TempMatrixBuffer_LTT.Insert();
                end else begin
                    if ColourEntryBuffer_PT."Statistic Colour Code" <> ColoursAssigned_LT."Statistic Colour Code" then begin  // BEDAV USC 16.10.15
                        ColoursAssigned_LT."Statistic Colour Code" := ColourEntryBuffer_PT."Statistic Colour Code";  // BEDAV USC 16.10.15
                        UpdateColour_L := true;
                    end;


                    if ColourEntryBuffer_PT."Colour Description" <> ColoursAssigned_LT."Colour Description" then begin
                        ColoursAssigned_LT."Colour Description" := ColourEntryBuffer_PT."Colour Description";
                        UpdateColour_L := true;
                    end;

                    if (ColourEntryBuffer_PT."RGB Value (Red)" <> ColoursAssigned_LT."RGB Value (Red)") or
                      (ColourEntryBuffer_PT."RGB Value (Green)" <> ColoursAssigned_LT."RGB Value (Green)") or
                      (ColourEntryBuffer_PT."RGB Value (Blue)" <> ColoursAssigned_LT."RGB Value (Blue)") then begin
                        ColoursAssigned_LT."RGB Value (Red)" := ColourEntryBuffer_PT."RGB Value (Red)";
                        ColoursAssigned_LT."RGB Value (Green)" := ColourEntryBuffer_PT."RGB Value (Green)";
                        ColoursAssigned_LT.Validate("RGB Value (Blue)", ColourEntryBuffer_PT."RGB Value (Blue)");
                        UpdateColour_L := true;
                    end;

                    if UpdateColour_L then
                        ColoursAssigned_LT.Modify(true);
                end;

                // Zeilen mit Blockordermengen schreiben
                Found_L := false;
                PurchLine_LT.Reset();
                PurchLine_LT.SetRange("Document Type", PurchHeader_LT."Document Type");
                PurchLine_LT.SetRange("Document No.", PurchHeader_LT."No.");
                PurchLine_LT.SetRange(Type, PurchLine_LT.Type::Item);
                PurchLine_LT.SetRange("No.", ColourEntryBuffer_PT."Item No.");
                PurchLine_LT.SetRange("BET FN Colour", ColourEntryBuffer_PT."Colour Code");
                if not PurchLine_LT.FindSet(true, false) then begin
                    if ColourEntryBuffer_PT."Block Quantity" > 0 then begin
                        PurchLine_LT.Init();
                        PurchLine_LT."Document Type" := PurchLine_PT."Document Type";
                        PurchLine_LT."Document No." := PurchLine_PT."Document No.";
                        PurchLine_LT."Line No." := NextLineNo_L;
                        PurchLine_LT.Validate(Type, PurchLine_LT.Type::Item);
                        PurchLine_LT.Validate("No.", ColourEntryBuffer_PT."Item No.");
                        PurchLine_LT.Validate("BET FN Colour", ColourEntryBuffer_PT."Colour Code");
                        //!!        PurchLine_LT.ColourMgmt_FN(PurchLine_LT);
                        PurchLine_LT.Validate("BET FN Size", '');
                        PurchLine_LT.Insert(true);

                        NextLineNo_L += 10000;
                        Found_L := true;
                    end;
                end else begin
                    PurchLine_LT.SetRange("BET FN Size", '');
                    if PurchLine_LT.FindSet(true, false) then
                        if ColourEntryBuffer_PT."Block Quantity" > 0 then
                            Found_L := true
                        else
                            PurchLine_LT.Delete(true);
                end;

                if Found_L then begin
                    PurchLine_LT.Validate(Quantity, ColourEntryBuffer_PT."Block Quantity");
                    PurchLine_LT.Modify();
                end;

                //Farben auf Einkaufszeilen aktualisieren
                PurchLine_LT.Reset();
                PurchLine_LT.SetRange("Document Type", PurchHeader_LT."Document Type");
                PurchLine_LT.SetRange("Document No.", PurchHeader_LT."No.");
                PurchLine_LT.SetRange(Type, PurchLine_LT.Type::Item);
                PurchLine_LT.SetRange("No.", ColourEntryBuffer_PT."Item No.");
                PurchLine_LT.SetRange("BET FN Colour", ColourEntryBuffer_PT."Colour Code");
                if not PurchLine_LT.IsEmpty() then begin
                    PurchLine_LT.ModifyAll("BET FN Statistic Colour Code", ColourEntryBuffer_PT."Statistic Colour Code");  // BEDAV USC 16.10.15
                    PurchLine_LT.ModifyAll("BET FN Colour Description", ColourEntryBuffer_PT."Colour Description");
                end;
            until ColourEntryBuffer_PT.Next() = 0;
        end;
    end;

    [Scope('OnPrem')]
    procedure CreateLotFromPurchMatrix(CurrMatrixBuffer_PT: Record "BET FN Matrix Buffer"; var MatrixBuffer_PT: Record "BET FN Matrix Buffer")
    var
        PurchaseHeader_LT: Record "Purchase Header";
        LotHeader_LT: Record "BET FN Lot Header";
        Item_LT: Record Item;
        SizeRunsTotal_LT: Record "BET FN Size Runs Total";
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        ColourEntryBuffer_LT: Record "BET FN Colour Entry Buffer";
        ColourEntryBuffer2_LT: Record "BET FN Colour Entry Buffer";
        ColourEntryBuffer_LP: Page "BET FN Colour Entry Buffer";
        RecRef_LTR: RecordRef;
        RecRefCurrentSize_LTR: RecordRef;
        LotCode_L: Code[10];
        xSizeRunGroup_L: Code[10];
        xSizeRun_L: Code[10];
        CurrSizeLineSizeRun_L: Code[10];
        xLotCode_L: Code[10];
        HowCreate_L: Integer;
        NextEntryNo_L: Integer;
        CurrentEntryNoSize_L: Integer;
        NextEntryNoBase_L: Integer;
        NewMatrix_L: Boolean;
        NewLot_L: Boolean;
        CreateMatrixLine_L: Boolean;
        LotFound_L: Boolean;
        ColourMenuLbl: Label '&je Farbe ein Lot,&Mehrfarblot,&Einfarblot';
    begin
        //BEDAV THK 15.12.15 - überarbeitet
        TempColourEntryBuffer_GTT.Reset();
        if TempColourEntryBuffer_GTT.IsEmpty() then
            exit;

        MatrixBuffer_PT.Reset();
        MatrixBuffer_PT.SetRange("Item No.", PurchLine_GT."No.");
        NewMatrix_L := MatrixBuffer_PT.IsEmpty();
        MatrixBuffer_PT.SetFilter("Lot Code", '<>%1', '');
        LotFound_L := not MatrixBuffer_PT.IsEmpty();

        Item_LT.Get(PurchLine_GT."No.");
        PurchaseHeader_LT.Get(PurchLine_GT."Document Type", PurchLine_GT."Document No.");

        HowCreate_L := StrMenu(ColourMenuLbl);
        if HowCreate_L = 0 then
            exit;

        if HowCreate_L = 3 then begin
            Clear(ColourEntryBuffer_LP);
            ColourEntryBuffer_LP.SetColours(TempColourEntryBuffer_GTT);
            ColourEntryBuffer_LP.SetItem(PurchLine_GT."No.");
            ColourEntryBuffer_LP.LookupMode(true);

            if ColourEntryBuffer_LP.RunModal() = Action::LookupOK then begin
                ColourEntryBuffer_LP.GetRecord(ColourEntryBuffer_LT);
                TempColourEntryBuffer_GTT.SetRange("Colour Code", ColourEntryBuffer_LT."Colour Code");
            end else
                exit;
        end;

        // Lotcode ermitteln
        LotHeader_LT.Reset();
        LotHeader_LT.SetRange("Item No.", Item_LT."No.");
        if LotHeader_LT.FindLast() then
            LotCode_L := IncStr(LotHeader_LT."Lot Code")
        else
            LotCode_L := '01';

        MatrixBuffer_PT.Reset();
        MatrixBuffer_PT.SetCurrentKey("Item No.", "Lot Code");
        MatrixBuffer_PT.SetRange("Item No.", PurchLine_GT."No.");
        MatrixBuffer_PT.SetRange("Line Type", MatrixBuffer_PT."Line Type"::Quantity);
        MatrixBuffer_PT.SetFilter("Lot Code", '<>%1', '');
        if MatrixBuffer_PT.FindLast() then
            while MatrixBuffer_PT."Lot Code" >= LotCode_L do
                LotCode_L := IncStr(LotCode_L);

        MatrixBuffer_PT.Reset();
        if MatrixBuffer_PT.FindLast() then
            NextEntryNo_L := MatrixBuffer_PT."Entry No." + 10000;

        //Überschrift
        if not LotFound_L then begin
            if NewMatrix_L then
                NextEntryNo_L := 10000
            else
                NextEntryNo_L += 10000;

            CreatePurchMatrixLine(MatrixBuffer_PT, NextEntryNo_L, PurchLine_GT, MatrixBuffer_PT."Line Type"::Space,
                                  0, '', '', ColourEntryBuffer2_LT, '', false, 0, LotsLbl);
        end;

        NewLot_L := true;

        //je Farbe ein Lot / Mehrfarblot
        TempColourEntryBuffer_GTT.FindSet();
        Clear(xSizeRunGroup_L);
        repeat
            CreateMatrixLine_L := true;

            if HowCreate_L = 1 then begin
                MatrixBuffer_PT.Reset();
                MatrixBuffer_PT.SetRange("Item No.", TempColourEntryBuffer_GTT."Item No.");
                MatrixBuffer_PT.SetRange(Colour, TempColourEntryBuffer_GTT."Colour Code");
                MatrixBuffer_PT.SetRange("Line Type", MatrixBuffer_PT."Line Type"::"Quantity Lot Base");
                MatrixBuffer_PT.SetFilter("Lot Code", '<>%1', '');
                MatrixBuffer_PT.SetRange("Lot Type", MatrixBuffer_PT."Lot Type"::"Single Colour");
                CreateMatrixLine_L := MatrixBuffer_PT.IsEmpty();
            end;

            if CreateMatrixLine_L then begin
                SizeRunsAssigned_LT.Reset();
                SizeRunsAssigned_LT.SetCurrentKey("Item No.", "Size Run Group Sequence");
                SizeRunsAssigned_LT.SetRange("Item No.", PurchLine_GT."No.");
                if SizeRunsAssigned_LT.FindSet() then
                    repeat
                        SizeRunsAssigned_LT.CalcFields("Size Run Group");

                        //Größenzeile
                        if ((xSizeRun_L <> SizeRunsAssigned_LT."Size Run") and (SizeRunsAssigned_LT."Size Run Group" = '') and (xLotCode_L <> LotCode_L)) or
                           (xSizeRunGroup_L <> SizeRunsAssigned_LT."Size Run Group")
                        then begin
                            MatrixBuffer_PT.Reset();
                            MatrixBuffer_PT.SetRange("Item No.", PurchLine_GT."No.");
                            MatrixBuffer_PT.SetRange("Line Type", MatrixBuffer_PT."Line Type"::Size);
                            MatrixBuffer_PT.SetRange("Lot Code", LotCode_L);
                            if not MatrixBuffer_PT.FindLast() or
                               (xLotCode_L <> LotCode_L)
                            then begin
                                NextEntryNo_L += 10000;
                                CreatePurchMatrixLine(MatrixBuffer_PT, NextEntryNo_L, PurchLine_GT, MatrixBuffer_PT."Line Type"::Size, 0, SizeRunsAssigned_LT."Size Run",
                                                      SizeRunsAssigned_LT."Size Run Group", ColourEntryBuffer2_LT, LotCode_L, false, NextEntryNo_L, LotsLbl);
                            end;

                            CurrentEntryNoSize_L := MatrixBuffer_PT."Entry No.";
                            CurrSizeLineSizeRun_L := SizeRunsAssigned_LT."Size Run";

                            RecRef_LTR.GetTable(MatrixBuffer_PT);
                            SetSizes(RecRef_LTR, Item_LT);
                            RecRefCurrentSize_LTR := RecRef_LTR;
                            if HowCreate_L <> 1 then
                                NextEntryNoBase_L := NextEntryNo_L;
                        end;

                        //Lotzeile Basismenge
                        MatrixBuffer_PT.Reset();
                        MatrixBuffer_PT.SetRange("Item No.", PurchLine_GT."No.");
                        MatrixBuffer_PT.SetRange("Size Run", SizeRunsAssigned_LT."Size Run");
                        MatrixBuffer_PT.SetRange("Line Type", MatrixBuffer_PT."Line Type"::"Quantity Lot Base");
                        MatrixBuffer_PT.SetRange(Colour, TempColourEntryBuffer_GTT."Colour Code");
                        MatrixBuffer_PT.SetRange("Delivery Date", PurchaseHeader_LT."Expected Receipt Date");
                        MatrixBuffer_PT.SetRange("Location Code", PurchaseHeader_LT."Location Code");
                        MatrixBuffer_PT.SetRange("Lot Code", LotCode_L);
                        if MatrixBuffer_PT.IsEmpty() then begin
                            if (HowCreate_L = 1) and (LotCode_L <> xLotCode_L) then
                                NextEntryNoBase_L := NextEntryNo_L;
                            NextEntryNoBase_L += 100;
                            CreatePurchMatrixLine(MatrixBuffer_PT, NextEntryNoBase_L, PurchLine_GT, MatrixBuffer_PT."Line Type"::"Quantity Lot Base", HowCreate_L, SizeRunsAssigned_LT."Size Run",
                                                  SizeRunsAssigned_LT."Size Run Group", TempColourEntryBuffer_GTT, LotCode_L, false, CurrentEntryNoSize_L, TempColourEntryBuffer_GTT."Colour Description");
                        end;

                        //Lotzeile Menge
                        MatrixBuffer_PT.Reset();
                        MatrixBuffer_PT.SetRange("Item No.", PurchLine_GT."No.");
                        MatrixBuffer_PT.SetRange("Size Run", SizeRunsAssigned_LT."Size Run");
                        MatrixBuffer_PT.SetRange("Line Type", MatrixBuffer_PT."Line Type"::Quantity);
                        MatrixBuffer_PT.SetRange(Colour, TempColourEntryBuffer_GTT."Colour Code");
                        MatrixBuffer_PT.SetRange("Delivery Date", PurchaseHeader_LT."Expected Receipt Date");
                        MatrixBuffer_PT.SetRange("Location Code", PurchaseHeader_LT."Location Code");
                        MatrixBuffer_PT.SetRange("Lot Code", LotCode_L);
                        if MatrixBuffer_PT.IsEmpty() then begin
                            NextEntryNo_L += 10000;
                            CreatePurchMatrixLine(MatrixBuffer_PT, NextEntryNo_L, PurchLine_GT, MatrixBuffer_PT."Line Type"::Quantity, HowCreate_L, SizeRunsAssigned_LT."Size Run",
                                                  SizeRunsAssigned_LT."Size Run Group", TempColourEntryBuffer_GTT, LotCode_L, false, CurrentEntryNoSize_L, TempColourEntryBuffer_GTT."Colour Description");
                        end;

                        xSizeRunGroup_L := SizeRunsAssigned_LT."Size Run Group";
                        xSizeRun_L := SizeRunsAssigned_LT."Size Run";
                        xLotCode_L := LotCode_L;
                    until SizeRunsAssigned_LT.Next() = 0;

                NewLot_L := false;
                if HowCreate_L in [1, 3] then begin
                    NewLot_L := true;
                    LotCode_L := IncStr(LotCode_L);
                end;

                if (CurrentEntryNoSize_L <> 0) and NewLot_L then begin
                    //Summenzeile
                    SizeRunsTotal_LT.Get(CurrSizeLineSizeRun_L);
                    NextEntryNo_L += 10000;
                    CreatePurchMatrixLine(MatrixBuffer_PT, NextEntryNo_L, PurchLine_GT, MatrixBuffer_PT."Line Type"::Total, 0, CurrSizeLineSizeRun_L,
                                          SizeRunsTotal_LT."Size Run Group", ColourEntryBuffer2_LT, xLotCode_L, false, CurrentEntryNoSize_L, '');

                    //Leerzeile
                    NextEntryNo_L += 10000;
                    CreatePurchMatrixLine(MatrixBuffer_PT, NextEntryNo_L, PurchLine_GT, MatrixBuffer_PT."Line Type"::Space, 0, '',
                                          '', ColourEntryBuffer2_LT, '', false, CurrentEntryNoSize_L, '');
                end;
            end;
        until TempColourEntryBuffer_GTT.Next() = 0;

        if (CurrentEntryNoSize_L <> 0) and (HowCreate_L = 2) then begin
            //Summenzeile
            SizeRunsTotal_LT.Get(CurrSizeLineSizeRun_L);
            NextEntryNo_L += 10000;
            CreatePurchMatrixLine(MatrixBuffer_PT, NextEntryNo_L, PurchLine_GT, MatrixBuffer_PT."Line Type"::Total, 0, CurrSizeLineSizeRun_L,
                                  SizeRunsTotal_LT."Size Run Group", ColourEntryBuffer2_LT, xLotCode_L, false, CurrentEntryNoSize_L, '');

            //Leerzeile
            NextEntryNo_L += 10000;
            CreatePurchMatrixLine(MatrixBuffer_PT, NextEntryNo_L, PurchLine_GT, MatrixBuffer_PT."Line Type"::Space, 0, '',
                                  '', ColourEntryBuffer2_LT, '', false, CurrentEntryNoSize_L, '');
        end;

        CheckMatrixBuffer(MatrixBuffer_PT);
    end;

    [Scope('OnPrem')]
    procedure CheckLotHeaderExists(ItemNo_P: Code[20]): Boolean
    var
        LotHeader_LT: Record "BET FN Lot Header";
    begin
        // BEDAV THK 29.12.15 Parameter geändert - vorher MatrixBuffer_PT
        LotHeader_LT.Reset();
        //LotHeader_LT.SetRange("Item No.",MatrixBuffer_PT."Item No."); // BEDAV THK 29.12.15
        LotHeader_LT.SetRange("Item No.", ItemNo_P);                     // BEDAV THK 29.12.15
        exit(not LotHeader_LT.IsEmpty());
    end;

    [Scope('OnPrem')]
    procedure GetLotHeader(PurchaseLine_PT: Record "Purchase Line"; var MatrixBuffer_PT: Record "BET FN Matrix Buffer")
    var
        LotHeader_LT: Record "BET FN Lot Header";
        NextEntryNo_L: Integer;
        NoLotsFoundErr: Label 'No Lots were found for Item No. %1.', Comment = '%1';
    begin
        // BEDAV THK 29.12.15 - Parameter Rec_PT durch PurchaseLine_PT ersetzt - überarbeitet
        if not CheckLotHeaderExists(PurchaseLine_PT."No.") then begin
            Message(NoLotsFoundErr, PurchaseLine_PT."No.");
            exit;
        end;

        MatrixBuffer_PT.Reset();
        if MatrixBuffer_PT.FindLast() then
            NextEntryNo_L := MatrixBuffer_PT."Entry No.";

        LotHeader_LT.Reset();
        LotHeader_LT.SetRange("Item No.", PurchaseLine_PT."No.");
        if LotHeader_LT.FindSet() then
            repeat
                CreateMatrixFromLotBase(PurchaseLine_PT, MatrixBuffer_PT, NextEntryNo_L, LotHeader_LT."Lot Code");
            until LotHeader_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure CreateMatrixFromPurchaseLineLot(var PurchaseLine_PT: Record "Purchase Line"; var MatrixBuffer_PT: Record "BET FN Matrix Buffer"; var NextEntryNo_P: Integer)
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        Item_LT: Record Item;
        PurchaseLine_LT: Record "Purchase Line";
        TempPurchaseLine_LTT: Record "Purchase Line" temporary;
        PurchaseHeader_LT: Record "Purchase Header";
        TempLotHeader_LTT: Record "BET FN Lot Header" temporary;
        LotLine_LT: Record "BET FN Lot Line";
        LotHeader_LT: Record "BET FN Lot Header";
        TempTempColourEntryBuffer_LTTT: Record "BET FN Colour Entry Buffer" temporary;
        SizeRunsTotal_LT: Record "BET FN Size Runs Total";
        RecRefCurrentSize_LTR: RecordRef;
        RecRefTotal_LTR: RecordRef;
        RecRef_LTR: RecordRef;
        CurrentEntryNoSize_L: Integer;
        NextEntryNoBase_L: Integer;
        PurchaseLineFound_L: Boolean;
    begin
        //BEDAV THK 17.12.15 - überarbeitet
        PurchaseLine_PT.TestField(Type, PurchaseLine_PT.Type::Item);
        PurchaseLine_PT.TestField("No.");

        Item_LT.Get(PurchaseLine_PT."No.");
        if Item_LT."BET FN Identification Nos Type" = Item_LT."BET FN Identification Nos Type"::Default then
            exit;

        PurchaseHeader_LT.Get(PurchaseLine_PT."Document Type", PurchaseLine_PT."Document No.");

        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document Type", PurchaseLine_PT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseLine_PT."Document No.");
        PurchaseLine_LT.SetRange(Type, PurchaseLine_PT.Type);
        PurchaseLine_LT.SetRange("No.", PurchaseLine_PT."No.");
        PurchaseLine_LT.SetFilter("BET FN Lot Code", '<>%1', '');
        if PurchaseLine_LT.FindSet() then
            repeat
                if not TempLotHeader_LTT.Get(PurchaseLine_LT."No.", PurchaseLine_LT."BET FN Lot Code") then begin
                    TempLotHeader_LTT.Init();
                    TempLotHeader_LTT."Item No." := PurchaseLine_LT."No.";
                    TempLotHeader_LTT."Lot Code" := PurchaseLine_LT."BET FN Lot Code";
                    TempLotHeader_LTT.Insert();
                end;
            until PurchaseLine_LT.Next() = 0;

        if TempLotHeader_LTT.FindSet() then begin
            Clear(DialogMgt_GC);
            Clear(Counter_G);
            DialogMgt_GC.OpenDialog(TempLotHeader_LTT.Count(), CalculateLotsLbl);

            //Überschrift
            NextEntryNo_P += 10000;
            CreatePurchMatrixLine(MatrixBuffer_PT, NextEntryNo_P, PurchaseLine_PT, MatrixBuffer_PT."Line Type"::Space,
                                  0, '', '', TempTempColourEntryBuffer_LTTT, '', false, 0, LotsLbl);

            repeat
                LotLine_LT.Reset();
                LotLine_LT.SetRange("Item No.", TempLotHeader_LTT."Item No.");
                LotLine_LT.SetRange("Lot Code", TempLotHeader_LTT."Lot Code");
                LotLine_LT.SetRange("Line Type", LotLine_LT."Line Type"::Size);
                if not LotLine_LT.FindFirst() then
                    LotLine_LT.Init();

                //Größenzeile
                MatrixBuffer_PT.Reset();
                MatrixBuffer_PT.SetRange("Item No.", PurchaseLine_PT."No.");
                MatrixBuffer_PT.SetRange("Lot Code", TempLotHeader_LTT."Lot Code");
                MatrixBuffer_PT.SetRange("Size Run", LotLine_LT."Size Run");
                MatrixBuffer_PT.SetRange("Line Type", MatrixBuffer_PT."Line Type"::Size);
                if not MatrixBuffer_PT.FindSet() then begin
                    SizeRunsTotal_LT.Get(LotLine_LT."Size Run");
                    LotHeader_LT.Get(LotLine_LT."Item No.", LotLine_LT."Lot Code");
                    NextEntryNo_P += 10000;
                    CreatePurchMatrixLine(MatrixBuffer_PT, NextEntryNo_P, PurchaseLine_PT, MatrixBuffer_PT."Line Type"::Size, LotHeader_LT."Lot Type", LotLine_LT."Size Run",
                                          SizeRunsTotal_LT."Size Run Group", TempTempColourEntryBuffer_LTTT, LotHeader_LT."Lot Code", true, NextEntryNo_P, '');

                    CurrentEntryNoSize_L := MatrixBuffer_PT."Entry No.";

                    if LotHeader_LT."Lot Type" = LotHeader_LT."Lot Type"::"Multi Colour" then
                        NextEntryNoBase_L := NextEntryNo_P;

                    RecRef_LTR.GetTable(MatrixBuffer_PT);
                    SetSizes(RecRef_LTR, Item_LT);
                    RecRefCurrentSize_LTR := RecRef_LTR;
                    RecRefTotal_LTR.Open(Database::"BET FN Matrix Buffer");

                    PurchaseLine_LT.Reset();
                    PurchaseLine_LT.SetRange("Document Type", PurchaseLine_PT."Document Type");
                    PurchaseLine_LT.SetRange("Document No.", PurchaseLine_PT."Document No.");
                    PurchaseLine_LT.SetRange(Type, PurchaseLine_LT.Type::Item);
                    PurchaseLine_LT.SetRange("No.", PurchaseLine_PT."No.");
                    PurchaseLine_LT.SetRange("BET FN Lot Code", TempLotHeader_LTT."Lot Code");
                    if PurchaseLine_LT.FindSet() then begin
                        PurchaseLineFound_L := true;
                        TempPurchaseLine_LTT.Reset();
                        TempPurchaseLine_LTT.DeleteAll();
                        repeat
                            TempPurchaseLine_LTT.Reset();
                            TempPurchaseLine_LTT.SetRange("Document Type", PurchaseLine_LT."Document Type");
                            TempPurchaseLine_LTT.SetRange("Document No.", PurchaseLine_LT."Document No.");
                            TempPurchaseLine_LTT.SetRange(Type, TempPurchaseLine_LTT.Type::Item);
                            TempPurchaseLine_LTT.SetRange("No.", PurchaseLine_LT."No.");
                            TempPurchaseLine_LTT.SetRange("BET FN Size Run", PurchaseLine_LT."BET FN Size Run");
                            TempPurchaseLine_LTT.SetRange("BET FN Colour", PurchaseLine_LT."BET FN Colour");
                            TempPurchaseLine_LTT.SetRange("Location Code", PurchaseLine_LT."Location Code");
                            TempPurchaseLine_LTT.SetRange("BET FN Lot Code", PurchaseLine_LT."BET FN Lot Code");
                            if not TempPurchaseLine_LTT.FindFirst() then begin
                                TempPurchaseLine_LTT.Init();
                                TempPurchaseLine_LTT.TransferFields(PurchaseLine_LT);
                                TempPurchaseLine_LTT."Direct Unit Cost" := 0;
                                TempPurchaseLine_LTT."Line Discount %" := 0;
                                TempPurchaseLine_LTT.Insert();
                            end;
                        until PurchaseLine_LT.Next() = 0;
                        TempPurchaseLine_LTT.Reset();
                        TempPurchaseLine_LTT.FindFirst();
                    end else
                        PurchaseLineFound_L := false;

                    repeat
                        MatrixBuffer_PT.Reset();
                        MatrixBuffer_PT.SetRange("Item No.", PurchaseLine_PT."No.");
                        MatrixBuffer_PT.SetRange("Size Run", TempPurchaseLine_LTT."BET FN Size Run");
                        MatrixBuffer_PT.SetRange(Colour, TempPurchaseLine_LTT."BET FN Colour");

                        if PurchaseLineFound_L then begin
                            MatrixBuffer_PT.SetRange("Delivery Date", TempPurchaseLine_LTT."Expected Receipt Date");
                            MatrixBuffer_PT.SetRange("Location Code", TempPurchaseLine_LTT."Location Code");
                        end else begin
                            MatrixBuffer_PT.SetRange("Delivery Date", PurchaseHeader_LT."Expected Receipt Date");
                            MatrixBuffer_PT.SetRange("Location Code", PurchaseHeader_LT."Location Code");
                        end;

                        MatrixBuffer_PT.SetRange("Lot Code", TempPurchaseLine_LTT."BET FN Lot Code");
                        if not MatrixBuffer_PT.FindSet() then begin
                            ColoursAssigned_LT.Get(TempPurchaseLine_LTT."No.", TempPurchaseLine_LTT."BET FN Colour");

                            //Lotbasismengenzeile
                            SizeRunsTotal_LT.Get(LotLine_LT."Size Run");
                            SetColourEntryBuffer(TempTempColourEntryBuffer_LTTT, PurchaseLine_PT."No.", TempPurchaseLine_LTT."BET FN Colour", true);
                            if LotHeader_LT."Lot Type" = LotHeader_LT."Lot Type"::"Multi Colour" then
                                NextEntryNoBase_L += 100
                            else begin
                                NextEntryNo_P += 10000;
                                NextEntryNoBase_L := NextEntryNo_P;
                            end;
                            CreatePurchMatrixLine(MatrixBuffer_PT, NextEntryNoBase_L, PurchaseLine_PT, MatrixBuffer_PT."Line Type"::"Quantity Lot Base", LotHeader_LT."Lot Type", LotLine_LT."Size Run",
                                                  SizeRunsTotal_LT."Size Run Group", TempTempColourEntryBuffer_LTTT, LotHeader_LT."Lot Code", true, CurrentEntryNoSize_L, TempTempColourEntryBuffer_LTTT."Colour Description");
                            SetBaseQuantitiesFromPurchaseLine(MatrixBuffer_PT, Item_LT, RecRefCurrentSize_LTR);

                            //Lotmengenzeile
                            NextEntryNo_P += 10000;
                            CreatePurchMatrixLine(MatrixBuffer_PT, NextEntryNo_P, PurchaseLine_PT, MatrixBuffer_PT."Line Type"::Quantity, LotHeader_LT."Lot Type", LotLine_LT."Size Run",
                                                  SizeRunsTotal_LT."Size Run Group", TempTempColourEntryBuffer_LTTT, LotHeader_LT."Lot Code", true, CurrentEntryNoSize_L, TempTempColourEntryBuffer_LTTT."Colour Description");
                            SetQuantitiesFromPurchaseLine(MatrixBuffer_PT, Item_LT, RecRefCurrentSize_LTR);
                            UpdateTotals(RecRefTotal_LTR, MatrixBuffer_PT);
                        end;
                    until EndLoopPurchaseLines(TempPurchaseLine_LTT, PurchaseLineFound_L);

                    //Summenzeile
                    SizeRunsTotal_LT.Get(LotLine_LT."Size Run");
                    Clear(TempTempColourEntryBuffer_LTTT);
                    NextEntryNo_P += 10000;
                    CreatePurchMatrixLine(MatrixBuffer_PT, NextEntryNo_P, PurchaseLine_PT, MatrixBuffer_PT."Line Type"::Total, LotHeader_LT."Lot Type", LotLine_LT."Size Run",
                                          SizeRunsTotal_LT."Size Run Group", TempTempColourEntryBuffer_LTTT, LotHeader_LT."Lot Code", true, CurrentEntryNoSize_L, '');
                    SetTotals(MatrixBuffer_PT, RecRefTotal_LTR);

                    //Leerzeile
                    NextEntryNo_P += 10000;
                    CreatePurchMatrixLine(MatrixBuffer_PT, NextEntryNo_P, PurchaseLine_PT, MatrixBuffer_PT."Line Type"::Space, 0, '',
                                          '', TempTempColourEntryBuffer_LTTT, '', false, CurrentEntryNoSize_L, '');
                    RecRefTotal_LTR.Close();
                end;
                DialogMgt_GC.UpdateDialog(1);
            until TempLotHeader_LTT.Next() = 0;
            DialogMgt_GC.CloseDialog();
        end;
    end;

    [Scope('OnPrem')]
    procedure CheckColoursToCreate(var PurchLine_PT: Record "Purchase Line"; var MatrixBuffer_PT: Record "BET FN Matrix Buffer")
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        TempMatrixBufferSave_LTT: Record "BET FN Matrix Buffer" temporary;
    begin
        if MatrixBuffer_PT."Lot Code" <> '' then begin
            TempMatrixBufferSave_LTT.Reset();
            TempMatrixBufferSave_LTT.CopyFilters(MatrixBuffer_PT);
            TempMatrixBufferSave_LTT := MatrixBuffer_PT;

            MatrixBuffer_PT.Reset();
            MatrixBuffer_PT.SetRange("Item No.", TempMatrixBufferSave_LTT."Item No.");
            MatrixBuffer_PT.SetRange("Lot Code", MatrixBuffer_PT."Lot Code");
            MatrixBuffer_PT.SetRange("Line Type", MatrixBuffer_PT."Line Type"::Quantity);
            if MatrixBuffer_PT.Find('-') then
                repeat
                    MatrixBuffer_PT.TestField(Colour);

                    if not ColoursAssigned_LT.Get(MatrixBuffer_PT."Item No.", MatrixBuffer_PT.Colour) then begin
                        ColoursAssigned_LT.Init();
                        ColoursAssigned_LT."Item No." := MatrixBuffer_PT."Item No.";
                        ColoursAssigned_LT.Validate("Colour Code", MatrixBuffer_PT.Colour);
                        ColoursAssigned_LT."Colour Description" := MatrixBuffer_PT."Description 2";
                        ColoursAssigned_LT.Validate("Statistic Colour Code", MatrixBuffer_PT."Statistic Colour Code");  // BEDAV USC 16.10.15
                        ColoursAssigned_LT.Insert();

                        ColoursAssigned_LT.Validate("RGB Value"); // BEDAV THK 30.12.15
                        ColoursAssigned_LT.Modify();                // BEDAV THK 30.12.15
                    end;
                until MatrixBuffer_PT.Next() = 0;

            MatrixBuffer_PT.Reset();
            MatrixBuffer_PT.CopyFilters(TempMatrixBufferSave_LTT);
            MatrixBuffer_PT := TempMatrixBufferSave_LTT;
        end else begin
            MatrixBuffer_PT.TestField(Colour);

            if not ColoursAssigned_LT.Get(MatrixBuffer_PT."Item No.", MatrixBuffer_PT.Colour) then begin
                ColoursAssigned_LT.Init();
                ColoursAssigned_LT."Item No." := MatrixBuffer_PT."Item No.";
                ColoursAssigned_LT.Validate("Colour Code", MatrixBuffer_PT.Colour);
                ColoursAssigned_LT."Colour Description" := MatrixBuffer_PT."Description 2";
                MatrixBuffer_PT.CalcFields("Statistic Colour Code");  // beterna CLI 11.10.19 #1349
                ColoursAssigned_LT.Validate("Statistic Colour Code", MatrixBuffer_PT."Statistic Colour Code");  // BEDAV USC 16.10.15
                ColoursAssigned_LT.Insert();

                ColoursAssigned_LT.Validate("RGB Value"); // BEDAV THK 30.12.15
                ColoursAssigned_LT.Modify();                // BEDAV THK 30.12.15
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure SaveLotHeader(var CurrMatrixBuffer_PT: Record "BET FN Matrix Buffer"; var MatrixBufferTemp_PT: Record "BET FN Matrix Buffer" temporary)
    var
        LotHeader_LT: Record "BET FN Lot Header";
        SizeRunsTotal_LT: Record "BET FN Size Runs Total";
        LotMgt_LC: Codeunit "BET FN Lot Mgt";
    begin
        // BEDAV THK 14.04.16 - komplett überarbeitet
        if LotHeader_LT.Get(CurrMatrixBuffer_PT."Item No.", CurrMatrixBuffer_PT."Lot Code") then
            exit;

        SizeRunsTotal_LT.Get(CurrMatrixBuffer_PT."Size Run");
        LotHeader_LT.Reset();
        LotMgt_LC.CreateLotHeader(LotHeader_LT, CurrMatrixBuffer_PT."Item No.", CurrMatrixBuffer_PT."Lot Code", SizeRunsTotal_LT."Size Run Group", SizeRunsTotal_LT.Code);

        if CurrMatrixBuffer_PT."Source Type" = Database::"Purchase Line" then
            LotHeader_LT."Created From Order No." := CurrMatrixBuffer_PT."Source No.";
        LotHeader_LT."Source Type" := CurrMatrixBuffer_PT."Source Type";
        LotHeader_LT."Source No." := CurrMatrixBuffer_PT."Source No.";
        //LotHeader_LT."Lot Type" := CurrMatrixBuffer_PT."Lot Type";
        LotHeader_LT.Modify();

        MatrixBufferTemp_PT.Reset();
        MatrixBufferTemp_PT.SetRange("Item No.", CurrMatrixBuffer_PT."Item No.");
        MatrixBufferTemp_PT.SetRange("Lot Code", CurrMatrixBuffer_PT."Lot Code");
        case MatrixBufferTemp_PT."Source Type" of
            Database::"Purchase Line":
                MatrixBufferTemp_PT.SetRange("Line Type", MatrixBufferTemp_PT."Line Type"::"Quantity Lot Base");
            Database::"Warehouse Receipt Line":
                MatrixBufferTemp_PT.SetRange("Line Type", MatrixBufferTemp_PT."Line Type"::"Quantity to Receive");
        end;
        if MatrixBufferTemp_PT.Find('-') then
            repeat
                SaveLotLine(MatrixBufferTemp_PT);
            until MatrixBufferTemp_PT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure SaveLotLine(var MatrixBuffer_PT: Record "BET FN Matrix Buffer" temporary)
    var
        TempMatrixBufferSave_LTTT: Record "BET FN Matrix Buffer" temporary;
        Vendor_LT: Record Vendor;
        AvailCalcMgt_LC: Codeunit "BET FN Availability Calc Mgt";
        CreateVariants_LC: Codeunit "BET FN Create Vrnts And More";
        LotMgt_LC: Codeunit "BET FN Lot Mgt";
        RecRefMatrix_LRR: RecordRef;
        RecRefMatrixSize_LRR: RecordRef;
        MatrixSize_L: Code[10];
        VariantCode_L: Code[10];
        FieldIndex_L: Integer;
        QuantityBuffer_L: Decimal;
    begin
        TempMatrixBufferSave_LTTT.Reset();
        TempMatrixBufferSave_LTTT.DeleteAll();
        TempMatrixBufferSave_LTTT.CopyFilters(MatrixBuffer_PT);
        TempMatrixBufferSave_LTTT := MatrixBuffer_PT;

        //Größenzeile Matrix
        MatrixBuffer_PT.Reset();
        MatrixBuffer_PT.Get(TempMatrixBufferSave_LTTT."Entry No. Size");
        RecRefMatrixSize_LRR.GetTable(MatrixBuffer_PT);

        //Mengenzeile Matrix
        MatrixBuffer_PT.Reset();
        MatrixBuffer_PT.CopyFilters(TempMatrixBufferSave_LTTT);
        MatrixBuffer_PT.Get(TempMatrixBufferSave_LTTT."Entry No.");
        RecRefMatrix_LRR.GetTable(MatrixBuffer_PT);

        // BEDAV THK 14.04.16... Programmierung auf Basis "Lot Line" wurde entfernt
        //FN ROP 12.06.18...
        for FieldIndex_L := MatrixBuffer_PT.FieldNo("Field 1") to MatrixBuffer_PT.FieldNo("Field 40") do begin
            //statt:FOR FieldIndex_L := MatrixBuffer_PT.FieldNo("Field 1") TO MatrixBuffer_PT.FieldNo("Field 20") do begin
            // ...FN ROP 12.06.18
            if not Evaluate(MatrixSize_L, Format(RecRefMatrixSize_LRR.Field(FieldIndex_L))) then
                MatrixSize_L := '';
            if not Evaluate(QuantityBuffer_L, Format(RecRefMatrix_LRR.Field(FieldIndex_L))) then
                QuantityBuffer_L := 0;

            if (MatrixSize_L <> '') and (QuantityBuffer_L > 0) then begin
                VariantCode_L := AvailCalcMgt_LC.GetVariantCode(MatrixBuffer_PT."Item No.",
                                                                MatrixBuffer_PT.Colour,
                                                                MatrixBuffer_PT."Size Run",
                                                                MatrixSize_L);
                if VariantCode_L = '' then begin
                    Vendor_LT.Get(PurchaseHeader_GT."Buy-from Vendor No.");
                    Vendor_LT.TestField("BET FN Purch Only Allowd Vrnts", false);
                    VariantCode_L := CreateVariants_LC.CreateNewVariant(MatrixBuffer_PT."Item No.",
                                                                        MatrixBuffer_PT.Colour,
                                                                        MatrixBuffer_PT."Size Run",
                                                                        MatrixSize_L);
                end;
                LotMgt_LC.CreateLotDetailLine(MatrixBuffer_PT."Item No.", MatrixBuffer_PT."Lot Code", VariantCode_L, QuantityBuffer_L);
            end;
        end;
        // ...BEDAV THK 14.04.16
    end;

    local procedure CreateMatrixSize(PurchaseLine_PT: Record "Purchase Line"; var MatrixBuffer_PT: Record "BET FN Matrix Buffer"; var NextEntryNo_P: Integer)
    var
        PurchaseLine_LT: Record "Purchase Line";
    begin
        // BEDAV THK 29.12.15
        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document Type", PurchaseLine_PT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseLine_PT."Document No.");
        PurchaseLine_LT.SetRange(Type, PurchaseLine_PT.Type);
        PurchaseLine_LT.SetRange("No.", PurchaseLine_PT."No.");
        PurchaseLine_LT.SetRange("BET FN Lot Code", '');
        PurchaseLine_LT.SetFilter(Quantity, '<>%1', 0);
        if not PurchaseLine_LT.IsEmpty() then
            CreateMatrixFromPurchaseLineSize(PurchaseLine_PT, MatrixBuffer_PT, NextEntryNo_P);
    end;

    [Scope('OnPrem')]
    procedure CreateMatrixFromPurchaseLineSize(var PurchaseLine_PT: Record "Purchase Line"; var MatrixBuffer_PT: Record "BET FN Matrix Buffer"; var NextEntryNo_P: Integer)
    var
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        PurchaseHeader_LT: Record "Purchase Header";
        SizeRunsTotal_LT: Record "BET FN Size Runs Total";
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        TempTempColourEntryBuffer_LTTT: Record "BET FN Colour Entry Buffer" temporary;
        Item_LT: Record Item;
        TempDateBuffer_LTT: Record Date temporary;
        Vendor_LT: Record Vendor;
        RecRefCurrentSize_LTR: RecordRef;
        RecRefTotal_LTR: RecordRef;
        RecRef_LTR: RecordRef;
        MatrixLineExists_L: Boolean;
        CurrentEntryNoSize_L: Integer;
        MultiDate_L: Boolean;
    begin
        // BEDAV THK 29.12.15
        Item_LT.Get(PurchaseLine_PT."No.");
        PurchaseHeader_LT.Get(PurchaseLine_PT."Document Type", PurchaseLine_PT."Document No.");

        //FN ROP 03.07.18...
        Clear(Vendor_LT);
        if Vendor_LT.Get(PurchaseHeader_LT."Buy-from Vendor No.") then;
        // ...FN ROP 03.07.18

        // Prüfen, ob bereits Matrixzeilen existieren
        MatrixBuffer_PT.Reset();
        MatrixBuffer_PT.SetRange("Item No.", PurchaseLine_PT."No.");
        MatrixBuffer_PT.SetRange("Line Type", MatrixBuffer_PT."Line Type"::Quantity);
        MatrixBuffer_PT.SetRange("Lot Code", '');
        MatrixLineExists_L := not MatrixBuffer_PT.IsEmpty();

        // Überschrift
        if not MatrixLineExists_L then begin
            NextEntryNo_P += 100;
            CreatePurchMatrixLine(MatrixBuffer_PT, NextEntryNo_P, PurchaseLine_PT, MatrixBuffer_PT."Line Type"::Space,
                                  0, '', '', TempTempColourEntryBuffer_LTTT, '', false, 0, SingleQuantitiesLbl);
        end;

        // beterna DAN 05.09.17..
        MultiDate_L := IsMultiShipmentDate(PurchaseLine_PT, PurchaseHeader_LT."Expected Receipt Date");
        if MultiDate_L then
            GetShipmentDates(PurchaseLine_PT, TempDateBuffer_LTT);
        // ..beterna DAN 050.9.17

        ColoursAssigned_LT.Reset();
        ColoursAssigned_LT.SetRange("Item No.", PurchaseLine_PT."No.");
        if ColoursAssigned_LT.FindSet() then
            repeat
                SetColourEntryBuffer(TempColourEntryBuffer_GTT, ColoursAssigned_LT."Item No.", ColoursAssigned_LT."Colour Code", false);
            until ColoursAssigned_LT.Next() = 0;

        TempColourEntryBuffer_GTT.Reset();
        if TempColourEntryBuffer_GTT.FindSet() then begin
            RecRefTotal_LTR.Open(Database::"BET FN Matrix Buffer");

            repeat
                SizeRunsAssigned_LT.Reset();
                SizeRunsAssigned_LT.SetRange("Item No.", PurchaseLine_PT."No.");
                if SizeRunsAssigned_LT.FindSet() then
                    repeat
                        SizeRunsTotal_LT.Get(SizeRunsAssigned_LT."Size Run");

                        // Größenzeile
                        MatrixBuffer_PT.Reset();
                        MatrixBuffer_PT.SetRange("Line Type", MatrixBuffer_PT."Line Type"::Size);
                        MatrixBuffer_PT.SetRange("Item No.", PurchaseLine_PT."No.");
                        MatrixBuffer_PT.SetRange("Lot Code", '');
                        if SizeRunsTotal_LT."Size Run Group" <> '' then
                            MatrixBuffer_PT.SetRange("Size Run Group", SizeRunsTotal_LT."Size Run Group")
                        else
                            MatrixBuffer_PT.SetRange("Size Run", SizeRunsAssigned_LT."Size Run");
                        if not MatrixBuffer_PT.FindFirst() then begin
                            NextEntryNo_P += 100;
                            CreatePurchMatrixLine(MatrixBuffer_PT, NextEntryNo_P, PurchaseLine_PT, MatrixBuffer_PT."Line Type"::Size, 0, SizeRunsTotal_LT.Code, SizeRunsTotal_LT."Size Run Group",
                                                  TempColourEntryBuffer_GTT, '', false, NextEntryNo_P, '');

                            //beterna MTH 09.08.18...
                            // RecRef_LTR.GetTable(MatrixBuffer_PT);
                            // SetSizes(RecRef_LTR,Item_LT);
                            // RecRefCurrentSize_LTR := RecRef_LTR;
                            //...beterna MTH 09.08.18

                        end;
                        //beterna MTH 09.08.18...
                        RecRef_LTR.GetTable(MatrixBuffer_PT);
                        SetSizes(RecRef_LTR, Item_LT);
                        RecRefCurrentSize_LTR := RecRef_LTR;
                        //...beterna MTH 09.08.18
                        CurrentEntryNoSize_L := MatrixBuffer_PT."Entry No.";

                        //FN ROP 03.07.18...
                        if CheckMatrixForInsertRefSizes(RecRefCurrentSize_LTR, MatrixBuffer_PT, Item_LT."No.", SizeRunsTotal_LT.Code, TempColourEntryBuffer_GTT."Colour Code", Vendor_LT."Country/Region Code") then begin
                            NextEntryNo_P += 100;
                            CreatePurchMatrixLine(MatrixBuffer_PT
                                                  , NextEntryNo_P
                                                  , PurchaseLine_PT
                                                  , MatrixBuffer_PT."Line Type"::"Reference Size"
                                                  , 0
                                                  , SizeRunsTotal_LT.Code
                                                  , SizeRunsTotal_LT."Size Run Group"
                                                  , TempColourEntryBuffer_GTT
                                                  , ''
                                                  , false
                                                  , CurrentEntryNoSize_L
                                                  , TempColourEntryBuffer_GTT."Colour Description"
                                                  );

                            SetReferenceSizes(RecRefCurrentSize_LTR, MatrixBuffer_PT, Item_LT, NextEntryNo_P, Vendor_LT."Country/Region Code");
                        end;
                        // ...FN ROP 03.07.18

                        // beterna DAN 05.09.17..
                        if MultiDate_L then begin
                            TempDateBuffer_LTT.Reset();
                            TempDateBuffer_LTT.FindSet(false, false);
                            repeat
                                // Mengenzeile
                                MatrixBuffer_PT.Reset();
                                MatrixBuffer_PT.SetRange("Line Type", MatrixBuffer_PT."Line Type"::Quantity);
                                MatrixBuffer_PT.SetRange("Item No.", PurchaseLine_PT."No.");
                                MatrixBuffer_PT.SetRange(Colour, TempColourEntryBuffer_GTT."Colour Code");
                                MatrixBuffer_PT.SetRange("Size Run Group", SizeRunsTotal_LT."Size Run Group");
                                MatrixBuffer_PT.SetRange("Size Run", SizeRunsTotal_LT.Code);
                                MatrixBuffer_PT.SetRange("Delivery Date", TempDateBuffer_LTT."Period Start");
                                MatrixBuffer_PT.SetRange("Location Code", PurchaseHeader_LT."Location Code");
                                MatrixBuffer_PT.SetRange("Lot Code", '');
                                if not MatrixBuffer_PT.FindFirst() then begin
                                    if MatrixLineExists_L then
                                        NextEntryNo_P := GetNextEntryNo(NextEntryNo_P, MatrixBuffer_PT, Item_LT."No.")
                                    else
                                        NextEntryNo_P += 100;
                                    CreatePurchMatrixLine(MatrixBuffer_PT, NextEntryNo_P, PurchaseLine_PT, MatrixBuffer_PT."Line Type"::Quantity, 0, SizeRunsTotal_LT.Code, SizeRunsTotal_LT."Size Run Group",
                                                          TempColourEntryBuffer_GTT, '', false, CurrentEntryNoSize_L, TempColourEntryBuffer_GTT."Colour Description");
                                    MatrixBuffer_PT."Delivery Date" := TempDateBuffer_LTT."Period Start";
                                    MatrixBuffer_PT.Modify();
                                    if not MatrixLineExists_L then begin
                                        SetMatrixViewForNonEditable(MatrixBuffer_PT, RecRefCurrentSize_LTR);//BEDAV SF 04.03.16
                                        SetQuantitiesFromPurchaseLine(MatrixBuffer_PT, Item_LT, RecRefCurrentSize_LTR);
                                        UpdateTotals(RecRefTotal_LTR, MatrixBuffer_PT);
                                    end;
                                end;
                            until TempDateBuffer_LTT.Next() = 0;
                        end else begin
                            // ..beterna DAN 05.09.17
                            // Mengenzeile
                            MatrixBuffer_PT.Reset();
                            MatrixBuffer_PT.SetRange("Line Type", MatrixBuffer_PT."Line Type"::Quantity);
                            MatrixBuffer_PT.SetRange("Item No.", PurchaseLine_PT."No.");
                            MatrixBuffer_PT.SetRange(Colour, TempColourEntryBuffer_GTT."Colour Code");
                            MatrixBuffer_PT.SetRange("Size Run Group", SizeRunsTotal_LT."Size Run Group");
                            MatrixBuffer_PT.SetRange("Size Run", SizeRunsTotal_LT.Code);
                            MatrixBuffer_PT.SetRange("Delivery Date", PurchaseHeader_LT."Expected Receipt Date");
                            MatrixBuffer_PT.SetRange("Location Code", PurchaseHeader_LT."Location Code");
                            MatrixBuffer_PT.SetRange("Lot Code", '');
                            if not MatrixBuffer_PT.FindFirst() then begin
                                if MatrixLineExists_L then
                                    NextEntryNo_P := GetNextEntryNo(NextEntryNo_P, MatrixBuffer_PT, Item_LT."No.")
                                else
                                    NextEntryNo_P += 100;
                                CreatePurchMatrixLine(MatrixBuffer_PT, NextEntryNo_P, PurchaseLine_PT, MatrixBuffer_PT."Line Type"::Quantity, 0, SizeRunsTotal_LT.Code, SizeRunsTotal_LT."Size Run Group",
                                                      TempColourEntryBuffer_GTT, '', false, CurrentEntryNoSize_L, TempColourEntryBuffer_GTT."Colour Description");
                                if not MatrixLineExists_L then begin
                                    SetMatrixViewForNonEditable(MatrixBuffer_PT, RecRefCurrentSize_LTR);//BEDAV SF 04.03.16
                                    SetQuantitiesFromPurchaseLine(MatrixBuffer_PT, Item_LT, RecRefCurrentSize_LTR);
                                    UpdateTotals(RecRefTotal_LTR, MatrixBuffer_PT);
                                end;
                            end;
                        end;   // beterna DAN 05.09.17
                    until SizeRunsAssigned_LT.Next() = 0;
            until TempColourEntryBuffer_GTT.Next() = 0;

            if not MatrixLineExists_L then begin
                // Summenzeile
                Clear(TempTempColourEntryBuffer_LTTT);
                NextEntryNo_P += 100;
                CreatePurchMatrixLine(MatrixBuffer_PT, NextEntryNo_P, PurchaseLine_PT, MatrixBuffer_PT."Line Type"::Total, 0, SizeRunsTotal_LT.Code, SizeRunsTotal_LT."Size Run Group",
                                      TempTempColourEntryBuffer_LTTT, '', false, CurrentEntryNoSize_L, '');
                SetTotals(MatrixBuffer_PT, RecRefTotal_LTR);

                //Leerzeile
                NextEntryNo_P += 100;
                CreatePurchMatrixLine(MatrixBuffer_PT, NextEntryNo_P, PurchaseLine_PT, MatrixBuffer_PT."Line Type"::Space, 0, SizeRunsTotal_LT.Code, SizeRunsTotal_LT."Size Run Group",
                                      TempTempColourEntryBuffer_LTTT, '', false, CurrentEntryNoSize_L, '');
            end;
            RecRefTotal_LTR.Close();
        end;
        MatrixBuffer_PT.Reset();
    end;

    local procedure CreateMatrixLot(PurchaseLine_PT: Record "Purchase Line"; var MatrixBuffer_PT: Record "BET FN Matrix Buffer"; var NextEntryNo_P: Integer)
    var
        PurchaseLine_LT: Record "Purchase Line";
        TempLotHeader_LTT: Record "BET FN Lot Header" temporary;
    begin
        // BEDAV THK 29.12.15
        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document Type", PurchaseLine_PT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseLine_PT."Document No.");
        PurchaseLine_LT.SetRange(Type, PurchaseLine_PT.Type);
        PurchaseLine_LT.SetRange("No.", PurchaseLine_PT."No.");
        PurchaseLine_LT.SetFilter("BET FN Lot Code", '<>%1', '');
        if PurchaseLine_LT.FindSet() then
            repeat
                if not TempLotHeader_LTT.Get(PurchaseLine_LT."No.", PurchaseLine_LT."BET FN Lot Code") then begin
                    TempLotHeader_LTT.Init();
                    TempLotHeader_LTT."Item No." := PurchaseLine_LT."No.";
                    TempLotHeader_LTT."Lot Code" := PurchaseLine_LT."BET FN Lot Code";
                    TempLotHeader_LTT.Insert();
                end;
            until PurchaseLine_LT.Next() = 0
        else
            exit;

        TempLotHeader_LTT.Reset();
        if TempLotHeader_LTT.FindSet() then
            repeat
                CreateMatrixFromLotBase(PurchaseLine_PT, MatrixBuffer_PT, NextEntryNo_P, TempLotHeader_LTT."Lot Code");
            until TempLotHeader_LTT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure CreateMatrixFromLotBase(var PurchaseLine_PT: Record "Purchase Line"; var MatrixBuffer_PT: Record "BET FN Matrix Buffer"; var NextEntryNo_P: Integer; LotCode_P: Code[10])
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        Item_LT: Record Item;
        PurchaseHeader_LT: Record "Purchase Header";
        LotHeader_LT: Record "BET FN Lot Header";
        TempTempColourEntryBuffer_LTTT: Record "BET FN Colour Entry Buffer" temporary;
        SizeRunsTotal_LT: Record "BET FN Size Runs Total";
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        LotDetailLine_LT: Record "BET FN Lot Detail Line";
        TempMatrixBuffer_LTT: Record "BET FN Matrix Buffer" temporary;
        RecRefCurrentSize_LTR: RecordRef;
        RecRefTotal_LTR: RecordRef;
        RecRef_LTR: RecordRef;
        CurrentEntryNoSize_L: Integer;
        MatrixLotLineExists_L: Boolean;
    begin
        // BEDAV THK 29.12.15
        Item_LT.Get(PurchaseLine_PT."No.");
        PurchaseHeader_LT.Get(PurchaseLine_PT."Document Type", PurchaseLine_PT."Document No.");

        // Prüfen, ob bereits Matrixzeilen existieren
        MatrixBuffer_PT.Reset();
        MatrixBuffer_PT.SetRange("Item No.", PurchaseLine_PT."No.");
        MatrixBuffer_PT.SetRange("Line Type", MatrixBuffer_PT."Line Type"::Quantity);
        MatrixBuffer_PT.SetFilter("Lot Code", '<>%1', '');
        MatrixLotLineExists_L := not MatrixBuffer_PT.IsEmpty();

        // Überschrift
        if not MatrixLotLineExists_L then begin
            NextEntryNo_P += 10000;
            CreatePurchMatrixLine(MatrixBuffer_PT, NextEntryNo_P, PurchaseLine_PT, MatrixBuffer_PT."Line Type"::Space,
                                  0, '', '', TempTempColourEntryBuffer_LTTT, '', false, 0, LotsLbl);
        end;

        LotHeader_LT.Get(Item_LT."No.", LotCode_P);

        // BEDAV THK 14.04.16...
        SizeRunsAssigned_LT.Reset();
        SizeRunsAssigned_LT.SetRange("Item No.", Item_LT."No.");
        SizeRunsAssigned_LT.FindFirst();
        // ...BEDAV THK 14.04.16

        //Größenzeile
        MatrixBuffer_PT.Reset();
        MatrixBuffer_PT.SetRange("Item No.", Item_LT."No.");
        MatrixBuffer_PT.SetRange("Lot Code", LotCode_P);
        MatrixBuffer_PT.SetRange("Size Run", SizeRunsAssigned_LT."Size Run");  // BEDAV THK 14.04.16 statt LotLine_LT."Size Run"
        MatrixBuffer_PT.SetRange("Line Type", MatrixBuffer_PT."Line Type"::Size);
        if not MatrixBuffer_PT.FindFirst() then begin
            SizeRunsTotal_LT.Get(SizeRunsAssigned_LT."Size Run"); // BEDAV THK 14.04.16 statt LotLine_LT."Size Run"
            NextEntryNo_P += 10000;
            CreatePurchMatrixLine(MatrixBuffer_PT, NextEntryNo_P, PurchaseLine_PT, MatrixBuffer_PT."Line Type"::Size, LotHeader_LT."Lot Type", SizeRunsAssigned_LT."Size Run", // BEDAV THK 14.04.16 statt LotLine_LT."Size Run"
                                  SizeRunsTotal_LT."Size Run Group", TempTempColourEntryBuffer_LTTT, LotHeader_LT."Lot Code", true, NextEntryNo_P, '');
        end;
        CurrentEntryNoSize_L := MatrixBuffer_PT."Entry No.";

        RecRef_LTR.GetTable(MatrixBuffer_PT);
        SetSizes(RecRef_LTR, Item_LT);
        RecRefCurrentSize_LTR := RecRef_LTR;
        RecRefTotal_LTR.Open(Database::"BET FN Matrix Buffer");

        //Lotbasismengenzeile
        // BEDAV THK 14.04.16... Anpassung an neues Lot-Datenmodell, alte Programmierung entfernt
        LotDetailLine_LT.Reset();
        LotDetailLine_LT.SetCurrentKey("Item No.", Colour, "Size Run", "Size Sequence", Size);
        LotDetailLine_LT.SetRange("Item No.", Item_LT."No.");
        LotDetailLine_LT.SetRange("Lot Code", LotCode_P);
        if LotDetailLine_LT.FindSet() then
            repeat
                MatrixBuffer_PT.Reset();
                MatrixBuffer_PT.SetRange("Line Type", MatrixBuffer_PT."Line Type"::"Quantity Lot Base");
                MatrixBuffer_PT.SetRange("Item No.", Item_LT."No.");
                MatrixBuffer_PT.SetRange("Size Run", LotDetailLine_LT."Size Run");
                MatrixBuffer_PT.SetRange(Colour, LotDetailLine_LT.Colour);
                MatrixBuffer_PT.SetRange("Delivery Date", PurchaseHeader_LT."Expected Receipt Date");
                MatrixBuffer_PT.SetRange("Location Code", PurchaseHeader_LT."Location Code");
                MatrixBuffer_PT.SetRange("Lot Code", LotCode_P);
                if not MatrixBuffer_PT.FindFirst() then begin
                    ColoursAssigned_LT.Get(LotDetailLine_LT."Item No.", LotDetailLine_LT.Colour);
                    SizeRunsTotal_LT.Get(LotDetailLine_LT."Size Run");
                    SetColourEntryBuffer(TempTempColourEntryBuffer_LTTT, LotDetailLine_LT."Item No.", LotDetailLine_LT.Colour, true);
                    NextEntryNo_P += 10000;
                    CreatePurchMatrixLine(MatrixBuffer_PT, NextEntryNo_P, PurchaseLine_PT, MatrixBuffer_PT."Line Type"::"Quantity Lot Base", LotHeader_LT."Lot Type", LotDetailLine_LT."Size Run",
                                          SizeRunsTotal_LT."Size Run Group", TempTempColourEntryBuffer_LTTT, LotHeader_LT."Lot Code", true, CurrentEntryNoSize_L, TempTempColourEntryBuffer_LTTT."Colour Description");
                end;
                SetBaseQuantitiesFromLotLine(MatrixBuffer_PT, Item_LT, RecRefCurrentSize_LTR, LotDetailLine_LT);
            until LotDetailLine_LT.Next() = 0;

        //Lotmengenzeile
        if LotDetailLine_LT.FindSet() then
            repeat
                MatrixBuffer_PT.Reset();
                MatrixBuffer_PT.SetRange("Line Type", MatrixBuffer_PT."Line Type"::Quantity);
                MatrixBuffer_PT.SetRange("Item No.", Item_LT."No.");
                MatrixBuffer_PT.SetRange("Size Run", LotDetailLine_LT."Size Run");
                MatrixBuffer_PT.SetRange(Colour, LotDetailLine_LT.Colour);
                MatrixBuffer_PT.SetRange("Delivery Date", PurchaseHeader_LT."Expected Receipt Date");
                MatrixBuffer_PT.SetRange("Location Code", PurchaseHeader_LT."Location Code");
                MatrixBuffer_PT.SetRange("Lot Code", LotCode_P);
                if not MatrixBuffer_PT.FindFirst() then begin
                    ColoursAssigned_LT.Get(LotDetailLine_LT."Item No.", LotDetailLine_LT.Colour);
                    SizeRunsTotal_LT.Get(LotDetailLine_LT."Size Run");
                    SetColourEntryBuffer(TempTempColourEntryBuffer_LTTT, LotDetailLine_LT."Item No.", LotDetailLine_LT.Colour, true);
                    NextEntryNo_P += 10000;
                    CreatePurchMatrixLine(MatrixBuffer_PT, NextEntryNo_P, PurchaseLine_PT, MatrixBuffer_PT."Line Type"::Quantity, LotHeader_LT."Lot Type", LotDetailLine_LT."Size Run",
                                          SizeRunsTotal_LT."Size Run Group", TempTempColourEntryBuffer_LTTT, LotHeader_LT."Lot Code", true, CurrentEntryNoSize_L, TempTempColourEntryBuffer_LTTT."Colour Description");
                end;
                SetQuantitiesFromPurchaseLine(MatrixBuffer_PT, Item_LT, RecRefCurrentSize_LTR);

                if not TempMatrixBuffer_LTT.Get(MatrixBuffer_PT."Entry No.") then begin
                    UpdateTotals(RecRefTotal_LTR, MatrixBuffer_PT);
                    TempMatrixBuffer_LTT := MatrixBuffer_PT;
                    TempMatrixBuffer_LTT.Insert();
                end;
            until LotDetailLine_LT.Next() = 0;
        // ...BEDAV THK 14.04.16

        MatrixBuffer_PT.Reset();
        MatrixBuffer_PT.SetRange("Line Type", MatrixBuffer_PT."Line Type"::Total);
        MatrixBuffer_PT.SetRange("Item No.", Item_LT."No.");
        MatrixBuffer_PT.SetRange("Lot Code", LotCode_P);
        if MatrixBuffer_PT.IsEmpty() then begin
            //Summenzeile
            Clear(TempTempColourEntryBuffer_LTTT);
            NextEntryNo_P += 10000;
            CreatePurchMatrixLine(MatrixBuffer_PT, NextEntryNo_P, PurchaseLine_PT, MatrixBuffer_PT."Line Type"::Total, LotHeader_LT."Lot Type", SizeRunsAssigned_LT."Size Run",  // BEDAV THK 14.04.16 statt LotLine_LT."Size Run"
                                  SizeRunsTotal_LT."Size Run Group", TempTempColourEntryBuffer_LTTT, LotHeader_LT."Lot Code", true, CurrentEntryNoSize_L, '');
            SetTotals(MatrixBuffer_PT, RecRefTotal_LTR);

            //Leerzeile
            NextEntryNo_P += 10000;
            CreatePurchMatrixLine(MatrixBuffer_PT, NextEntryNo_P, PurchaseLine_PT, MatrixBuffer_PT."Line Type"::Space, 0, '',
                                  '', TempTempColourEntryBuffer_LTTT, '', false, CurrentEntryNoSize_L, '');
        end;
        RecRefTotal_LTR.Close();
        MatrixBuffer_PT.Reset();
    end;

    [Scope('OnPrem')]
    procedure CreateLotFromPurchaseMatrix(var MatrixBuffer_PT: Record "BET FN Matrix Buffer"; PurchaseLine_PT: Record "Purchase Line"; HowCreate_P: Integer)
    var
        PurchaseHeader_LT: Record "Purchase Header";
        TempLotHeader_LTT: Record "BET FN Lot Header" temporary;
        Item_LT: Record Item;
        SizeRunsTotal_LT: Record "BET FN Size Runs Total";
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        ColourEntryBuffer_LT: Record "BET FN Colour Entry Buffer";
        TempColourEntryBuffer_LTT: Record "BET FN Colour Entry Buffer" temporary;
        ColourEntryBuffer_LP: Page "BET FN Colour Entry Buffer";
        RecRef_LTR: RecordRef;
        RecRefCurrentSize_LTR: RecordRef;
        LotCode_L: Code[10];
        NextEntryNo_L: Integer;
        CurrentEntryNoSize_L: Integer;
        NextEntryNoBase_L: Integer;
        NextEntryNoLine_L: Integer;
        LotType_L: Integer;
        MatrixLotLineExists_L: Boolean;
    begin
        // BEDAV THK 29.12.15
        TempColourEntryBuffer_GTT.Reset();
        if TempColourEntryBuffer_GTT.IsEmpty() then
            exit;

        Item_LT.Get(PurchaseLine_PT."No.");
        PurchaseHeader_LT.Get(PurchaseLine_PT."Document Type", PurchaseLine_PT."Document No.");

        // Farbe für Einfarblot ermitteln
        if HowCreate_P = 3 then begin
            Clear(ColourEntryBuffer_LP);
            ColourEntryBuffer_LP.SetColours(TempColourEntryBuffer_GTT);
            ColourEntryBuffer_LP.SetItem(PurchaseLine_PT."No.");
            ColourEntryBuffer_LP.LookupMode(true);
            ColourEntryBuffer_LP.Editable(false);
            if ColourEntryBuffer_LP.RunModal() = Action::LookupOK then begin
                ColourEntryBuffer_LP.GetRecord(ColourEntryBuffer_LT);
                TempColourEntryBuffer_GTT.SetRange("Colour Code", ColourEntryBuffer_LT."Colour Code");
            end else
                exit;
        end;

        // Prüfen, ob bereits Matrixzeilen existieren
        MatrixBuffer_PT.Reset();
        if MatrixBuffer_PT.FindLast() then
            NextEntryNo_L := MatrixBuffer_PT."Entry No."
        else
            NextEntryNo_L := 0;
        MatrixBuffer_PT.SetRange("Item No.", PurchaseLine_PT."No.");
        MatrixBuffer_PT.SetRange("Line Type", MatrixBuffer_PT."Line Type"::Quantity);
        MatrixBuffer_PT.SetFilter("Lot Code", '<>%1', '');
        MatrixLotLineExists_L := not MatrixBuffer_PT.IsEmpty();

        // Überschrift
        if not MatrixLotLineExists_L then begin
            NextEntryNo_L += 10000;
            CreatePurchMatrixLine(MatrixBuffer_PT, NextEntryNo_L, PurchaseLine_PT, MatrixBuffer_PT."Line Type"::Space,
                                  0, '', '', TempColourEntryBuffer_LTT, '', false, 0, LotsLbl);
        end;

        // Neue Lotcodes ermitteln
        TempLotHeader_LTT.Reset();
        TempLotHeader_LTT.DeleteAll();
        if TempColourEntryBuffer_GTT.FindSet() then begin
            LotCode_L := GetNextLotCode(Item_LT."No.", MatrixBuffer_PT);
            repeat
                if not TempLotHeader_LTT.Get(Item_LT."No.", LotCode_L) then begin
                    TempLotHeader_LTT.Init();
                    TempLotHeader_LTT."Item No." := Item_LT."No.";
                    TempLotHeader_LTT."Lot Code" := LotCode_L;
                    TempLotHeader_LTT.Insert();
                end;
                LotCode_L := IncStr(LotCode_L);
            until (TempColourEntryBuffer_GTT.Next() = 0) or (HowCreate_P = 4);
        end;

        // Lotart festlegen
        case HowCreate_P of
            3, 5:
                LotType_L := 0;
            4:
                LotType_L := 1;
            else
                LotType_L := 0;
        end;

        if TempColourEntryBuffer_GTT.FindSet() then
            repeat
                TempLotHeader_LTT.Reset();
                if TempLotHeader_LTT.FindFirst() then begin
                    LotCode_L := TempLotHeader_LTT."Lot Code";
                    TempLotHeader_LTT.Delete();
                end;

                SizeRunsAssigned_LT.Reset();
                SizeRunsAssigned_LT.SetRange("Item No.", Item_LT."No.");
                if SizeRunsAssigned_LT.FindSet() then
                    repeat
                        SizeRunsTotal_LT.Get(SizeRunsAssigned_LT."Size Run");

                        // Größenzeile
                        MatrixBuffer_PT.Reset();
                        MatrixBuffer_PT.SetRange("Line Type", MatrixBuffer_PT."Line Type"::Size);
                        MatrixBuffer_PT.SetRange("Item No.", Item_LT."No.");
                        MatrixBuffer_PT.SetRange("Lot Code", LotCode_L);
                        if SizeRunsTotal_LT."Size Run Group" = '' then
                            MatrixBuffer_PT.SetRange("Size Run", SizeRunsAssigned_LT."Size Run")
                        else
                            MatrixBuffer_PT.SetRange("Size Run Group", SizeRunsTotal_LT."Size Run Group");

                        if not MatrixBuffer_PT.FindFirst() then begin
                            NextEntryNo_L += 10000;
                            CreatePurchMatrixLine(MatrixBuffer_PT, NextEntryNo_L, PurchaseLine_PT, MatrixBuffer_PT."Line Type"::Size, LotType_L, SizeRunsAssigned_LT."Size Run",
                                                  SizeRunsTotal_LT."Size Run Group", TempColourEntryBuffer_GTT, LotCode_L, false, NextEntryNo_L, '');
                            NextEntryNoBase_L := MatrixBuffer_PT."Entry No.";
                            NextEntryNo_L += 10000;
                            NextEntryNoLine_L := NextEntryNo_L;
                        end;
                        CurrentEntryNoSize_L := MatrixBuffer_PT."Entry No.";

                        RecRef_LTR.GetTable(MatrixBuffer_PT);
                        SetSizes(RecRef_LTR, Item_LT);
                        RecRefCurrentSize_LTR := RecRef_LTR;

                        // Lotbasismengenzeile
                        MatrixBuffer_PT.Reset();
                        MatrixBuffer_PT.SetRange("Line Type", MatrixBuffer_PT."Line Type"::"Quantity Lot Base");
                        MatrixBuffer_PT.SetRange("Item No.", Item_LT."No.");
                        MatrixBuffer_PT.SetRange("Size Run", SizeRunsAssigned_LT."Size Run");
                        MatrixBuffer_PT.SetRange(Colour, TempColourEntryBuffer_GTT."Colour Code");
                        MatrixBuffer_PT.SetRange("Delivery Date", PurchaseHeader_LT."Expected Receipt Date");
                        MatrixBuffer_PT.SetRange("Location Code", PurchaseHeader_LT."Location Code");
                        MatrixBuffer_PT.SetRange("Lot Code", LotCode_L);
                        if MatrixBuffer_PT.IsEmpty() then begin
                            NextEntryNoBase_L += 100;
                            CreatePurchMatrixLine(MatrixBuffer_PT, NextEntryNoBase_L, PurchaseLine_PT, MatrixBuffer_PT."Line Type"::"Quantity Lot Base", LotType_L, SizeRunsAssigned_LT."Size Run",
                                                  SizeRunsTotal_LT."Size Run Group", TempColourEntryBuffer_GTT, LotCode_L, false, CurrentEntryNoSize_L, TempColourEntryBuffer_GTT."Colour Description");
                            SetQuantitiesFromPurchaseLine(MatrixBuffer_PT, Item_LT, RecRefCurrentSize_LTR);
                        end;

                        // Lotmengenzeile
                        MatrixBuffer_PT.Reset();
                        MatrixBuffer_PT.SetRange("Line Type", MatrixBuffer_PT."Line Type"::Quantity);
                        MatrixBuffer_PT.SetRange("Item No.", Item_LT."No.");
                        MatrixBuffer_PT.SetRange("Size Run", SizeRunsAssigned_LT."Size Run");
                        MatrixBuffer_PT.SetRange(Colour, TempColourEntryBuffer_GTT."Colour Code");
                        MatrixBuffer_PT.SetRange("Delivery Date", PurchaseHeader_LT."Expected Receipt Date");
                        MatrixBuffer_PT.SetRange("Location Code", PurchaseHeader_LT."Location Code");
                        MatrixBuffer_PT.SetRange("Lot Code", LotCode_L);
                        if MatrixBuffer_PT.IsEmpty() then begin
                            NextEntryNoLine_L += 100;
                            CreatePurchMatrixLine(MatrixBuffer_PT, NextEntryNoLine_L, PurchaseLine_PT, MatrixBuffer_PT."Line Type"::Quantity, LotType_L, SizeRunsAssigned_LT."Size Run",
                                                  SizeRunsTotal_LT."Size Run Group", TempColourEntryBuffer_GTT, LotCode_L, false, CurrentEntryNoSize_L, TempColourEntryBuffer_GTT."Colour Description");
                            SetQuantitiesFromPurchaseLine(MatrixBuffer_PT, Item_LT, RecRefCurrentSize_LTR);
                        end;
                    until SizeRunsAssigned_LT.Next() = 0;

                MatrixBuffer_PT.Reset();
                MatrixBuffer_PT.SetRange("Line Type", MatrixBuffer_PT."Line Type"::Total);
                MatrixBuffer_PT.SetRange("Item No.", Item_LT."No.");
                MatrixBuffer_PT.SetRange("Lot Code", LotCode_L);
                if MatrixBuffer_PT.IsEmpty() then begin
                    // Summenzeile
                    Clear(TempColourEntryBuffer_LTT);
                    NextEntryNo_L += 10000;
                    CreatePurchMatrixLine(MatrixBuffer_PT, NextEntryNo_L, PurchaseLine_PT, MatrixBuffer_PT."Line Type"::Total, LotType_L, SizeRunsAssigned_LT."Size Run",
                                          SizeRunsTotal_LT."Size Run Group", TempColourEntryBuffer_LTT, LotCode_L, false, CurrentEntryNoSize_L, '');

                    // Leerzeile
                    NextEntryNo_L += 10000;
                    CreatePurchMatrixLine(MatrixBuffer_PT, NextEntryNo_L, PurchaseLine_PT, MatrixBuffer_PT."Line Type"::Space, 0, '',
                                          '', TempColourEntryBuffer_LTT, '', false, CurrentEntryNoSize_L, '');
                end;
            until TempColourEntryBuffer_GTT.Next() = 0;
        MatrixBuffer_PT.Reset();
    end;

    local procedure CreatePurchMatrixLine(var MatrixBuffer_PT: Record "BET FN Matrix Buffer"; var NextEntryNo_P: Integer; PurchaseLine_PT: Record "Purchase Line"; LineType_P: Integer; LotType_P: Integer; SizeRun_P: Code[10]; SizeRunGroup_P: Code[10]; ColourEntryBuffer_PT: Record "BET FN Colour Entry Buffer"; LotCode_P: Code[10]; LotExists_P: Boolean; CurrentEntryNoSize_P: Integer; Description2_P: Text)
    var
        Item_LT: Record Item;
        PurchaseHeader_LT: Record "Purchase Header";
    begin
        // BEDAV THK 29.12.15
        MatrixBuffer_PT.Reset();
        MatrixBuffer_PT.Init();
        MatrixBuffer_PT."Entry No." := NextEntryNo_P;
        MatrixBuffer_PT."Line Type" := LineType_P;
        MatrixBuffer_PT."Lot Type" := LotType_P;

        MatrixBuffer_PT."Item No." := PurchaseLine_PT."No.";
        MatrixBuffer_PT."Size Run" := SizeRun_P;
        MatrixBuffer_PT."Size Run Group" := SizeRunGroup_P;
        MatrixBuffer_PT.Colour := ColourEntryBuffer_PT."Colour Code";
        MatrixBuffer_PT."Statistic Colour Code" := ColourEntryBuffer_PT."Statistic Colour Code";
        MatrixBuffer_PT."Vendor Colour Code" := ColourEntryBuffer_PT."Vendor Colour Code";
        MatrixBuffer_PT."Vendor Colour Description" := ColourEntryBuffer_PT."Vendor Colour Description";
        MatrixBuffer_PT."Lot Code" := LotCode_P;
        MatrixBuffer_PT."Lot Exists" := LotExists_P;

        Item_LT.Get(PurchaseLine_PT."No.");
        MatrixBuffer_PT.Description := PurchaseLine_PT.Description;
        MatrixBuffer_PT."Description 2" := Description2_P;
        MatrixBuffer_PT."Description 3" := Item_LT."Vendor Item No.";
        PurchaseHeader_LT.Get(PurchaseLine_PT."Document Type", PurchaseLine_PT."Document No.");
        MatrixBuffer_PT."Delivery Date" := PurchaseHeader_LT."Expected Receipt Date";
        MatrixBuffer_PT."Location Code" := PurchaseHeader_LT."Location Code";

        MatrixBuffer_PT."Entry No. Size" := CurrentEntryNoSize_P;
        MatrixBuffer_PT."Source Type" := Database::"Purchase Line";
        MatrixBuffer_PT."Source Subtype" := PurchaseLine_PT."Document Type".AsInteger();
        MatrixBuffer_PT."Source No." := PurchaseLine_PT."Document No.";
        MatrixBuffer_PT.Insert();
    end;

    local procedure SetLotLineQtyInMatrix(var LotLine_PT: Record "BET FN Lot Line"; var MatrixBuffer_PT: Record "BET FN Matrix Buffer"; PurchaseLine_PT: Record "Purchase Line")
    var
        RecRefLot_LRR: RecordRef;
        RecRefMatrix_LRR: RecordRef;
        FieldRef_LFR: FieldRef;
        FieldIndex_L: Integer;
        FieldIndex2_L: Integer;
    begin
        // BEDAV THK 29.12.15
        RecRefLot_LRR.GetTable(LotLine_PT);
        RecRefMatrix_LRR.GetTable(MatrixBuffer_PT);
        FieldIndex2_L := LotLine_PT.FieldNo("Field 1");
        //FN ROP 12.06.18...
        for FieldIndex_L := MatrixBuffer_PT.FieldNo("Field 1") to MatrixBuffer_PT.FieldNo("Field 40") do begin
            //statt:FOR FieldIndex_L := MatrixBuffer_PT.FieldNo("Field 1") TO MatrixBuffer_PT.FieldNo("Field 20") do begin
            // ...FN ROP 12.06.18
            if (Format(RecRefLot_LRR.Field(FieldIndex2_L)) <> '') and
               RecRefMatrix_LRR.FieldExist(FieldIndex_L)
            then begin
                FieldRef_LFR := RecRefMatrix_LRR.Field(FieldIndex_L);
                FieldRef_LFR.Value(Format(RecRefLot_LRR.Field(FieldIndex2_L)));
            end;
            FieldIndex2_L += 1;
        end;

        FieldRef_LFR := RecRefMatrix_LRR.Field(MatrixBuffer_PT.FieldNo("Quantity Total"));
        FieldRef_LFR.Value(LotLine_PT."Qty. per Lot Colour");

        FieldRef_LFR := RecRefMatrix_LRR.Field(MatrixBuffer_PT.FieldNo("Amount Total"));
        FieldRef_LFR.Value(Format(PurchaseLine_PT."Direct Unit Cost" * LotLine_PT."Qty. per Lot Colour"));

        RecRefMatrix_LRR.SetTable(MatrixBuffer_PT);
        MatrixBuffer_PT.Modify();
    end;

    local procedure GetNextEntryNo(NextEntryNo_P: Integer; var MatrixBuffer_PT: Record "BET FN Matrix Buffer"; ItemNo_P: Code[20]): Integer
    begin
        // BEDAV THK 29.12.15
        MatrixBuffer_PT.Reset();
        MatrixBuffer_PT.SetRange("Line Type", MatrixBuffer_PT."Line Type"::Quantity);
        MatrixBuffer_PT.SetRange("Item No.", ItemNo_P);
        MatrixBuffer_PT.SetRange("Lot Code", '');
        if MatrixBuffer_PT.FindLast() then
            exit(MatrixBuffer_PT."Entry No." + 1)
        else
            exit(NextEntryNo_P + 100);
    end;

    [Scope('OnPrem')]
    procedure SetBaseQuantitiesFromLotLine(var MatrixBuffer_PT: Record "BET FN Matrix Buffer"; Item_PT: Record Item; RecRefCurrentSize_PTR: RecordRef; LotDetailLine_PT: Record "BET FN Lot Detail Line")
    var
        PurchaseLine_LT: Record "Purchase Line";
        ItemVariant_LT: Record "Item Variant";
        Vendor_LT: Record Vendor;
        FashionSetup_LT: Record "BET FN Fashion Setup";
        RecRefQuantity_LTR: RecordRef;
        FieldRef_LFR: FieldRef;
        Index_L: Integer;
        QtyperLot_L: Decimal;
        AmountPerLot_L: Decimal;
        HasChanged_L: Boolean;
    begin
        // BEDAV THK 29.12.15
        // BEDAV THK 14.04.16 - Komplett überarbeitet, Anpassung an neues Lot-Datenmodell
        FashionSetup_LT.Get();
        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetCurrentKey("Document No.", Type, "No.", "Variant Code", "Location Code", "Expected Receipt Date", "Direct Unit Cost", "Line Discount %", "BET FN Lot Code");
        PurchaseLine_LT.SetRange("Document Type", MatrixBuffer_PT."Source Subtype");
        PurchaseLine_LT.SetRange("Document No.", MatrixBuffer_PT."Source No.");
        PurchaseLine_LT.SetRange(Type, PurchaseLine_LT.Type::Item);
        PurchaseLine_LT.SetRange("No.", MatrixBuffer_PT."Item No.");
        PurchaseLine_LT.SetRange("Location Code", MatrixBuffer_PT."Location Code");
        PurchaseLine_LT.SetRange("Expected Receipt Date", MatrixBuffer_PT."Delivery Date");
        PurchaseLine_LT.SetRange("BET FN Lot Code", MatrixBuffer_PT."Lot Code");

        RecRefQuantity_LTR.GetTable(MatrixBuffer_PT);
        //FN ROP 12.06.18...
        for Index_L := MatrixBuffer_PT.FieldNo("Field 1") to MatrixBuffer_PT.FieldNo("Field 40") do
            //statt:FOR Index_L := MatrixBuffer_PT.FieldNo("Field 1") TO MatrixBuffer_PT.FieldNo("Field 20") do begin
            // ...FN ROP 12.06.18
            if RecRefCurrentSize_PTR.FieldExist(Index_L) then begin
                if Item_PT."BET FN Identification Nos Type" = Item_PT."BET FN Identification Nos Type"::Default then begin
                    ItemVariant_LT.Reset();
                    ItemVariant_LT.SetCurrentKey("Item No.", Code);
                    ItemVariant_LT.SetRange("Item No.", MatrixBuffer_PT."Item No.");
                    ItemVariant_LT.SetRange(Code, Format(RecRefCurrentSize_PTR.Field(Index_L)));
                end else begin
                    ItemVariant_LT.Reset();
                    ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Colour");
                    ItemVariant_LT.SetRange("Item No.", MatrixBuffer_PT."Item No.");
                    ItemVariant_LT.SetRange("BET FN Colour", MatrixBuffer_PT.Colour);
                    ItemVariant_LT.SetRange("BET FN Size Run", MatrixBuffer_PT."Size Run");
                    ItemVariant_LT.SetRange("BET FN Size", Format(RecRefCurrentSize_PTR.Field(Index_L)));
                end;

                if ItemVariant_LT.FindFirst() then begin
                    PurchaseLine_LT.SetRange("Variant Code", ItemVariant_LT.Code);
                    PurchaseLine_LT.CalcSums("Direct Unit Cost");

                    if LotDetailLine_PT."Variant Code" = ItemVariant_LT.Code then begin
                        FieldRef_LFR := RecRefQuantity_LTR.Field(Index_L);
                        FieldRef_LFR.Value(LotDetailLine_PT.Quantity);

                        QtyperLot_L := LotDetailLine_PT.Quantity + MatrixBuffer_PT."Quantity Total";
                        FieldRef_LFR := RecRefQuantity_LTR.Field(MatrixBuffer_PT.FieldNo(MatrixBuffer_PT."Quantity Total"));
                        FieldRef_LFR.Value(Format(QtyperLot_L));

                        AmountPerLot_L := PurchaseLine_LT."Direct Unit Cost" * QtyperLot_L;
                        FieldRef_LFR := RecRefQuantity_LTR.Field(MatrixBuffer_PT.FieldNo(MatrixBuffer_PT."Amount Total"));
                        FieldRef_LFR.Value(Format(AmountPerLot_L));

                        HasChanged_L := true;
                    end;
                    // BEDAV THK 29.12.15...
                end else begin
                    Vendor_LT.Get(PurchaseHeader_GT."Buy-from Vendor No.");
                    if Vendor_LT."BET FN Purch Only Allowd Vrnts" then begin
                        FieldRef_LFR := RecRefQuantity_LTR.Field(Index_L);
                        FieldRef_LFR.Value(FashionSetup_LT."Symb. Invalid Variants Matrix");
                        HasChanged_L := true;
                    end;
                    // ...BEDAV THK 29.12.15
                end;
            end;

        if DefaultItemHasNoItemVariant(MatrixBuffer_PT."Item No.") then begin
            PurchaseLine_LT.CalcSums("BET FN Lot Quantity Base");
            if PurchaseLine_LT."BET FN Lot Quantity Base" <> 0 then begin
                FieldRef_LFR := RecRefQuantity_LTR.Field(MatrixBuffer_PT.FieldNo("Field 1"));
                FieldRef_LFR.Value(Format(PurchaseLine_LT."BET FN Lot Quantity Base"));
                HasChanged_L := true;
            end;
        end;

        RecRefQuantity_LTR.SetTable(MatrixBuffer_PT);
        if HasChanged_L then
            RecRefQuantity_LTR.Modify();
    end;

    local procedure GetNextLotCode(ItemNo_P: Code[20]; var MatrixBuffer_PT: Record "BET FN Matrix Buffer") LotCode_R: Code[10]
    var
        LotHeader_LT: Record "BET FN Lot Header";
    begin
        // BEDAV THK 29.12.15
        LotHeader_LT.Reset();
        LotHeader_LT.SetRange("Item No.", ItemNo_P);
        if LotHeader_LT.FindLast() then begin
            LotCode_R := IncStr(LotHeader_LT."Lot Code");
            while LotHeader_LT.Get(ItemNo_P, LotCode_R) do
                LotCode_R := IncStr(LotCode_R);
        end else
            LotCode_R := '001';  // BEDAV THK 14.04.16 statt '01'

        MatrixBuffer_PT.Reset();
        MatrixBuffer_PT.SetRange("Item No.", ItemNo_P);
        MatrixBuffer_PT.SetRange("Lot Code", LotCode_R);
        while not MatrixBuffer_PT.IsEmpty() do begin
            LotCode_R := IncStr(LotCode_R);
            MatrixBuffer_PT.SetRange("Lot Code", LotCode_R);
        end;

        MatrixBuffer_PT.Reset();
    end;

    [Scope('OnPrem')]
    procedure SetPurchaseHeader(PurchaseHeader_PT: Record "Purchase Header")
    begin
        // BEDAV THK 29.12.15
        PurchaseHeader_GT := PurchaseHeader_PT;
    end;

    local procedure SetColourEntryBuffer(var ColourEntryBuffer_PT: Record "BET FN Colour Entry Buffer"; ItemNo_P: Code[20]; ColourCode_P: Code[35]; ClearBuffer_P: Boolean)
    begin
        // BEDAV THK 29.12.15
        // BEDAV FD 29.04.16 ColourCode_P Code10 -> Code35
        if ClearBuffer_P then begin
            ColourEntryBuffer_PT.Reset();
            ColourEntryBuffer_PT.DeleteAll();
        end;

        if not ColourEntryBuffer_PT.Get(ItemNo_P, ColourCode_P) then begin
            ColourEntryBuffer_PT.Init();
            ColourEntryBuffer_PT."Item No." := ItemNo_P;
            ColourEntryBuffer_PT.Validate("Colour Code", ColourCode_P);
            ColourEntryBuffer_PT.Insert();
        end;
    end;

    [Scope('OnPrem')]
    procedure SetMatrixViewForNonEditable(var MatrixBuffer_PT: Record "BET FN Matrix Buffer"; RecRefCurrentSize_PTR: RecordRef)
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        CurrentMatrixBuffer_LT: Record "BET FN Matrix Buffer";
        RecRefQuantity_LTR: RecordRef;
        FieldRef_LFR: FieldRef;
        Index_L: Integer;
        HasChanged_L: Boolean;
    begin
        //BEDAV SF 04.03.16
        //Für nicht editierbare Felder in der Matrix ein Trennzeichen einfügen. Bessere Optik

        FashionSetup_LT.Get();
        if FashionSetup_LT."Matrix View for non editable" = '' then
            exit;

        if MatrixBuffer_PT."Line Type" <> MatrixBuffer_PT."Line Type"::Quantity then
            exit;

        CurrentMatrixBuffer_LT := MatrixBuffer_PT;

        RecRefQuantity_LTR.GetTable(MatrixBuffer_PT);
        //FN ROP 12.06.18...
        for Index_L := MatrixBuffer_PT.FieldNo("Field 1") to MatrixBuffer_PT.FieldNo("Field 40") do
            //statt:FOR Index_L := MatrixBuffer_PT.FieldNo("Field 1") TO MatrixBuffer_PT.FieldNo("Field 20") do begin
            // ...FN ROP 12.06.18
            if RecRefCurrentSize_PTR.FieldExist(Index_L) then begin
                if not CheckIfVariantExists(MatrixBuffer_PT, MatrixBuffer_PT, Index_L) then begin
                    FieldRef_LFR := RecRefQuantity_LTR.Field(Index_L);
                    FieldRef_LFR.Value(FashionSetup_LT."Matrix View for non editable");
                    HasChanged_L := true;
                end;
                MatrixBuffer_PT.Get(CurrentMatrixBuffer_LT."Entry No.");
            end;

        if HasChanged_L then
            RecRefQuantity_LTR.Modify();
    end;

    local procedure GetLocationFilter(LocationCode_P: Code[10]; var LocationFilter_P: Text)
    var
        Location_LT: Record Location;
        LocationGroup_LT: Record "BET FN Location Group";
    begin
        // beterna THK 07.07.17
        Clear(LocationFilter_P);
        Location_LT.Get(LocationCode_P);
        if Location_LT."BET FN Avail Loc Gr Sales Ord" <> '' then
            LocationFilter_P := LocationGroup_LT.GetLocationFilter(Location_LT."BET FN Avail Loc Gr Sales Ord", '')
        else
            LocationFilter_P := LocationCode_P;
    end;

    local procedure IsMultiShipmentDate(PurchaseLine_PT: Record "Purchase Line"; ExpReceiptDate_P: Date): Boolean
    var
        PurchaseLine_LT: Record "Purchase Line";
    begin
        // beterna DAN 05.09.17 erstellt

        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document Type", PurchaseLine_PT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseLine_PT."Document No.");
        PurchaseLine_LT.SetRange(Type, PurchaseLine_PT.Type);
        PurchaseLine_LT.SetRange("No.", PurchaseLine_PT."No.");
        PurchaseLine_LT.SetFilter("Expected Receipt Date", '<>%1', ExpReceiptDate_P);
        exit(not PurchaseLine_LT.IsEmpty());
    end;

    local procedure GetShipmentDates(PurchaseLine_PT: Record "Purchase Line"; var DateBuffer_PTT: Record Date)
    var
        PurchaseLine_LT: Record "Purchase Line";
    begin
        // beterna DAN 05.09.17 erstellt

        if not DateBuffer_PTT.IsTemporary() then
            exit;

        DateBuffer_PTT.Reset();
        DateBuffer_PTT.DeleteAll();

        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetRange("Document Type", PurchaseLine_PT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseLine_PT."Document No.");
        PurchaseLine_LT.SetRange(Type, PurchaseLine_PT.Type);
        PurchaseLine_LT.SetRange("No.", PurchaseLine_PT."No.");
        PurchaseLine_LT.SetFilter("Expected Receipt Date", '<>%1', 0D);
        if PurchaseLine_LT.FindSet(false, false) then
            repeat
                if not DateBuffer_PTT.Get(DateBuffer_PTT."Period Type"::Date, PurchaseLine_LT."Expected Receipt Date") then begin
                    DateBuffer_PTT.Init();
                    DateBuffer_PTT."Period Type" := DateBuffer_PTT."Period Type"::Date;
                    DateBuffer_PTT."Period Start" := PurchaseLine_LT."Expected Receipt Date";
                    DateBuffer_PTT.Insert();
                end;
            until PurchaseLine_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure FillPrintContainerFromT36_FN(SalesHeader_PT: Record "Sales Header"; var PrintMatrixContainer_PT: Record "BET FN Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "BET FN Print Matrix Cntr Ent"; QuantityType_P: Option Quantity,"Outstanding Quantity"; PrintAllSizes_P: Boolean; CompressSizes_P: Boolean; PrintReferenceSize_P: Boolean)
    var
        PrintMatrixContainerBuffer_LT: Record "BET FN Print Matrix Container";
        TempSalesLine_LTT: Record "Sales Line" temporary;
        TempVATAmountLine_LTT: Record "VAT Amount Line" temporary;
        SalesPost_LC: Codeunit "Sales-Post";
        RecRef_LTR: RecordRef;
        NextEntryNo_L: Integer;
        QuantityBuffer_L: Decimal;
        CreateNewLine_L: Boolean;
        MoreLines_L: Boolean;
        CountryCode_L: Code[10];
    begin
        PrintMatrixContainer_PT.Reset();
        if PrintMatrixContainer_PT.FindLast() then
            NextEntryNo_L := PrintMatrixContainer_PT."Entry No.";

        //PrintContainerCompSetup_LT.GET;

        // FN TB 26.05.14 ...
        Clear(TempSalesLine_LTT);
        Clear(SalesPost_LC);
        TempVATAmountLine_LTT.DeleteAll();
        TempSalesLine_LTT.DeleteAll();
        SalesPost_LC.GetSalesLines(SalesHeader_PT, TempSalesLine_LTT, 0);
        TempSalesLine_LTT.CalcVATAmountLines(0, SalesHeader_PT, TempSalesLine_LTT, TempVATAmountLine_LTT);
        TempSalesLine_LTT.UpdateVATOnLines(0, SalesHeader_PT, TempSalesLine_LTT, TempVATAmountLine_LTT);
        // ... FN TB 26.05.14

        // FN TB 28.05.14 ...
        MoreLines_L := TempSalesLine_LTT.Find('+');
        while MoreLines_L and (TempSalesLine_LTT."No." = '') and (TempSalesLine_LTT.Description = '') and
              (TempSalesLine_LTT."Description 2" = '') and (TempSalesLine_LTT.Quantity = 0) and (TempSalesLine_LTT.Amount = 0)
        do
            MoreLines_L := TempSalesLine_LTT.Next(-1) <> 0;
        TempSalesLine_LTT.SetRange("Line No.", 0, TempSalesLine_LTT."Line No.");
        // ... FN TB 28.05.14

        if QuantityType_P = QuantityType_P::"Outstanding Quantity" then
            TempSalesLine_LTT.SetFilter("Outstanding Quantity", '<>%1', 0);

        //FN ROP 29.06.18...
        RecRef_LTR.GetTable(SalesHeader_PT);
        CountryCode_L := GetCountryForSizeTranslation_FN(RecRef_LTR);
        // ...FN ROP 29.06.18

        if TempSalesLine_LTT.Find('-') then
            repeat
                // FN TB 22.05.14 ...
                if TempSalesLine_LTT.Type = TempSalesLine_LTT.Type::Item then begin
                    // bestehende Zeilen nach Aggregierungskriterien filtern (mindestens alle Felder die in Bericht ausgegeben werden, außer Größen und Mengen)
                    PrintMatrixContainer_PT.Reset();
                    PrintMatrixContainer_PT.SetRange("Document Type", TempSalesLine_LTT."Document Type");
                    PrintMatrixContainer_PT.SetRange("Document No.", TempSalesLine_LTT."Document No.");
                    PrintMatrixContainer_PT.SetRange(Type, TempSalesLine_LTT.Type);
                    PrintMatrixContainer_PT.SetRange("No.", TempSalesLine_LTT."No.");
                    //PrintMatrixContainer_PT.SetRange(Description,TempSalesLine_LTT.Description); hängt von No. ab, deshalb unnötig
                    PrintMatrixContainer_PT.SetRange(Colour, TempSalesLine_LTT."BET FN Colour");
                    PrintMatrixContainer_PT.SetRange("Size Run", TempSalesLine_LTT."BET FN Size Run");
                    PrintMatrixContainer_PT.SetRange("Date 1", TempSalesLine_LTT."Shipment Date");
                    //PrintMatrixContainer_PT.SetRange("Date 2",TempSalesLine_LTT."Latest Shipment Date");
                    PrintMatrixContainer_PT.SetRange(Price, TempSalesLine_LTT."Unit Price");
                    PrintMatrixContainer_PT.SetRange("Line Discount %", TempSalesLine_LTT."Line Discount %");
                    PrintMatrixContainer_PT.SetRange("Location Code", TempSalesLine_LTT."Location Code");
                    PrintMatrixContainer_PT.SetRange("VAT Calculation Type", TempSalesLine_LTT."VAT Calculation Type");
                    PrintMatrixContainer_PT.SetRange("VAT Identifier", TempSalesLine_LTT."VAT Identifier");
                    //PrintMatrixContainer_PT.SetRange("Allow Invoice Disc.",TempSalesLine_LTT."Allow Invoice Disc.");
                    //PrintMatrixContainer_PT.SetRange("Lot Code",TempSalesLine_LTT."Lot Code");
                    //PrintMatrixContainer_PT.SetRange("Lot Quantity",TempSalesLine_LTT."Lot Quantity");
                    if PrintMatrixContainer_PT.FindFirst() then
                        CreateNewLine_L := false
                    else
                        CreateNewLine_L := true;
                end else
                    CreateNewLine_L := true;

                if CreateNewLine_L then begin
                    // neue Zeile anlegen
                    Clear(PrintMatrixContainerBuffer_LT);
                    PrintMatrixContainerBuffer_LT."Document Type" := TempSalesLine_LTT."Document Type";
                    PrintMatrixContainerBuffer_LT."Document No." := TempSalesLine_LTT."Document No.";
                    PrintMatrixContainerBuffer_LT.Type := TempSalesLine_LTT.Type;
                    PrintMatrixContainerBuffer_LT."No." := TempSalesLine_LTT."No.";
                    PrintMatrixContainerBuffer_LT.Colour := TempSalesLine_LTT."BET FN Colour";
                    PrintMatrixContainerBuffer_LT."Statistic Colour Code" := TempSalesLine_LTT."BET FN Statistic Colour Code";  // BEDAV USC 16.10.15
                    PrintMatrixContainerBuffer_LT."Size Run" := TempSalesLine_LTT."BET FN Size Run";
                    PrintMatrixContainerBuffer_LT."Date 1" := TempSalesLine_LTT."Shipment Date";
                    PrintMatrixContainerBuffer_LT.Price := TempSalesLine_LTT."Unit Price";
                    PrintMatrixContainerBuffer_LT."Line Discount %" := TempSalesLine_LTT."Line Discount %";
                    PrintMatrixContainerBuffer_LT."Location Code" := TempSalesLine_LTT."Location Code";
                    PrintMatrixContainerBuffer_LT.Description := TempSalesLine_LTT.Description;
                    PrintMatrixContainerBuffer_LT."Description 2" := TempSalesLine_LTT."Description 2";
                    PrintMatrixContainerBuffer_LT."Date 2" := TempSalesLine_LTT."BET FN Latest Shipment Date";
                    PrintMatrixContainerBuffer_LT."Unit of Measure" := TempSalesLine_LTT."Unit of Measure";
                    PrintMatrixContainerBuffer_LT."Suggested Retail Price" := TempSalesLine_LTT."BET FN Suggested Retail Price";
                    PrintMatrixContainerBuffer_LT."Allow Invoice Disc." := TempSalesLine_LTT."Allow Invoice Disc.";
                    PrintMatrixContainerBuffer_LT."Lot Code" := TempSalesLine_LTT."BET FN Lot Code";
                    PrintMatrixContainerBuffer_LT."Lot Quantity" := TempSalesLine_LTT."BET FN Lot Quantity";
                    PrintMatrixContainerBuffer_LT."VAT Calculation Type" := TempSalesLine_LTT."VAT Calculation Type";
                    PrintMatrixContainerBuffer_LT."VAT Identifier" := TempSalesLine_LTT."VAT Identifier";
                    PrintMatrixContainerBuffer_LT."Colour Description" := TempSalesLine_LTT."BET FN Colour Description";
                    PrintMatrixContainerBuffer_LT."No. 2" := TempSalesLine_LTT."BET FN No 2";
                    PrintMatrixContainerBuffer_LT."Source Table" := Database::"Sales Line";//FN ROP 14.06.18
                    PrintMatrixContainerBuffer_LT."Country/Region Ref.Size Code" := CountryCode_L;//FN ROP 29.06.18

                    NextEntryNo_L += 10000;
                    CreatePrintContainerLine_FN(PrintMatrixContainer_PT
                                                , NextEntryNo_L
                                                , PrintMatrixContainerBuffer_LT
                                                , PrintAllSizes_P
                                                , CompressSizes_P //FN ROP 14.06.18
                                                , QuantityType_P  //FN ROP 15.06.18
                                                , PrintReferenceSize_P//FN ROP 29.06.18
                                              );
                end;

                CreatePrintContainerEntryLine_FN(PrintMatrixContainer_PT
                                                , PrintMatrixContainerEntry_PT
                                                , TempSalesLine_LTT."Document Type"
                                                , TempSalesLine_LTT."Document No."
                                                , TempSalesLine_LTT."Line No."
                                                );

                // Menge eintragen
                QuantityBuffer_L := 0;
                case QuantityType_P of
                    QuantityType_P::Quantity:
                        if PrintMatrixContainer_PT."Lot Code" = '' then
                            QuantityBuffer_L := TempSalesLine_LTT.Quantity
                        else
                            QuantityBuffer_L := TempSalesLine_LTT."BET FN Lot Quantity Base";
                    QuantityType_P::"Outstanding Quantity":
                        QuantityBuffer_L := TempSalesLine_LTT."Outstanding Quantity";
                end;

                PrintMatrixContainer_PT.Get(PrintMatrixContainer_PT."Entry No.");
                if PrintMatrixContainer_PT.Type = PrintMatrixContainer_PT.Type::Item then
                    AddQuantity_FN(PrintMatrixContainer_PT, TempSalesLine_LTT."BET FN Size", QuantityBuffer_L)
                else begin
                    PrintMatrixContainer_PT."Quantity 1" := QuantityBuffer_L;
                    PrintMatrixContainer_PT.Sum := QuantityBuffer_L;
                end;

                // Beträge erhöhen
                // FN TB 13.06.14 ...
                PrintMatrixContainer_PT."Amount incl. VAT" += TempSalesLine_LTT."Amount Including VAT";
                PrintMatrixContainer_PT."Inv. Discount Amount" += TempSalesLine_LTT."Inv. Discount Amount";
                PrintMatrixContainer_PT.Amount += TempSalesLine_LTT.Amount;
                PrintMatrixContainer_PT."Line Amount" += TempSalesLine_LTT."Line Amount";
                // ... FN TB 13.06.14

                PrintMatrixContainer_PT.Modify();
            // ... FN TB 22.05.14
            until TempSalesLine_LTT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure FillPrintContainerFromT36RetOr_FN(SalesHeader_PT: Record "Sales Header"; var PrintMatrixContainer_PT: Record "BET FN Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "BET FN Print Matrix Cntr Ent"; PrintAllSizes_P: Boolean; CompressSizes_P: Boolean)
    var
        PrintMatrixContainerBuffer_LT: Record "BET FN Print Matrix Container";
        TempSalesLine_LTT: Record "Sales Line" temporary;
        TempVATAmountLine_LTT: Record "VAT Amount Line" temporary;
        SalesPost_LC: Codeunit "Sales-Post";
        QuantityType_L: Option Quantity,"Outstanding Quantity";
        NextEntryNo_L: Integer;
        QuantityBuffer_L: Decimal;
        CreateNewLine_L: Boolean;
        MoreLines_L: Boolean;
    begin
        PrintMatrixContainer_PT.Reset();
        if PrintMatrixContainer_PT.FindLast() then
            NextEntryNo_L := PrintMatrixContainer_PT."Entry No.";

        //PrintContainerCompSetup_LT.GET;

        Clear(TempSalesLine_LTT);
        Clear(SalesPost_LC);
        TempVATAmountLine_LTT.DeleteAll();
        TempSalesLine_LTT.DeleteAll();
        SalesPost_LC.GetSalesLines(SalesHeader_PT, TempSalesLine_LTT, 0);
        TempSalesLine_LTT.CalcVATAmountLines(0, SalesHeader_PT, TempSalesLine_LTT, TempVATAmountLine_LTT);
        TempSalesLine_LTT.UpdateVATOnLines(0, SalesHeader_PT, TempSalesLine_LTT, TempVATAmountLine_LTT);

        MoreLines_L := TempSalesLine_LTT.Find('+');
        while MoreLines_L and (TempSalesLine_LTT."No." = '') and (TempSalesLine_LTT.Description = '') and
              (TempSalesLine_LTT."Description 2" = '') and (TempSalesLine_LTT.Quantity = 0) and (TempSalesLine_LTT.Amount = 0)
        do
            MoreLines_L := TempSalesLine_LTT.Next(-1) <> 0;
        TempSalesLine_LTT.SetRange("Line No.", 0, TempSalesLine_LTT."Line No.");

        if TempSalesLine_LTT.Find('-') then
            repeat
                if TempSalesLine_LTT.Type = TempSalesLine_LTT.Type::Item then begin
                    // bestehende Zeilen nach Aggregierungskriterien filtern (mindestens alle Felder die in Bericht ausgegeben werden, außer Größen und Mengen)
                    PrintMatrixContainer_PT.Reset();
                    PrintMatrixContainer_PT.SetRange("Document Type", TempSalesLine_LTT."Document Type");
                    PrintMatrixContainer_PT.SetRange("Document No.", TempSalesLine_LTT."Document No.");
                    PrintMatrixContainer_PT.SetRange(Type, TempSalesLine_LTT.Type);

                    PrintMatrixContainer_PT.SetRange("Allow Invoice Disc.", TempSalesLine_LTT."Allow Invoice Disc.");
                    PrintMatrixContainer_PT.SetRange("No.", TempSalesLine_LTT."No.");
                    PrintMatrixContainer_PT.SetRange(Colour, TempSalesLine_LTT."BET FN Colour");
                    PrintMatrixContainer_PT.SetRange("Size Run", TempSalesLine_LTT."BET FN Size Run");
                    PrintMatrixContainer_PT.SetRange(Price, TempSalesLine_LTT."Unit Price");
                    PrintMatrixContainer_PT.SetRange("Line Discount %", TempSalesLine_LTT."Line Discount %");
                    PrintMatrixContainer_PT.SetRange("Location Code", TempSalesLine_LTT."Location Code");
                    PrintMatrixContainer_PT.SetRange("Reason Code", TempSalesLine_LTT."Return Reason Code");

                    if PrintMatrixContainer_PT.FindFirst() then
                        CreateNewLine_L := false
                    else
                        CreateNewLine_L := true;
                end else
                    CreateNewLine_L := true;

                if CreateNewLine_L then begin
                    // neue Zeile anlegen
                    Clear(PrintMatrixContainerBuffer_LT);
                    PrintMatrixContainerBuffer_LT."Document Type" := TempSalesLine_LTT."Document Type";
                    PrintMatrixContainerBuffer_LT."Document No." := TempSalesLine_LTT."Document No.";
                    PrintMatrixContainerBuffer_LT.Type := TempSalesLine_LTT.Type;

                    PrintMatrixContainerBuffer_LT."Allow Invoice Disc." := TempSalesLine_LTT."Allow Invoice Disc.";

                    PrintMatrixContainerBuffer_LT."No." := TempSalesLine_LTT."No.";
                    PrintMatrixContainerBuffer_LT.Colour := TempSalesLine_LTT."BET FN Colour";
                    PrintMatrixContainerBuffer_LT."Statistic Colour Code" := TempSalesLine_LTT."BET FN Statistic Colour Code";  // BEDAV USC 16.10.15
                    PrintMatrixContainerBuffer_LT."Size Run" := TempSalesLine_LTT."BET FN Size Run";
                    PrintMatrixContainerBuffer_LT.Price := TempSalesLine_LTT."Unit Price";
                    PrintMatrixContainerBuffer_LT."Line Discount %" := TempSalesLine_LTT."Line Discount %";
                    PrintMatrixContainerBuffer_LT."Location Code" := TempSalesLine_LTT."Location Code";
                    PrintMatrixContainerBuffer_LT.Description := TempSalesLine_LTT.Description;
                    PrintMatrixContainerBuffer_LT."Reason Code" := TempSalesLine_LTT."Return Reason Code";
                    PrintMatrixContainerBuffer_LT."Unit of Measure" := TempSalesLine_LTT."Unit of Measure";
                    PrintMatrixContainerBuffer_LT."Colour Description" := TempSalesLine_LTT."BET FN Colour Description";
                    PrintMatrixContainerBuffer_LT."No. 2" := TempSalesLine_LTT."BET FN No 2";
                    PrintMatrixContainerBuffer_LT."Source Table" := Database::"Sales Line";//FN ROP 14.06.18

                    NextEntryNo_L += 10000;
                    CreatePrintContainerLine_FN(PrintMatrixContainer_PT
                                               , NextEntryNo_L
                                               , PrintMatrixContainerBuffer_LT
                                               , PrintAllSizes_P
                                               , CompressSizes_P           //FN ROP 14.06.18
                                               , QuantityType_L::Quantity  //FN ROP 15.06.18
                                               , false
                                             );

                end;

                CreatePrintContainerEntryLine_FN(PrintMatrixContainer_PT
                                                , PrintMatrixContainerEntry_PT
                                                , TempSalesLine_LTT."Document Type"
                                                , TempSalesLine_LTT."Document No."
                                                , TempSalesLine_LTT."Line No."
                                                );

                // Menge eintragen
                QuantityBuffer_L := TempSalesLine_LTT.Quantity;

                PrintMatrixContainer_PT.Get(PrintMatrixContainer_PT."Entry No.");
                if PrintMatrixContainer_PT.Type = PrintMatrixContainer_PT.Type::Item then
                    AddQuantity_FN(PrintMatrixContainer_PT, TempSalesLine_LTT."BET FN Size", QuantityBuffer_L)
                else begin
                    PrintMatrixContainer_PT."Quantity 1" := QuantityBuffer_L;
                    PrintMatrixContainer_PT.Sum := QuantityBuffer_L;
                end;

                // Beträge erhöhen
                PrintMatrixContainer_PT."Amount incl. VAT" += TempSalesLine_LTT."Amount Including VAT";
                PrintMatrixContainer_PT."Inv. Discount Amount" += TempSalesLine_LTT."Inv. Discount Amount";
                PrintMatrixContainer_PT.Amount += TempSalesLine_LTT.Amount;
                PrintMatrixContainer_PT."Line Amount" += TempSalesLine_LTT."Line Amount";

                PrintMatrixContainer_PT.Modify();
            until TempSalesLine_LTT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure FillPrintContainerFromT110_FN(SalesShipmentHeader_PT: Record "Sales Shipment Header"; var PrintMatrixContainer_PT: Record "BET FN Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "BET FN Print Matrix Cntr Ent"; PrintAllSizes_P: Boolean; CompressSizes_P: Boolean)
    var
        SalesShipmentLine_LT: Record "Sales Shipment Line";
        PrintMatrixContainerBuffer_LT: Record "BET FN Print Matrix Container";
        QuantityType_L: Option Quantity,"Outstanding Quantity";
        NextEntryNo_L: Integer;
        QuantityBuffer_L: Decimal;
        CreateNewLine_L: Boolean;
        MoreLines_L: Boolean;
    begin
        PrintMatrixContainer_PT.Reset();
        if PrintMatrixContainer_PT.FindLast() then
            NextEntryNo_L := PrintMatrixContainer_PT."Entry No.";

        //PrintContainerCompSetup_LT.GET;

        SalesShipmentLine_LT.Reset();
        SalesShipmentLine_LT.SetRange("Document No.", SalesShipmentHeader_PT."No.");

        // FN TB 10.06.14 ...
        MoreLines_L := SalesShipmentLine_LT.Find('+');
        while MoreLines_L and (SalesShipmentLine_LT."No." = '') and (SalesShipmentLine_LT.Description = '') and
              (SalesShipmentLine_LT."Description 2" = '') and (SalesShipmentLine_LT.Quantity = 0)
        do
            MoreLines_L := SalesShipmentLine_LT.Next(-1) <> 0;
        SalesShipmentLine_LT.SetRange("Line No.", 0, SalesShipmentLine_LT."Line No.");
        // ... FN TB 10.06.14

        if SalesShipmentLine_LT.Find('-') then
            repeat
                // FN TB 10.06.14 ...
                if SalesShipmentLine_LT.Type = SalesShipmentLine_LT.Type::Item then begin
                    // bestehende Zeilen nach Aggregierungskriterien filtern (mindestens alle Felder die in Bericht ausgegeben werden, außer Größen und Mengen)
                    PrintMatrixContainer_PT.Reset();
                    PrintMatrixContainer_PT.SetRange("Document Type", PrintMatrixContainer_PT."Document Type"::Shipment);
                    PrintMatrixContainer_PT.SetRange("Document No.", SalesShipmentHeader_PT."No.");
                    PrintMatrixContainer_PT.SetRange(Type, SalesShipmentLine_LT.Type);
                    PrintMatrixContainer_PT.SetRange("Allow Invoice Disc.", SalesShipmentLine_LT."Allow Invoice Disc.");
                    PrintMatrixContainer_PT.SetRange("No.", SalesShipmentLine_LT."No.");
                    PrintMatrixContainer_PT.SetRange(Colour, SalesShipmentLine_LT."BET FN Colour");
                    PrintMatrixContainer_PT.SetRange("Size Run", SalesShipmentLine_LT."BET FN Size Run");
                    PrintMatrixContainer_PT.SetRange("Date 1", SalesShipmentLine_LT."Posting Date");
                    PrintMatrixContainer_PT.SetRange("Location Code", SalesShipmentLine_LT."Location Code");
                    PrintMatrixContainer_PT.SetRange(Price, SalesShipmentLine_LT."Unit Price");
                    PrintMatrixContainer_PT.SetRange("Line Discount %", SalesShipmentLine_LT."Line Discount %");
                    PrintMatrixContainer_PT.SetRange("Suggested Retail Price", SalesShipmentLine_LT."BET FN Suggested Retail Price");

                    if PrintMatrixContainer_PT.FindFirst() then
                        CreateNewLine_L := false
                    else
                        CreateNewLine_L := true;
                end else
                    CreateNewLine_L := true;  //beterna LS 25.06.2018 TRUE statt FALSE

                if CreateNewLine_L then begin
                    // neue Zeile anlegen
                    Clear(PrintMatrixContainerBuffer_LT);
                    PrintMatrixContainerBuffer_LT."Document Type" := PrintMatrixContainerBuffer_LT."Document Type"::Shipment;
                    PrintMatrixContainerBuffer_LT."Document No." := SalesShipmentLine_LT."Document No.";
                    PrintMatrixContainerBuffer_LT.Type := SalesShipmentLine_LT.Type;
                    PrintMatrixContainerBuffer_LT."Allow Invoice Disc." := SalesShipmentLine_LT."Allow Invoice Disc.";
                    PrintMatrixContainerBuffer_LT."No." := SalesShipmentLine_LT."No.";
                    PrintMatrixContainerBuffer_LT.Colour := SalesShipmentLine_LT."BET FN Colour";
                    PrintMatrixContainerBuffer_LT."Statistic Colour Code" := SalesShipmentLine_LT."BET FN Statistic Colour Code";  // BEDAV USC 16.10.15
                    PrintMatrixContainerBuffer_LT."Size Run" := SalesShipmentLine_LT."BET FN Size Run";
                    PrintMatrixContainerBuffer_LT."Date 1" := SalesShipmentLine_LT."Posting Date";
                    PrintMatrixContainerBuffer_LT."Location Code" := SalesShipmentLine_LT."Location Code";
                    PrintMatrixContainerBuffer_LT.Description := SalesShipmentLine_LT.Description;
                    PrintMatrixContainerBuffer_LT.Price := SalesShipmentLine_LT."Unit Price";
                    PrintMatrixContainerBuffer_LT."Line Discount %" := SalesShipmentLine_LT."Line Discount %";
                    PrintMatrixContainerBuffer_LT."Unit of Measure" := SalesShipmentLine_LT."Unit of Measure";
                    PrintMatrixContainerBuffer_LT."Suggested Retail Price" := SalesShipmentLine_LT."BET FN Suggested Retail Price";
                    PrintMatrixContainerBuffer_LT."Colour Description" := SalesShipmentLine_LT."BET FN Colour Description";
                    PrintMatrixContainerBuffer_LT."No. 2" := SalesShipmentLine_LT."BET FN No 2";
                    PrintMatrixContainerBuffer_LT."Source Table" := Database::"Sales Shipment Line";//FN ROP 14.06.18

                    NextEntryNo_L += 10000;
                    CreatePrintContainerLine_FN(PrintMatrixContainer_PT
                                               , NextEntryNo_L
                                               , PrintMatrixContainerBuffer_LT
                                               , PrintAllSizes_P
                                               , CompressSizes_P           //FN ROP 14.06.18
                                               , QuantityType_L::Quantity  //FN ROP 14.06.18
                                               , false
                                             );
                end;

                CreatePrintContainerEntryLine_FN(PrintMatrixContainer_PT
                                                , PrintMatrixContainerEntry_PT
                                                , PrintMatrixContainerEntry_PT."Document Type"::Invoice
                                                , SalesShipmentLine_LT."Document No."
                                                , SalesShipmentLine_LT."Line No."
                                              );

                // Menge eintragen
                QuantityBuffer_L := SalesShipmentLine_LT.Quantity;

                PrintMatrixContainer_PT.Get(PrintMatrixContainer_PT."Entry No.");
                if PrintMatrixContainer_PT.Type = PrintMatrixContainer_PT.Type::Item then
                    AddQuantity_FN(PrintMatrixContainer_PT, SalesShipmentLine_LT."BET FN Size", QuantityBuffer_L)
                else begin
                    PrintMatrixContainer_PT."Quantity 1" := QuantityBuffer_L;
                    PrintMatrixContainer_PT.Sum := QuantityBuffer_L;
                end;
                PrintMatrixContainer_PT.Modify();
            // ... FN TB 10.06.14
            until SalesShipmentLine_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure FillPrintContainerFromT112_FN(SalesInvoiceHeader_PT: Record "Sales Invoice Header"; var PrintMatrixContainer_PT: Record "BET FN Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "BET FN Print Matrix Cntr Ent"; var TariffnoBuffer_PT: Record "BET FN Print Matrix Container"; PrintAllSizes_P: Boolean; CompressSizes_P: Boolean; PrintReferenceSize_P: Boolean)
    var
        SalesInvoiceLine_LT: Record "Sales Invoice Line";
        PrintMatrixContainerBuffer_LT: Record "BET FN Print Matrix Container";
        RecRef_LTR: RecordRef;
        NextEntryNo_L: Integer;
        QuantityBuffer_L: Decimal;
        MoreLines_L: Boolean;
        CreateNewLine_L: Boolean;
        QuantityType_L: Option Quantity,"Outstanding Quantity";
        CountryCode_L: Code[10];
    begin
        PrintMatrixContainer_PT.Reset();
        if PrintMatrixContainer_PT.FindLast() then
            NextEntryNo_L := PrintMatrixContainer_PT."Entry No.";

        //PrintContainerCompSetup_LT.GET;

        SalesInvoiceLine_LT.Reset();
        SalesInvoiceLine_LT.SetRange("Document No.", SalesInvoiceHeader_PT."No.");

        // FN TB 28.05.14 ...
        MoreLines_L := SalesInvoiceLine_LT.Find('+');
        while MoreLines_L and (SalesInvoiceLine_LT."No." = '') and (SalesInvoiceLine_LT.Description = '') and
              (SalesInvoiceLine_LT."Description 2" = '') and (SalesInvoiceLine_LT.Quantity = 0) and (SalesInvoiceLine_LT.Amount = 0)
        do
            MoreLines_L := SalesInvoiceLine_LT.Next(-1) <> 0;
        SalesInvoiceLine_LT.SetRange("Line No.", 0, SalesInvoiceLine_LT."Line No.");
        // ... FN TB 28.05.14

        RecRef_LTR.GetTable(SalesInvoiceHeader_PT);
        CountryCode_L := GetCountryForSizeTranslation_FN(RecRef_LTR);

        if SalesInvoiceLine_LT.Find('-') then
            repeat
                // FN TB 28.05.14 ...
                if SalesInvoiceLine_LT.Type = SalesInvoiceLine_LT.Type::Item then begin
                    // bestehende Zeilen nach Aggregierungskriterien filtern (mindestens alle Felder die in Bericht ausgegeben werden, außer Größen und Mengen)
                    PrintMatrixContainer_PT.Reset();
                    PrintMatrixContainer_PT.SetRange("Document Type", PrintMatrixContainer_PT."Document Type"::Invoice);
                    PrintMatrixContainer_PT.SetRange("Document No.", SalesInvoiceLine_LT."Document No.");
                    PrintMatrixContainer_PT.SetRange(Type, SalesInvoiceLine_LT.Type);
                    PrintMatrixContainer_PT.SetRange("No.", SalesInvoiceLine_LT."No.");
                    //PrintMatrixContainer_PT.SetRange(Description,SalesInvoiceLine_LT.Description); hängt von No. ab, deshalb unnötig
                    PrintMatrixContainer_PT.SetRange(Colour, SalesInvoiceLine_LT."BET FN Colour");
                    PrintMatrixContainer_PT.SetRange("Size Run", SalesInvoiceLine_LT."BET FN Size Run");
                    //PrintMatrixContainer_PT.SetRange("Date 1",SalesInvoiceLine_LT."Shipment Date"); bei Sammelrechnungen nicht nutzbar
                    //PrintMatrixContainer_PT.SetRange("Date 2",SalesInvoiceLine_LT."Latest Shipment Date");
                    PrintMatrixContainer_PT.SetRange(Price, SalesInvoiceLine_LT."Unit Price");
                    PrintMatrixContainer_PT.SetRange("Line Discount %", SalesInvoiceLine_LT."Line Discount %");
                    PrintMatrixContainer_PT.SetRange("Location Code", SalesInvoiceLine_LT."Location Code");
                    PrintMatrixContainer_PT.SetRange("Shipment No.", SalesInvoiceLine_LT."Shipment No."); // wenn leer, dann mehrere/keine Lieferzeilen
                    PrintMatrixContainer_PT.SetRange("Order No.", SalesInvoiceLine_LT."Order No.");
                    PrintMatrixContainer_PT.SetRange("VAT Calculation Type", SalesInvoiceLine_LT."VAT Calculation Type");
                    PrintMatrixContainer_PT.SetRange("VAT Identifier", SalesInvoiceLine_LT."VAT Identifier");
                    //PrintMatrixContainer_PT.SetRange("Allow Invoice Disc.",SalesInvoiceLine_LT."Allow Invoice Disc.");
                    // Erstmal keine Verwendung von Lots (wie früher)
                    //PrintMatrixContainer_PT.SetRange("Lot Code",SalesInvoiceLine_LT."Lot Code");
                    //PrintMatrixContainer_PT.SetRange("Lot Quantity",SalesInvoiceLine_LT."Lot Quantity");
                    if PrintMatrixContainer_PT.FindFirst() then
                        CreateNewLine_L := false
                    else
                        CreateNewLine_L := true;
                end else
                    CreateNewLine_L := true;

                if CreateNewLine_L then begin
                    // neue Zeile anlegen
                    Clear(PrintMatrixContainerBuffer_LT);
                    PrintMatrixContainerBuffer_LT."Document Type" := PrintMatrixContainerBuffer_LT."Document Type"::Invoice;
                    PrintMatrixContainerBuffer_LT."Document No." := SalesInvoiceLine_LT."Document No.";
                    PrintMatrixContainerBuffer_LT.Type := SalesInvoiceLine_LT.Type;
                    PrintMatrixContainerBuffer_LT."No." := SalesInvoiceLine_LT."No.";
                    PrintMatrixContainerBuffer_LT.Colour := SalesInvoiceLine_LT."BET FN Colour";
                    PrintMatrixContainerBuffer_LT."Statistic Colour Code" := SalesInvoiceLine_LT."BET FN Statistic Colour Code";  // BEDAV USC 16.10.15
                    PrintMatrixContainerBuffer_LT."Size Run" := SalesInvoiceLine_LT."BET FN Size Run";
                    PrintMatrixContainerBuffer_LT."Date 1" := SalesInvoiceLine_LT."Shipment Date";
                    PrintMatrixContainerBuffer_LT.Price := SalesInvoiceLine_LT."Unit Price";
                    PrintMatrixContainerBuffer_LT."Line Discount %" := SalesInvoiceLine_LT."Line Discount %";
                    PrintMatrixContainerBuffer_LT."Location Code" := SalesInvoiceLine_LT."Location Code";
                    PrintMatrixContainerBuffer_LT.Description := SalesInvoiceLine_LT.Description;
                    PrintMatrixContainerBuffer_LT."Description 2" := SalesInvoiceLine_LT."Description 2";
                    PrintMatrixContainerBuffer_LT."Shipment No." := SalesInvoiceLine_LT."Shipment No.";
                    PrintMatrixContainerBuffer_LT."Date 2" := SalesInvoiceLine_LT."BET FN Latest Shipment Date";
                    PrintMatrixContainerBuffer_LT."Order No." := SalesInvoiceLine_LT."Order No.";
                    PrintMatrixContainerBuffer_LT."Unit of Measure" := SalesInvoiceLine_LT."Unit of Measure";
                    PrintMatrixContainerBuffer_LT."Suggested Retail Price" := SalesInvoiceLine_LT."BET FN Suggested Retail Price";
                    PrintMatrixContainerBuffer_LT."Allow Invoice Disc." := SalesInvoiceLine_LT."Allow Invoice Disc.";
                    // Erstmal keine Verwendung von Lots (wie früher)
                    //PrintMatrixContainerBuffer_LT."Lot Code" := SalesInvoiceLine_LT."Lot Code";
                    //PrintMatrixContainerBuffer_LT."Lot Quantity" := SalesInvoiceLine_LT."Lot Quantity";
                    PrintMatrixContainerBuffer_LT."VAT Calculation Type" := SalesInvoiceLine_LT."VAT Calculation Type";
                    PrintMatrixContainerBuffer_LT."VAT Identifier" := SalesInvoiceLine_LT."VAT Identifier";
                    PrintMatrixContainerBuffer_LT."Colour Description" := SalesInvoiceLine_LT."BET FN Colour Description";
                    PrintMatrixContainerBuffer_LT."No. 2" := SalesInvoiceLine_LT."BET FN No 2";
                    PrintMatrixContainerBuffer_LT."Source Table" := Database::"Sales Invoice Line";//FN ROP 14.06.18
                    PrintMatrixContainerBuffer_LT."Country/Region Ref.Size Code" := CountryCode_L;//FN ROP 29.06.18

                    NextEntryNo_L += 10000;
                    CreatePrintContainerLine_FN(PrintMatrixContainer_PT
                                               , NextEntryNo_L
                                               , PrintMatrixContainerBuffer_LT
                                               , PrintAllSizes_P
                                               , CompressSizes_P           // FN ROP 14.06.18
                                               , QuantityType_L::Quantity  // FN ROP 14.06.18
                                               , PrintReferenceSize_P      // FN ROP 29.06.18
                                             );
                end;

                CreatePrintContainerEntryLine_FN(PrintMatrixContainer_PT
                                                , PrintMatrixContainerEntry_PT
                                                , PrintMatrixContainerBuffer_LT."Document Type"::Invoice
                                                , SalesInvoiceLine_LT."Document No."
                                                , SalesInvoiceLine_LT."Line No."
                                              );

                // Menge eintragen
                QuantityBuffer_L := SalesInvoiceLine_LT.Quantity;

                PrintMatrixContainer_PT.Get(PrintMatrixContainer_PT."Entry No.");
                if PrintMatrixContainer_PT.Type = PrintMatrixContainer_PT.Type::Item then
                    AddQuantity_FN(PrintMatrixContainer_PT, SalesInvoiceLine_LT."BET FN Size", QuantityBuffer_L)
                else begin
                    PrintMatrixContainer_PT."Quantity 1" := QuantityBuffer_L;
                    PrintMatrixContainer_PT.Sum := QuantityBuffer_L;
                end;

                // Beträge erhöhen
                // FN TB 13.06.14 ...
                PrintMatrixContainer_PT."Amount incl. VAT" += SalesInvoiceLine_LT."Amount Including VAT";
                PrintMatrixContainer_PT."Inv. Discount Amount" += SalesInvoiceLine_LT."Inv. Discount Amount";
                PrintMatrixContainer_PT.Amount += SalesInvoiceLine_LT.Amount;
                PrintMatrixContainer_PT."Line Amount" += SalesInvoiceLine_LT."Line Amount";
                // ... FN TB 13.06.14

                PrintMatrixContainer_PT.Modify();
                // ... FN TB 28.05.14

                // Zolltarifnr.
                if PrintMatrixContainer_PT.Type = PrintMatrixContainer_PT.Type::Item then // FN TB 02.06.14
                    CreateLineTariffNo_FN(SalesInvoiceLine_LT."Document No."
                                         , SalesInvoiceLine_LT."No."
                                         , SalesInvoiceLine_LT.Quantity
                                         , SalesInvoiceLine_LT."Line Amount"
                                         , SalesInvoiceLine_LT."Net Weight" // FN TB 12.01.15
                                         , TariffnoBuffer_PT
                                        );

            until SalesInvoiceLine_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure FillPrintContainerFromT114_FN(SalesCrMemoHeader_PT: Record "Sales Cr.Memo Header"; var PrintMatrixContainer_PT: Record "BET FN Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "BET FN Print Matrix Cntr Ent"; var TariffnoBuffer_PT: Record "BET FN Print Matrix Container"; PrintAllSizes_P: Boolean; CompressSizes_P: Boolean; PrintReferenceSize_P: Boolean)
    var
        SalesCrMemoLine_LT: Record "Sales Cr.Memo Line";
        PrintMatrixContainerBuffer_LT: Record "BET FN Print Matrix Container";
        RecRef_LTR: RecordRef;
        NextEntryNo_L: Integer;
        QuantityBuffer_L: Decimal;
        MoreLines_L: Boolean;
        CreateNewLine_L: Boolean;
        QuantityType_L: Option Quantity,"Outstanding Quantity";
        CountryCode_L: Code[10];
    begin
        PrintMatrixContainer_PT.Reset();
        if PrintMatrixContainer_PT.FindLast() then
            NextEntryNo_L := PrintMatrixContainer_PT."Entry No.";

        //PrintContainerCompSetup_LT.GET;

        SalesCrMemoLine_LT.Reset();
        SalesCrMemoLine_LT.SetRange("Document No.", SalesCrMemoHeader_PT."No.");

        // FN TB 10.06.14 ...
        MoreLines_L := SalesCrMemoLine_LT.Find('+');
        while MoreLines_L and (SalesCrMemoLine_LT."No." = '') and (SalesCrMemoLine_LT.Description = '') and
              (SalesCrMemoLine_LT."Description 2" = '') and (SalesCrMemoLine_LT.Quantity = 0) and (SalesCrMemoLine_LT.Amount = 0)
        do
            MoreLines_L := SalesCrMemoLine_LT.Next(-1) <> 0;
        SalesCrMemoLine_LT.SetRange("Line No.", 0, SalesCrMemoLine_LT."Line No.");
        // ... FN TB 10.06.14

        //FN ROP 03.07.18...
        RecRef_LTR.GetTable(SalesCrMemoHeader_PT);
        CountryCode_L := GetCountryForSizeTranslation_FN(RecRef_LTR);
        // ...FN ROP 03.07.18

        if SalesCrMemoLine_LT.Find('-') then
            repeat
                // FN TB 10.06.14 ...
                if SalesCrMemoLine_LT.Type = SalesCrMemoLine_LT.Type::Item then begin
                    // bestehende Zeilen nach Aggregierungskriterien filtern (mindestens alle Felder die in Bericht ausgegeben werden, außer Größen und Mengen)
                    PrintMatrixContainer_PT.Reset();
                    PrintMatrixContainer_PT.SetRange("Document Type", PrintMatrixContainer_PT."Document Type"::"Credit Memo");
                    PrintMatrixContainer_PT.SetRange("Document No.", SalesCrMemoLine_LT."Document No.");
                    PrintMatrixContainer_PT.SetRange(Type, SalesCrMemoLine_LT.Type);
                    PrintMatrixContainer_PT.SetRange("Allow Invoice Disc.", SalesCrMemoLine_LT."Allow Invoice Disc.");
                    PrintMatrixContainer_PT.SetRange("No.", SalesCrMemoLine_LT."No.");
                    PrintMatrixContainer_PT.SetRange(Colour, SalesCrMemoLine_LT."BET FN Colour");
                    PrintMatrixContainer_PT.SetRange("Size Run", SalesCrMemoLine_LT."BET FN Size Run");
                    PrintMatrixContainer_PT.SetRange(Price, SalesCrMemoLine_LT."Unit Price");
                    PrintMatrixContainer_PT.SetRange("Line Discount %", SalesCrMemoLine_LT."Line Discount %");
                    PrintMatrixContainer_PT.SetRange("Reason Code", SalesCrMemoLine_LT."Return Reason Code");
                    PrintMatrixContainer_PT.SetRange("Return Receipt No.", SalesCrMemoLine_LT."Return Receipt No.");
                    if PrintMatrixContainer_PT.FindFirst() then
                        CreateNewLine_L := false
                    else
                        CreateNewLine_L := true;
                end else
                    CreateNewLine_L := true;

                if CreateNewLine_L then begin
                    // neue Zeile anlegen
                    Clear(PrintMatrixContainerBuffer_LT);
                    PrintMatrixContainerBuffer_LT."Document Type" := PrintMatrixContainerBuffer_LT."Document Type"::"Credit Memo";
                    PrintMatrixContainerBuffer_LT."Document No." := SalesCrMemoLine_LT."Document No.";
                    PrintMatrixContainerBuffer_LT.Type := SalesCrMemoLine_LT.Type;
                    PrintMatrixContainerBuffer_LT."Allow Invoice Disc." := SalesCrMemoLine_LT."Allow Invoice Disc.";
                    PrintMatrixContainerBuffer_LT."No." := SalesCrMemoLine_LT."No.";
                    PrintMatrixContainerBuffer_LT.Colour := SalesCrMemoLine_LT."BET FN Colour";
                    PrintMatrixContainerBuffer_LT."Statistic Colour Code" := SalesCrMemoLine_LT."BET FN Statistic Colour Code";  // BEDAV USC 16.10.15
                    PrintMatrixContainerBuffer_LT."Size Run" := SalesCrMemoLine_LT."BET FN Size Run";
                    PrintMatrixContainerBuffer_LT."Date 1" := SalesCrMemoLine_LT."Shipment Date";
                    PrintMatrixContainerBuffer_LT.Price := SalesCrMemoLine_LT."Unit Price";
                    PrintMatrixContainerBuffer_LT."Line Discount %" := SalesCrMemoLine_LT."Line Discount %";
                    PrintMatrixContainerBuffer_LT."Location Code" := SalesCrMemoLine_LT."Location Code";
                    PrintMatrixContainerBuffer_LT.Description := SalesCrMemoLine_LT.Description;
                    PrintMatrixContainerBuffer_LT."Reason Code" := SalesCrMemoLine_LT."Return Reason Code";
                    PrintMatrixContainerBuffer_LT."Return Receipt No." := SalesCrMemoLine_LT."Return Receipt No.";
                    PrintMatrixContainerBuffer_LT."Unit of Measure" := SalesCrMemoLine_LT."Unit of Measure";
                    PrintMatrixContainerBuffer_LT."Colour Description" := SalesCrMemoLine_LT."BET FN Colour Description";
                    PrintMatrixContainerBuffer_LT."No. 2" := SalesCrMemoLine_LT."BET FN No 2";
                    PrintMatrixContainerBuffer_LT."Source Table" := Database::"Sales Cr.Memo Line";//FN ROP 14.06.18
                    PrintMatrixContainerBuffer_LT."Country/Region Ref.Size Code" := CountryCode_L; //FN ROP 03.07.18

                    NextEntryNo_L += 10000;
                    CreatePrintContainerLine_FN(PrintMatrixContainer_PT
                                               , NextEntryNo_L
                                               , PrintMatrixContainerBuffer_LT
                                               , PrintAllSizes_P
                                               , CompressSizes_P           //  FN ROP 14.06.18
                                               , QuantityType_L::Quantity  //  FN ROP 14.06.18
                                               , PrintReferenceSize_P      //  FN ROP 03.07.18
                                             );
                end;

                CreatePrintContainerEntryLine_FN(PrintMatrixContainer_PT
                                                , PrintMatrixContainerEntry_PT
                                                , PrintMatrixContainerEntry_PT."Document Type"::"Credit Memo"
                                                , SalesCrMemoLine_LT."Document No."
                                                , SalesCrMemoLine_LT."Line No."
                                              );

                // Menge eintragen
                QuantityBuffer_L := SalesCrMemoLine_LT.Quantity;

                PrintMatrixContainer_PT.Get(PrintMatrixContainer_PT."Entry No.");
                if PrintMatrixContainer_PT.Type = PrintMatrixContainer_PT.Type::Item then
                    AddQuantity_FN(PrintMatrixContainer_PT, SalesCrMemoLine_LT."BET FN Size", QuantityBuffer_L)
                else begin
                    PrintMatrixContainer_PT."Quantity 1" := QuantityBuffer_L;
                    PrintMatrixContainer_PT.Sum := QuantityBuffer_L;
                end;

                // Beträge erhöhen
                // FN TB 13.06.14 ...
                PrintMatrixContainer_PT."Amount incl. VAT" += SalesCrMemoLine_LT."Amount Including VAT";
                PrintMatrixContainer_PT."Inv. Discount Amount" += SalesCrMemoLine_LT."Inv. Discount Amount";
                PrintMatrixContainer_PT.Amount += SalesCrMemoLine_LT.Amount;
                PrintMatrixContainer_PT."Line Amount" += SalesCrMemoLine_LT."Line Amount";
                // ... FN TB 13.06.14

                PrintMatrixContainer_PT.Modify();
                // ... FN TB 10.06.14

                // Zolltarifnr.
                if PrintMatrixContainer_PT.Type = PrintMatrixContainer_PT.Type::Item then // FN TB 10.06.14
                    CreateLineTariffNo_FN(SalesCrMemoLine_LT."Document No."
                                         , SalesCrMemoLine_LT."No."
                                         , SalesCrMemoLine_LT.Quantity
                                         , SalesCrMemoLine_LT."Line Amount"
                                         , SalesCrMemoLine_LT."Net Weight" // FN TB 12.01.15
                                         , TariffnoBuffer_PT
                                       );

            until SalesCrMemoLine_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure FillPrintContainerFromT6660_FN(ReturnReceiptHeader_PT: Record "Return Receipt Header"; var PrintMatrixContainer_PT: Record "BET FN Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "BET FN Print Matrix Cntr Ent"; PrintAllSizes_P: Boolean; CompressSizes_P: Boolean)
    var
        ReturnReceiptLine_LT: Record "Return Receipt Line";
        PrintMatrixContainerBuffer_LT: Record "BET FN Print Matrix Container";
        NextEntryNo_L: Integer;
        QuantityBuffer_L: Decimal;
        MoreLines_L: Boolean;
        CreateNewLine_L: Boolean;
        QuantityType_L: Option Quantity,"Outstanding Quantity";
    begin
        // FN TB 11.07.14: neue Funktion
        PrintMatrixContainer_PT.Reset();
        if PrintMatrixContainer_PT.FindLast() then
            NextEntryNo_L := PrintMatrixContainer_PT."Entry No.";

        //PrintContainerCompSetup_LT.GET;

        ReturnReceiptLine_LT.Reset();
        ReturnReceiptLine_LT.SetRange("Document No.", ReturnReceiptHeader_PT."No.");

        MoreLines_L := ReturnReceiptLine_LT.Find('+');
        while MoreLines_L and (ReturnReceiptLine_LT."No." = '') and (ReturnReceiptLine_LT.Description = '') and
              (ReturnReceiptLine_LT."Description 2" = '') and (ReturnReceiptLine_LT.Quantity = 0)
        do
            MoreLines_L := ReturnReceiptLine_LT.Next(-1) <> 0;
        ReturnReceiptLine_LT.SetRange("Line No.", 0, ReturnReceiptLine_LT."Line No.");

        if ReturnReceiptLine_LT.Find('-') then
            repeat
                if ReturnReceiptLine_LT.Type = ReturnReceiptLine_LT.Type::Item then begin
                    // bestehende Zeilen nach Aggregierungskriterien filtern (mindestens alle Felder die in Bericht ausgegeben werden, außer Größen und Mengen)
                    PrintMatrixContainer_PT.Reset();
                    PrintMatrixContainer_PT.SetRange("Document Type", PrintMatrixContainer_PT."Document Type"::"Credit Memo");
                    PrintMatrixContainer_PT.SetRange("Document No.", ReturnReceiptLine_LT."Document No.");
                    PrintMatrixContainer_PT.SetRange(Type, ReturnReceiptLine_LT.Type);
                    PrintMatrixContainer_PT.SetRange("Allow Invoice Disc.", ReturnReceiptLine_LT."Allow Invoice Disc.");
                    PrintMatrixContainer_PT.SetRange("No.", ReturnReceiptLine_LT."No.");
                    PrintMatrixContainer_PT.SetRange(Colour, ReturnReceiptLine_LT."BET FN Colour");
                    PrintMatrixContainer_PT.SetRange("Size Run", ReturnReceiptLine_LT."BET FN Size Run");
                    PrintMatrixContainer_PT.SetRange(Price, ReturnReceiptLine_LT."Unit Price");
                    PrintMatrixContainer_PT.SetRange("Line Discount %", ReturnReceiptLine_LT."Line Discount %");
                    PrintMatrixContainer_PT.SetRange("Reason Code", ReturnReceiptLine_LT."Return Reason Code");
                    if PrintMatrixContainer_PT.FindFirst() then
                        CreateNewLine_L := false
                    else
                        CreateNewLine_L := true;
                end else
                    CreateNewLine_L := true;

                if CreateNewLine_L then begin
                    // neue Zeile anlegen
                    Clear(PrintMatrixContainerBuffer_LT);
                    PrintMatrixContainerBuffer_LT."Document Type" := PrintMatrixContainerBuffer_LT."Document Type"::"Credit Memo";
                    PrintMatrixContainerBuffer_LT."Document No." := ReturnReceiptLine_LT."Document No.";
                    PrintMatrixContainerBuffer_LT.Type := ReturnReceiptLine_LT.Type;
                    PrintMatrixContainerBuffer_LT."Allow Invoice Disc." := ReturnReceiptLine_LT."Allow Invoice Disc.";
                    PrintMatrixContainerBuffer_LT."No." := ReturnReceiptLine_LT."No.";
                    PrintMatrixContainerBuffer_LT.Colour := ReturnReceiptLine_LT."BET FN Colour";
                    PrintMatrixContainerBuffer_LT."Statistic Colour Code" := ReturnReceiptLine_LT."BET FN Statistic Colour Code";  // BEDAV USC 16.10.15
                    PrintMatrixContainerBuffer_LT."Size Run" := ReturnReceiptLine_LT."BET FN Size Run";
                    PrintMatrixContainerBuffer_LT."Date 1" := ReturnReceiptLine_LT."Shipment Date";
                    PrintMatrixContainerBuffer_LT.Price := ReturnReceiptLine_LT."Unit Price";
                    PrintMatrixContainerBuffer_LT."Line Discount %" := ReturnReceiptLine_LT."Line Discount %";
                    PrintMatrixContainerBuffer_LT."Location Code" := ReturnReceiptLine_LT."Location Code";
                    PrintMatrixContainerBuffer_LT.Description := ReturnReceiptLine_LT.Description;
                    PrintMatrixContainerBuffer_LT."Reason Code" := ReturnReceiptLine_LT."Return Reason Code";
                    PrintMatrixContainerBuffer_LT."Unit of Measure" := ReturnReceiptLine_LT."Unit of Measure";
                    PrintMatrixContainerBuffer_LT."Colour Description" := ReturnReceiptLine_LT."BET FN Colour Description";
                    PrintMatrixContainerBuffer_LT."No. 2" := ReturnReceiptLine_LT."BET FN No 2";
                    PrintMatrixContainerBuffer_LT."Source Table" := Database::"Return Receipt Line";//FN ROP 14.06.18

                    NextEntryNo_L += 10000;
                    CreatePrintContainerLine_FN(PrintMatrixContainer_PT
                                               , NextEntryNo_L
                                               , PrintMatrixContainerBuffer_LT
                                               , PrintAllSizes_P
                                               , CompressSizes_P           //FN ROP 14.06.18
                                               , QuantityType_L::Quantity  //FN ROP 14.06.18
                                               , false
                                             );
                end;

                CreatePrintContainerEntryLine_FN(PrintMatrixContainer_PT
                                                , PrintMatrixContainerEntry_PT
                                                , PrintMatrixContainerEntry_PT."Document Type"::"Credit Memo"
                                                , ReturnReceiptLine_LT."Document No."
                                                , ReturnReceiptLine_LT."Line No."
                                              );

                // Menge eintragen
                QuantityBuffer_L := ReturnReceiptLine_LT.Quantity;

                PrintMatrixContainer_PT.Get(PrintMatrixContainer_PT."Entry No.");
                if PrintMatrixContainer_PT.Type = PrintMatrixContainer_PT.Type::Item then
                    AddQuantity_FN(PrintMatrixContainer_PT, ReturnReceiptLine_LT."BET FN Size", QuantityBuffer_L)
                else begin
                    PrintMatrixContainer_PT."Quantity 1" := QuantityBuffer_L;
                    PrintMatrixContainer_PT.Sum := QuantityBuffer_L;
                end;

                PrintMatrixContainer_PT.Modify();

            until ReturnReceiptLine_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure FillPrintContainerDeliveryInfo_FN(WhsShipHeader_PT: Record "Warehouse Shipment Header"; var PrintMatrixContainer_PT: Record "BET FN Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "BET FN Print Matrix Cntr Ent")
    var
        PrintContainerCompSetup_LT: Record "BET FN Print Container Setup";
        WhsShipLine_LT: Record "Warehouse Shipment Line";
        PrintMatrixContainerBuffer_LT: Record "BET FN Print Matrix Container";
        SalesHeader_LT: Record "Sales Header";
        SalesLine_LT: Record "Sales Line";
        RecRef_LTR: RecordRef;
        FieldRef_L: FieldRef;
        NextEntryNo_L: Integer;
        QuantityBuffer_L: Decimal;
        i_L: Integer;
        SizeBuffer_L: Code[10];
        SizeCount_L: Integer;
        DecimalBuffer_L: Decimal;
        "LineDiscount%_L": Decimal;
        QuantityType_L: Option Quantity,"Outstanding Quantity";
    begin
        PrintMatrixContainer_PT.Reset();
        if PrintMatrixContainer_PT.FindLast() then
            NextEntryNo_L := PrintMatrixContainer_PT."Entry No.";

        PrintContainerCompSetup_LT.Get();

        WhsShipLine_LT.Reset();
        WhsShipLine_LT.SetRange("No.", WhsShipHeader_PT."No.");
        if WhsShipLine_LT.Find('-') then
            repeat
                SalesLine_LT.Reset();
                SalesLine_LT.Get(SalesLine_LT."Document Type"::Order, WhsShipLine_LT."Source No.", WhsShipLine_LT."Source Line No.");
                SalesHeader_LT.Get(SalesLine_LT."Document Type", SalesLine_LT."Document No.");

                Clear("LineDiscount%_L");
                if (SalesLine_LT."Allow Invoice Disc.") and
                   (SalesHeader_LT."Invoice Discount Calculation" = SalesHeader_LT."Invoice Discount Calculation"::"%")
                then
                    "LineDiscount%_L" := SalesLine_LT."Line Discount %" + SalesHeader_LT."Invoice Discount Value"
                else
                    "LineDiscount%_L" := SalesLine_LT."Line Discount %";

                PrintMatrixContainer_PT.Reset();
                PrintMatrixContainer_PT.SetRange("Document Type", PrintMatrixContainer_PT."Document Type"::Order);
                PrintMatrixContainer_PT.SetRange("Document No.", WhsShipLine_LT."No.");
                PrintMatrixContainer_PT.SetRange(Type, PrintMatrixContainer_PT.Type::Item);
                PrintMatrixContainer_PT.SetRange("Allow Invoice Disc.", SalesLine_LT."Allow Invoice Disc.");
                PrintMatrixContainer_PT.SetRange("Order No.", SalesLine_LT."Document No.");

                if PrintContainerCompSetup_LT."Deliv.Info Item No. Compr." then
                    PrintMatrixContainer_PT.SetRange("No.", WhsShipLine_LT."Item No.");

                if PrintContainerCompSetup_LT."Deliv.Info Colour Compr." then
                    PrintMatrixContainer_PT.SetRange(Colour, WhsShipLine_LT."BET FN Colour");

                if PrintContainerCompSetup_LT."Deliv.Info Size Run Compr." then
                    PrintMatrixContainer_PT.SetRange("Size Run", WhsShipLine_LT."BET FN Size Run");

                if PrintContainerCompSetup_LT."Deliv.Info Price Compr." then
                    PrintMatrixContainer_PT.SetRange(Price, SalesLine_LT."Unit Price");

                if PrintContainerCompSetup_LT."Deliv.Info Line Disc.%Compr." then
                    PrintMatrixContainer_PT.SetRange("Line Discount %", "LineDiscount%_L");

                if PrintContainerCompSetup_LT."Deliv.Info Location Compr." then
                    PrintMatrixContainer_PT.SetRange("Location Code", WhsShipLine_LT."Location Code");

                PrintMatrixContainerBuffer_LT.SetRange("Date 1", WhsShipLine_LT."Shipment Date");

                if not PrintMatrixContainer_PT.FindFirst() then begin

                    Clear(PrintMatrixContainerBuffer_LT);
                    PrintMatrixContainerBuffer_LT."Document Type" := PrintMatrixContainerBuffer_LT."Document Type"::Order;
                    PrintMatrixContainerBuffer_LT."Document No." := WhsShipLine_LT."No.";
                    PrintMatrixContainerBuffer_LT.Type := PrintMatrixContainerBuffer_LT.Type::Item;
                    PrintMatrixContainerBuffer_LT."Allow Invoice Disc." := SalesLine_LT."Allow Invoice Disc.";
                    PrintMatrixContainerBuffer_LT."Order No." := SalesLine_LT."Document No.";
                    PrintMatrixContainerBuffer_LT."No." := WhsShipLine_LT."Item No.";
                    PrintMatrixContainerBuffer_LT.Colour := WhsShipLine_LT."BET FN Colour";
                    PrintMatrixContainerBuffer_LT."Size Run" := WhsShipLine_LT."BET FN Size Run";
                    PrintMatrixContainerBuffer_LT."Date 1" := WhsShipLine_LT."Shipment Date";
                    PrintMatrixContainerBuffer_LT.Price := SalesLine_LT."Unit Price";
                    PrintMatrixContainerBuffer_LT."Line Discount %" := "LineDiscount%_L";
                    PrintMatrixContainerBuffer_LT."Location Code" := WhsShipLine_LT."Location Code";
                    PrintMatrixContainerBuffer_LT.Description := WhsShipLine_LT.Description;
                    PrintMatrixContainerBuffer_LT."No. 2" := WhsShipLine_LT."BET FN Item No 2";
                    PrintMatrixContainerBuffer_LT."Source Table" := Database::"Warehouse Shipment Line";//FN ROP 14.06.18

                    if SalesLine_LT.Quantity <> 0 then
                        PrintMatrixContainerBuffer_LT."Amount incl. VAT" := SalesLine_LT."Amount Including VAT" / SalesLine_LT.Quantity;

                    NextEntryNo_L += 10000;
                    CreatePrintContainerLine_FN(PrintMatrixContainer_PT
                                                , NextEntryNo_L
                                                , PrintMatrixContainerBuffer_LT
                                                , false // FN TB 22.05.14 erstmal mit FALSE belegen -> Verhalten wie früher
                                                , false // FN ROP 14.06.18
                                                , QuantityType_L::Quantity //FN ROP 14.06.18
                                                , false
                                              );

                end;

                CreatePrintContainerEntryLine_FN(PrintMatrixContainer_PT
                                                , PrintMatrixContainerEntry_PT
                                                , PrintMatrixContainer_PT."Document Type"::Order
                                                , WhsShipLine_LT."No."
                                                , WhsShipLine_LT."Line No."
                                              );

                QuantityBuffer_L := 0;
                QuantityBuffer_L := WhsShipLine_LT."Qty. to Ship";

                SizeCount_L := 0;

                PrintMatrixContainer_PT.Get(PrintMatrixContainer_PT."Entry No.");
                RecRef_LTR.GetTable(PrintMatrixContainer_PT);

                for i_L := PrintMatrixContainer_PT.FieldNo(PrintMatrixContainer_PT."Size 1") to
                           //FN ROP 07.06.18...
                           PrintMatrixContainer_PT.FieldNo(PrintMatrixContainer_PT."Size 40")
                //statt:PrintMatrixContainer_PT.FieldNo(PrintMatrixContainer_PT."Size 20")
                // ...FN ROP 07.06.18
                do begin
                    SizeCount_L := SizeCount_L + 1;
                    SizeBuffer_L := '';
                    SizeBuffer_L := Format(RecRef_LTR.Field(i_L));
                    if SizeBuffer_L = WhsShipLine_LT."BET FN Size" then
                        //FN ROP 07.06.18...
                        i_L := PrintMatrixContainer_PT.FieldNo(PrintMatrixContainer_PT."Size 40");
                    //statt:i_L := PrintMatrixContainer_PT.FieldNo(PrintMatrixContainer_PT."Size 20");
                    // ...FN ROP 07.06.18
                end;

                DecimalBuffer_L := 0;
                Evaluate(DecimalBuffer_L, Format(RecRef_LTR.Field(100 + SizeCount_L)));

                FieldRef_L := RecRef_LTR.Field(100 + SizeCount_L);
                FieldRef_L.Value(DecimalBuffer_L + QuantityBuffer_L);

                // Summe
                DecimalBuffer_L := 0;
                Evaluate(DecimalBuffer_L, Format(RecRef_LTR.Field(1000)));
                FieldRef_L := RecRef_LTR.Field(1000);
                FieldRef_L.Value(DecimalBuffer_L + QuantityBuffer_L);

                RecRef_LTR.Modify();
            until WhsShipLine_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure FillPrintContainerPickingDoc_FN(WhsShipHeader_PT: Record "Warehouse Shipment Header"; var PrintMatrixContainer_PT: Record "BET FN Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "BET FN Print Matrix Cntr Ent"; PrintAllSizes_P: Boolean; CompressSizes_P: Boolean)
    var
        WhsShipLine_LT: Record "Warehouse Shipment Line";
        PrintMatrixContainerBuffer_LT: Record "BET FN Print Matrix Container";
        NextEntryNo_L: Integer;
        QuantityBuffer_L: Decimal;
        QuantityType_L: Option Quantity,"Outstanding Quantity";
    begin
        // FN TB 18.06.14: Verwendung von PrintContainerCompSetup_LT ausgebaut, neuer Parameter PrintAllSizes_P

        PrintMatrixContainer_PT.Reset();
        if PrintMatrixContainer_PT.FindLast() then
            NextEntryNo_L := PrintMatrixContainer_PT."Entry No.";

        //PrintContainerCompSetup_LT.GET;

        WhsShipLine_LT.Reset();
        WhsShipLine_LT.SetRange("No.", WhsShipHeader_PT."No.");
        if WhsShipLine_LT.Find('-') then
            repeat
                PrintMatrixContainer_PT.Reset();
                PrintMatrixContainer_PT.SetRange("Document Type", PrintMatrixContainer_PT."Document Type"::Order);
                PrintMatrixContainer_PT.SetRange("Document No.", WhsShipLine_LT."No.");
                PrintMatrixContainer_PT.SetRange(Type, PrintMatrixContainer_PT.Type::Item);
                PrintMatrixContainer_PT.SetRange("No.", WhsShipLine_LT."Item No.");
                PrintMatrixContainer_PT.SetRange(Colour, WhsShipLine_LT."BET FN Colour");
                PrintMatrixContainer_PT.SetRange("Size Run", WhsShipLine_LT."BET FN Size Run");
                PrintMatrixContainer_PT.SetRange("Location Code", WhsShipLine_LT."Location Code");
                PrintMatrixContainer_PT.SetRange("Unit of Measure", WhsShipLine_LT."Unit of Measure Code");

                if not PrintMatrixContainer_PT.FindFirst() then begin
                    Clear(PrintMatrixContainerBuffer_LT);
                    PrintMatrixContainerBuffer_LT."Document Type" := PrintMatrixContainerBuffer_LT."Document Type"::Order;
                    PrintMatrixContainerBuffer_LT."Document No." := WhsShipLine_LT."No.";
                    PrintMatrixContainerBuffer_LT.Type := PrintMatrixContainerBuffer_LT.Type::Item;
                    PrintMatrixContainerBuffer_LT."No." := WhsShipLine_LT."Item No.";
                    PrintMatrixContainerBuffer_LT.Colour := WhsShipLine_LT."BET FN Colour";
                    //!!      PrintMatrixContainerBuffer_LT."Statistic Colour Code" := WhsShipLine_LT."Statistic Colour Code";  // BEDAV USC 16.10.15
                    PrintMatrixContainerBuffer_LT."Size Run" := WhsShipLine_LT."BET FN Size Run";
                    PrintMatrixContainerBuffer_LT."Location Code" := WhsShipLine_LT."Location Code";
                    PrintMatrixContainerBuffer_LT."Unit of Measure" := WhsShipLine_LT."Unit of Measure Code";
                    PrintMatrixContainerBuffer_LT.Description := WhsShipLine_LT.Description;
                    PrintMatrixContainerBuffer_LT."Colour Description" := WhsShipLine_LT."BET FN Colour Description";
                    PrintMatrixContainerBuffer_LT."No. 2" := WhsShipLine_LT."BET FN Item No 2";
                    PrintMatrixContainerBuffer_LT."Source Table" := Database::"Warehouse Shipment Line";//FN ROP 14.06.18

                    NextEntryNo_L += 10000;
                    CreatePrintContainerLine_FN(PrintMatrixContainer_PT
                                                , NextEntryNo_L
                                                , PrintMatrixContainerBuffer_LT
                                                , PrintAllSizes_P
                                                , CompressSizes_P           //FN ROP 14.06.18
                                                , QuantityType_L::Quantity  //FN ROP 14.06.18
                                                , false
                                             );
                end;

                CreatePrintContainerEntryLine_FN(PrintMatrixContainer_PT
                                                 , PrintMatrixContainerEntry_PT
                                                 , PrintMatrixContainer_PT."Document Type"::Order
                                                 , WhsShipLine_LT."No."
                                                 , WhsShipLine_LT."Line No."
                                              );

                // FN TB 18.06.14 ...
                // Menge eintragen
                QuantityBuffer_L := WhsShipLine_LT."Qty. Outstanding"; // FN TB 18.07.14: Qty. Outstanding

                PrintMatrixContainer_PT.Get(PrintMatrixContainer_PT."Entry No.");

                AddQuantity_FN(PrintMatrixContainer_PT, WhsShipLine_LT."BET FN Size", QuantityBuffer_L);

                PrintMatrixContainer_PT.Modify();
            // ... FN TB 18.06.14
            until WhsShipLine_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure FillPrintContainerFromT7322_FN(PostedWhseShipmentHeader_PT: Record "Posted Whse. Shipment Header"; var PrintMatrixContainer_PT: Record "BET FN Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "BET FN Print Matrix Cntr Ent"; PrintAllSizes_P: Boolean; CompressSizes_P: Boolean; PrintReferenceSize_G: Boolean)
    var
        PostedWhseShipmentLine_LT: Record "Posted Whse. Shipment Line";
        PrintMatrixContainerBuffer_LT: Record "BET FN Print Matrix Container";
        RecRef_LTR: RecordRef;
        NextEntryNo_L: Integer;
        QuantityBuffer_L: Decimal;
        QuantityType_L: Option Quantity,"Outstanding Quantity";
        Country_L: Code[10];
    begin
        // FN TB 18.06.14: Verwendung von PrintContainerCompSetup_LT ausgebaut, neuer Parameter PrintAllSizes_P
        //PrintContainerCompSetup_LT.GET;

        PostedWhseShipmentLine_LT.Reset();
        PostedWhseShipmentLine_LT.SetRange("No.", PostedWhseShipmentHeader_PT."No.");

        //FN ROP 29.06.18...
        RecRef_LTR.GetTable(PostedWhseShipmentHeader_PT);
        Country_L := GetCountryForSizeTranslation_FN(RecRef_LTR);
        // ...FN ROP 29.06.18

        if PostedWhseShipmentLine_LT.Find('-') then
            repeat
                PrintMatrixContainer_PT.Reset();
                PrintMatrixContainer_PT.SetRange("Document Type", PrintMatrixContainer_PT."Document Type"::Shipment);
                PrintMatrixContainer_PT.SetRange("Document No.", PostedWhseShipmentHeader_PT."No.");
                PrintMatrixContainer_PT.SetRange(Type, PrintMatrixContainer_PT.Type::Item);

                PrintMatrixContainer_PT.SetRange("No.", PostedWhseShipmentLine_LT."Item No.");
                PrintMatrixContainer_PT.SetRange(Colour, PostedWhseShipmentLine_LT."BET FN Colour");
                PrintMatrixContainer_PT.SetRange("Size Run", PostedWhseShipmentLine_LT."BET FN Size Run");
                PrintMatrixContainer_PT.SetRange("Date 1", PostedWhseShipmentLine_LT."Posting Date");
                PrintMatrixContainer_PT.SetRange("Location Code", PostedWhseShipmentLine_LT."Location Code");
                PrintMatrixContainer_PT.SetRange(Price, PostedWhseShipmentLine_LT."BET FN Unit Price");
                PrintMatrixContainer_PT.SetRange("Line Discount %", PostedWhseShipmentLine_LT."BET FN Line Discount Pctg");
                PrintMatrixContainer_PT.SetRange("Order No.", PostedWhseShipmentLine_LT."Source No.");
                //FN CLI 15.03.18 ...
                //statt:  PrintMatrixContainer_PT.SetRange("Description 2",FORMAT(PostedWhseShipmentLine_LT."Source Document",0,1)); // Auftrag,Rücksendung,...
                PrintMatrixContainer_PT.SetRange("Source Document", PostedWhseShipmentLine_LT."Source Document");
                //... FN CLI 15.03.18
                PrintMatrixContainer_PT.SetRange("Unit of Measure", PostedWhseShipmentLine_LT."Unit of Measure Code");

                if not PrintMatrixContainer_PT.FindFirst() then begin
                    Clear(PrintMatrixContainerBuffer_LT);
                    PrintMatrixContainerBuffer_LT."Document Type" := PrintMatrixContainerBuffer_LT."Document Type"::Shipment;
                    PrintMatrixContainerBuffer_LT."Document No." := PostedWhseShipmentHeader_PT."No.";
                    PrintMatrixContainerBuffer_LT.Type := PrintMatrixContainerBuffer_LT.Type::Item;
                    PrintMatrixContainerBuffer_LT."No." := PostedWhseShipmentLine_LT."Item No.";
                    PrintMatrixContainerBuffer_LT.Colour := PostedWhseShipmentLine_LT."BET FN Colour";
                    //!!      PrintMatrixContainerBuffer_LT."Statistic Colour Code" := PostedWhseShipmentLine_LT."Statistic Colour Code";  // BEDAV USC 16.10.15
                    PrintMatrixContainerBuffer_LT."Size Run" := PostedWhseShipmentLine_LT."BET FN Size Run";
                    PrintMatrixContainerBuffer_LT."Date 1" := PostedWhseShipmentLine_LT."Posting Date";
                    PrintMatrixContainerBuffer_LT."Location Code" := PostedWhseShipmentLine_LT."Location Code";
                    PrintMatrixContainerBuffer_LT.Price := PostedWhseShipmentLine_LT."BET FN Unit Price";
                    PrintMatrixContainerBuffer_LT."Line Discount %" := PostedWhseShipmentLine_LT."BET FN Line Discount Pctg";
                    PrintMatrixContainerBuffer_LT."Order No." := PostedWhseShipmentLine_LT."Source No.";
                    //FN CLI 15.03.18 ...
                    //statt:  PrintMatrixContainerBuffer_LT."Description 2" := Format(PostedWhseShipmentLine_LT."Source Document",0,1); // Auftrag,Rücksendung,...
                    PrintMatrixContainerBuffer_LT."Description 2" := PostedWhseShipmentLine_LT."Description 2";
                    PrintMatrixContainerBuffer_LT."Source Document" := PostedWhseShipmentLine_LT."Source Document"; // Auftrag,Rücksendung,...
                                                                                                                    //... FN CLI 15.03.18
                    PrintMatrixContainerBuffer_LT."Unit of Measure" := PostedWhseShipmentLine_LT."Unit of Measure Code";
                    PrintMatrixContainerBuffer_LT.Description := PostedWhseShipmentLine_LT.Description;
                    PrintMatrixContainerBuffer_LT."Colour Description" := PostedWhseShipmentLine_LT."BET FN Colour Description";
                    PrintMatrixContainerBuffer_LT."No. 2" := PostedWhseShipmentLine_LT."BET FN Item No 2";
                    PrintMatrixContainerBuffer_LT."Source Table" := Database::"Posted Whse. Shipment Line";//FN ROP 14.06.18
                    PrintMatrixContainerBuffer_LT."Country/Region Ref.Size Code" := Country_L;//FN ROP 29.06.18


                    NextEntryNo_L += 10000;
                    CreatePrintContainerLine_FN(PrintMatrixContainer_PT
                                               , NextEntryNo_L
                                               , PrintMatrixContainerBuffer_LT
                                               , PrintAllSizes_P
                                               , CompressSizes_P           //FN ROP 14.06.18
                                               , QuantityType_L::Quantity  //FN ROP 14.06.18
                                               , PrintReferenceSize_G      //FN ROP 29.06.18
                                              );
                end;

                CreatePrintContainerEntryLine_FN(PrintMatrixContainer_PT
                                                , PrintMatrixContainerEntry_PT
                                                , PrintMatrixContainer_PT."Document Type"::Invoice
                                                , PostedWhseShipmentLine_LT."No."
                                                , PostedWhseShipmentLine_LT."Line No."
                                                );

                // FN TB 18.06.14 ...
                // Menge eintragen
                QuantityBuffer_L := PostedWhseShipmentLine_LT.Quantity;

                PrintMatrixContainer_PT.Get(PrintMatrixContainer_PT."Entry No.");

                AddQuantity_FN(PrintMatrixContainer_PT, PostedWhseShipmentLine_LT."BET FN Size", QuantityBuffer_L);

                // Beträge erhöhen
                PrintMatrixContainer_PT.Amount += PostedWhseShipmentLine_LT."BET FN Amount";

                PrintMatrixContainer_PT.Modify();
            // ... FN TB 18.06.14
            until PostedWhseShipmentLine_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure FillPrintContainerFromT7316_FN(WarehouseReceiptHeader_PT: Record "Warehouse Receipt Header"; var PrintMatrixContainer_PT: Record "BET FN Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "BET FN Print Matrix Cntr Ent"; PrintAllSizes_P: Boolean; CompressSizes_P: Boolean)
    var
        WarehouseReceiptLine_LT: Record "Warehouse Receipt Line";
        PrintMatrixContainerBuffer_LT: Record "BET FN Print Matrix Container";
        NextEntryNo_L: Integer;
        QuantityBuffer_L: Decimal;
        QuantityType_L: Option Quantity,"Outstanding Quantity";
    begin
        //PrintContainerCompSetup_LT.GET;

        WarehouseReceiptLine_LT.Reset();
        WarehouseReceiptLine_LT.SetRange("No.", WarehouseReceiptHeader_PT."No.");
        if WarehouseReceiptLine_LT.Find('-') then
            repeat
                PrintMatrixContainer_PT.Reset();
                PrintMatrixContainer_PT.SetRange("Document Type", PrintMatrixContainer_PT."Document Type"::Shipment);
                PrintMatrixContainer_PT.SetRange("Document No.", WarehouseReceiptHeader_PT."No.");
                PrintMatrixContainer_PT.SetRange(Type, PrintMatrixContainer_PT.Type::Item);

                PrintMatrixContainer_PT.SetRange("No.", WarehouseReceiptLine_LT."Item No.");
                PrintMatrixContainer_PT.SetRange(Colour, WarehouseReceiptLine_LT."BET FN Colour");
                PrintMatrixContainer_PT.SetRange("Size Run", WarehouseReceiptLine_LT."BET FN Size Run");
                PrintMatrixContainer_PT.SetRange("Location Code", WarehouseReceiptLine_LT."Location Code");
                PrintMatrixContainer_PT.SetRange("Unit of Measure", WarehouseReceiptLine_LT."Unit of Measure Code");

                if not PrintMatrixContainer_PT.FindFirst() then begin
                    Clear(PrintMatrixContainerBuffer_LT);
                    PrintMatrixContainerBuffer_LT."Document Type" := PrintMatrixContainerBuffer_LT."Document Type"::Shipment;
                    PrintMatrixContainerBuffer_LT."Document No." := WarehouseReceiptHeader_PT."No.";
                    PrintMatrixContainerBuffer_LT.Type := PrintMatrixContainerBuffer_LT.Type::Item;
                    PrintMatrixContainerBuffer_LT."No." := WarehouseReceiptLine_LT."Item No.";
                    PrintMatrixContainerBuffer_LT.Colour := WarehouseReceiptLine_LT."BET FN Colour";
                    //!!      PrintMatrixContainerBuffer_LT."Statistic Colour Code" := WarehouseReceiptLine_LT."Statistic Colour Code";  // BEDAV USC 16.10.15
                    PrintMatrixContainerBuffer_LT."Size Run" := WarehouseReceiptLine_LT."BET FN Size Run";
                    PrintMatrixContainerBuffer_LT."Location Code" := WarehouseReceiptLine_LT."Location Code";
                    PrintMatrixContainerBuffer_LT."Unit of Measure" := WarehouseReceiptLine_LT."Unit of Measure Code";
                    PrintMatrixContainerBuffer_LT.Description := WarehouseReceiptLine_LT.Description;
                    PrintMatrixContainerBuffer_LT."Colour Description" := WarehouseReceiptLine_LT."BET FN Colour Description";
                    PrintMatrixContainerBuffer_LT."No. 2" := WarehouseReceiptLine_LT."BET FN Item No 2";
                    PrintMatrixContainerBuffer_LT."Source Table" := Database::"Warehouse Receipt Line";//FN ROP 14.06.18

                    NextEntryNo_L += 10000;
                    CreatePrintContainerLine_FN(PrintMatrixContainer_PT
                                               , NextEntryNo_L
                                               , PrintMatrixContainerBuffer_LT
                                               , PrintAllSizes_P
                                               , CompressSizes_P           //  FN ROP 14.06.18
                                               , QuantityType_L::Quantity  //  FN ROP 14.06.18
                                               , false
                                             );
                end;

                CreatePrintContainerEntryLine_FN(PrintMatrixContainer_PT
                                                 , PrintMatrixContainerEntry_PT
                                                 , PrintMatrixContainer_PT."Document Type"::Order
                                                 , WarehouseReceiptLine_LT."No."
                                                 , WarehouseReceiptLine_LT."Line No."
                                                 );

                // Menge eintragen
                QuantityBuffer_L := WarehouseReceiptLine_LT."Qty. to Receive";

                PrintMatrixContainer_PT.Get(PrintMatrixContainer_PT."Entry No.");

                AddQuantity_FN(PrintMatrixContainer_PT, WarehouseReceiptLine_LT."BET FN Size", QuantityBuffer_L);

                // Beträge erhöhen
                PrintMatrixContainer_PT.Amount += WarehouseReceiptLine_LT."BET FN Amount Quantity To Rc";

                PrintMatrixContainer_PT.Modify();
            until WarehouseReceiptLine_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure FillPrintContainerFromT7318_FN(PostedWhseReceiptHeader_PT: Record "Posted Whse. Receipt Header"; var PrintMatrixContainer_PT: Record "BET FN Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "BET FN Print Matrix Cntr Ent"; PrintAllSizes_P: Boolean; CompressSizes_P: Boolean)
    var
        PostedWhseReceiptLine_LT: Record "Posted Whse. Receipt Line";
        PrintMatrixContainerBuffer_LT: Record "BET FN Print Matrix Container";
        NextEntryNo_L: Integer;
        QuantityBuffer_L: Decimal;
        QuantityType_L: Option Quantity,"Outstanding Quantity";
    begin
        //PrintContainerCompSetup_LT.GET;

        PostedWhseReceiptLine_LT.Reset();
        PostedWhseReceiptLine_LT.SetRange("No.", PostedWhseReceiptHeader_PT."No.");
        if PostedWhseReceiptLine_LT.Find('-') then
            repeat
                PrintMatrixContainer_PT.Reset();
                PrintMatrixContainer_PT.SetRange("Document Type", PrintMatrixContainer_PT."Document Type"::Shipment);
                PrintMatrixContainer_PT.SetRange("Document No.", PostedWhseReceiptHeader_PT."No.");
                PrintMatrixContainer_PT.SetRange(Type, PrintMatrixContainer_PT.Type::Item);

                PrintMatrixContainer_PT.SetRange("No.", PostedWhseReceiptLine_LT."Item No.");
                PrintMatrixContainer_PT.SetRange(Colour, PostedWhseReceiptLine_LT."BET FN Colour");
                PrintMatrixContainer_PT.SetRange("Size Run", PostedWhseReceiptLine_LT."BET FN Size Run");
                PrintMatrixContainer_PT.SetRange("Location Code", PostedWhseReceiptLine_LT."Location Code");
                PrintMatrixContainer_PT.SetRange("Date 1", PostedWhseReceiptLine_LT."Posting Date");
                PrintMatrixContainer_PT.SetRange("Unit of Measure", PostedWhseReceiptLine_LT."Unit of Measure Code");

                if not PrintMatrixContainer_PT.FindFirst() then begin
                    Clear(PrintMatrixContainerBuffer_LT);
                    PrintMatrixContainerBuffer_LT."Document Type" := PrintMatrixContainerBuffer_LT."Document Type"::Shipment;
                    PrintMatrixContainerBuffer_LT."Document No." := PostedWhseReceiptHeader_PT."No.";
                    PrintMatrixContainerBuffer_LT.Type := PrintMatrixContainerBuffer_LT.Type::Item;
                    PrintMatrixContainerBuffer_LT."No." := PostedWhseReceiptLine_LT."Item No.";
                    PrintMatrixContainerBuffer_LT.Colour := PostedWhseReceiptLine_LT."BET FN Colour";
                    //!!      PrintMatrixContainerBuffer_LT."Statistic Colour Code" := PostedWhseReceiptLine_LT."Statistic Colour Code";  // BEDAV USC 16.10.15
                    PrintMatrixContainerBuffer_LT."Size Run" := PostedWhseReceiptLine_LT."BET FN Size Run";
                    PrintMatrixContainerBuffer_LT."Date 1" := PostedWhseReceiptLine_LT."Posting Date";
                    PrintMatrixContainerBuffer_LT."Location Code" := PostedWhseReceiptLine_LT."Location Code";
                    PrintMatrixContainerBuffer_LT."Unit of Measure" := PostedWhseReceiptLine_LT."Unit of Measure Code";
                    PrintMatrixContainerBuffer_LT.Description := PostedWhseReceiptLine_LT.Description;
                    PrintMatrixContainerBuffer_LT."Colour Description" := PostedWhseReceiptLine_LT."BET FN Colour Description";
                    PrintMatrixContainerBuffer_LT."No. 2" := PostedWhseReceiptLine_LT."BET FN Item No 2";
                    PrintMatrixContainerBuffer_LT."Source Table" := Database::"Posted Whse. Receipt Line";//FN ROP 14.06.18

                    NextEntryNo_L += 10000;
                    CreatePrintContainerLine_FN(PrintMatrixContainer_PT
                                               , NextEntryNo_L
                                               , PrintMatrixContainerBuffer_LT
                                               , PrintAllSizes_P
                                               , CompressSizes_P           //FN ROP 14.06.18
                                               , QuantityType_L::Quantity  //FN ROP 14.06.18
                                               , false
                                             );
                end;

                CreatePrintContainerEntryLine_FN(PrintMatrixContainer_PT
                                                , PrintMatrixContainerEntry_PT
                                                , PrintMatrixContainer_PT."Document Type"::Invoice
                                                , PostedWhseReceiptLine_LT."No."
                                                , PostedWhseReceiptLine_LT."Line No."
                                                );

                // Menge eintragen
                QuantityBuffer_L := PostedWhseReceiptLine_LT.Quantity;

                PrintMatrixContainer_PT.Get(PrintMatrixContainer_PT."Entry No.");

                AddQuantity_FN(PrintMatrixContainer_PT, PostedWhseReceiptLine_LT."BET FN Size", QuantityBuffer_L);

                // Beträge erhöhen
                PrintMatrixContainer_PT.Amount += PostedWhseReceiptLine_LT."BET FN Amount";

                PrintMatrixContainer_PT.Modify();
            until PostedWhseReceiptLine_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure FillPrintContainerFromT38_FN(PurchaseHeader_PT: Record "Purchase Header"; var PrintMatrixContainer_PT: Record "BET FN Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "BET FN Print Matrix Cntr Ent"; QuantityType_P: Option Quantity,"Outstanding Quantity"; PrintAllSizes_P: Boolean; CompressSizes_P: Boolean; PrintReferenceSize_P: Boolean)
    var
        TempPurchaseLine_LTT: Record "Purchase Line" temporary;
        TempVATAmountLine_LTT: Record "VAT Amount Line" temporary;
        PrintMatrixContainerBuffer_LT: Record "BET FN Print Matrix Container";
        PurchPost_LC: Codeunit "Purch.-Post";
        RecRef_LTR: RecordRef;
        NextEntryNo_L: Integer;
        QuantityBuffer_L: Decimal;
        CreateNewLine_L: Boolean;
        CountryCode_L: Code[10];
    begin
        PrintMatrixContainer_PT.Reset();
        if PrintMatrixContainer_PT.FindLast() then
            NextEntryNo_L := PrintMatrixContainer_PT."Entry No.";

        Clear(TempPurchaseLine_LTT);
        Clear(PurchPost_LC);
        TempPurchaseLine_LTT.DeleteAll();
        TempVATAmountLine_LTT.DeleteAll();
        PurchPost_LC.GetPurchLines(PurchaseHeader_PT, TempPurchaseLine_LTT, 0);
        TempPurchaseLine_LTT.CalcVATAmountLines(0, PurchaseHeader_PT, TempPurchaseLine_LTT, TempVATAmountLine_LTT);
        TempPurchaseLine_LTT.UpdateVATOnLines(0, PurchaseHeader_PT, TempPurchaseLine_LTT, TempVATAmountLine_LTT);

        //FN ROP 28.06.18...
        RecRef_LTR.GetTable(PurchaseHeader_PT);
        CountryCode_L := GetCountryForSizeTranslation_FN(RecRef_LTR);
        // ...FN ROP 28.06.18

        if TempPurchaseLine_LTT.Find('-') then
            repeat
                if TempPurchaseLine_LTT.Type = TempPurchaseLine_LTT.Type::Item then begin
                    // bestehende Zeilen nach Aggregierungskriterien filtern (mindestens alle Felder die in Bericht ausgegeben werden, außer Größen und Mengen)
                    PrintMatrixContainer_PT.Reset();
                    PrintMatrixContainer_PT.SetRange("Document Type", TempPurchaseLine_LTT."Document Type");
                    PrintMatrixContainer_PT.SetRange("Document No.", TempPurchaseLine_LTT."Document No.");
                    PrintMatrixContainer_PT.SetRange(Type, TempPurchaseLine_LTT.Type);
                    PrintMatrixContainer_PT.SetRange("No.", TempPurchaseLine_LTT."No.");

                    PrintMatrixContainer_PT.SetRange(Colour, TempPurchaseLine_LTT."BET FN Colour");
                    PrintMatrixContainer_PT.SetRange("Size Run", TempPurchaseLine_LTT."BET FN Size Run");
                    PrintMatrixContainer_PT.SetRange("Date 1", TempPurchaseLine_LTT."Expected Receipt Date");
                    PrintMatrixContainer_PT.SetRange(Price, TempPurchaseLine_LTT."Direct Unit Cost");
                    PrintMatrixContainer_PT.SetRange("Line Discount %", TempPurchaseLine_LTT."Line Discount %");
                    PrintMatrixContainer_PT.SetRange("Location Code", TempPurchaseLine_LTT."Location Code");
                    PrintMatrixContainer_PT.SetRange("VAT Calculation Type", TempPurchaseLine_LTT."VAT Calculation Type");
                    PrintMatrixContainer_PT.SetRange("VAT Identifier", TempPurchaseLine_LTT."VAT Identifier");

                    if PrintMatrixContainer_PT.FindFirst() then
                        CreateNewLine_L := false
                    else
                        CreateNewLine_L := true;
                end else
                    CreateNewLine_L := true;

                if CreateNewLine_L then begin
                    // neue Zeile anlegen
                    Clear(PrintMatrixContainerBuffer_LT);
                    PrintMatrixContainerBuffer_LT."Document Type" := TempPurchaseLine_LTT."Document Type";
                    PrintMatrixContainerBuffer_LT."Document No." := TempPurchaseLine_LTT."Document No.";
                    PrintMatrixContainerBuffer_LT.Type := TempPurchaseLine_LTT.Type;
                    PrintMatrixContainerBuffer_LT."No." := TempPurchaseLine_LTT."No.";
                    PrintMatrixContainerBuffer_LT.Colour := TempPurchaseLine_LTT."BET FN Colour";
                    PrintMatrixContainerBuffer_LT."Statistic Colour Code" := TempPurchaseLine_LTT."BET FN Statistic Colour Code";  // BEDAV USC 16.10.15
                    PrintMatrixContainerBuffer_LT."Size Run" := TempPurchaseLine_LTT."BET FN Size Run";
                    PrintMatrixContainerBuffer_LT."Date 1" := TempPurchaseLine_LTT."Expected Receipt Date";
                    PrintMatrixContainerBuffer_LT.Price := TempPurchaseLine_LTT."Direct Unit Cost";
                    PrintMatrixContainerBuffer_LT."Line Discount %" := TempPurchaseLine_LTT."Line Discount %";
                    PrintMatrixContainerBuffer_LT."Location Code" := TempPurchaseLine_LTT."Location Code";
                    PrintMatrixContainerBuffer_LT.Description := TempPurchaseLine_LTT.Description;
                    PrintMatrixContainerBuffer_LT."Description 2" := TempPurchaseLine_LTT."Description 2";
                    PrintMatrixContainerBuffer_LT."Unit of Measure" := TempPurchaseLine_LTT."Unit of Measure";
                    PrintMatrixContainerBuffer_LT."Allow Invoice Disc." := TempPurchaseLine_LTT."Allow Invoice Disc.";
                    PrintMatrixContainerBuffer_LT."Lot Code" := TempPurchaseLine_LTT."BET FN Lot Code";
                    PrintMatrixContainerBuffer_LT."Lot Quantity" := TempPurchaseLine_LTT."BET FN Lot Quantity";
                    PrintMatrixContainerBuffer_LT."VAT Calculation Type" := TempPurchaseLine_LTT."VAT Calculation Type";
                    PrintMatrixContainerBuffer_LT."VAT Identifier" := TempPurchaseLine_LTT."VAT Identifier";
                    PrintMatrixContainerBuffer_LT."Colour Description" := TempPurchaseLine_LTT."BET FN Colour Description";
                    PrintMatrixContainerBuffer_LT."No. 2" := TempPurchaseLine_LTT."BET FN No 2";
                    PrintMatrixContainerBuffer_LT."Source Table" := Database::"Purchase Line";//FN ROP 15.06.18
                    PrintMatrixContainerBuffer_LT."Country/Region Ref.Size Code" := CountryCode_L;//FN ROP 28.06.18

                    NextEntryNo_L += 10000;
                    CreatePrintContainerLine_FN(PrintMatrixContainer_PT
                                                , NextEntryNo_L
                                                , PrintMatrixContainerBuffer_LT
                                                , PrintAllSizes_P
                                                , CompressSizes_P
                                                , QuantityType_P::Quantity
                                                , PrintReferenceSize_P
                                                );
                end;

                CreatePrintContainerEntryLine_FN(PrintMatrixContainer_PT,
                                                 PrintMatrixContainerEntry_PT,
                                                 TempPurchaseLine_LTT."Document Type",
                                                 TempPurchaseLine_LTT."Document No.",
                                                 TempPurchaseLine_LTT."Line No.");

                // Menge eintragen
                InsertQuanitiy_FN(QuantityType_P, PrintMatrixContainer_PT, TempPurchaseLine_LTT, QuantityBuffer_L);

                PrintMatrixContainer_PT.Get(PrintMatrixContainer_PT."Entry No.");
                if PrintMatrixContainer_PT.Type = PrintMatrixContainer_PT.Type::Item then
                    AddQuantity_FN(PrintMatrixContainer_PT, TempPurchaseLine_LTT."BET FN Size", QuantityBuffer_L)
                else begin
                    PrintMatrixContainer_PT."Quantity 1" := QuantityBuffer_L;
                    PrintMatrixContainer_PT.Sum := QuantityBuffer_L;
                end;

                // Beträge erhöhen
                // FN TB 13.06.14 ...
                PrintMatrixContainer_PT."Amount incl. VAT" += TempPurchaseLine_LTT."Amount Including VAT";
                PrintMatrixContainer_PT."Inv. Discount Amount" += TempPurchaseLine_LTT."Inv. Discount Amount";
                PrintMatrixContainer_PT.Amount += TempPurchaseLine_LTT.Amount;
                PrintMatrixContainer_PT."Line Amount" += TempPurchaseLine_LTT."Line Amount";
                // ... FN TB 13.06.14

                PrintMatrixContainer_PT.Modify();

            until TempPurchaseLine_LTT.Next() = 0;
        // ... FN TB 26.05.14
    end;

    [Scope('OnPrem')]
    procedure IC_FillPrintContainerFromT38_FN(PurchaseHeader_PT: Record "Purchase Header"; CompanyName_P: Text[30]; var PrintMatrixContainer_PT: Record "BET FN Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "BET FN Print Matrix Cntr Ent"; QuantityType_P: Option Quantity,"Outstanding Quantity")
    var
        PurchaseLine_LT: Record "Purchase Line";
        PrintContainerCompSetup_LT: Record "BET FN Print Container Setup";
        PrintMatrixContainerBuffer_LT: Record "BET FN Print Matrix Container";
        RecRef_LTR: RecordRef;
        FieldRef_L: FieldRef;
        NextEntryNo_L: Integer;
        i_L: Integer;
        QuantityBuffer_L: Decimal;
        SizeCount_L: Integer;
        SizeBuffer_L: Code[10];
        DecimalBuffer_L: Decimal;
    begin
        PrintContainerCompSetup_LT.ChangeCompany(CompanyName_P);
        PrintContainerCompSetup_LT.Get();

        PurchaseLine_LT.Reset();
        PurchaseLine_LT.ChangeCompany(CompanyName_P);
        PurchaseLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
        PurchaseLine_LT.SetRange("Document Type", PurchaseHeader_PT."Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseHeader_PT."No.");
        if PurchaseLine_LT.Find('-') then
            repeat
                PrintMatrixContainer_PT.Reset();
                PrintMatrixContainer_PT.SetRange("Document Type", PurchaseLine_LT."Document Type");
                PrintMatrixContainer_PT.SetRange("Document No.", PurchaseLine_LT."Document No.");
                PrintMatrixContainer_PT.SetRange(Type, PurchaseLine_LT.Type);


                if PrintContainerCompSetup_LT."Purch. Order Item No. Compr." then
                    PrintMatrixContainer_PT.SetRange("No.", PurchaseLine_LT."No.");

                if PrintContainerCompSetup_LT."Purch. Order Colour Compr." then
                    PrintMatrixContainer_PT.SetRange(Colour, PurchaseLine_LT."BET FN Colour");

                if PrintContainerCompSetup_LT."Purch. Order Size Run Compr." then
                    PrintMatrixContainer_PT.SetRange("Size Run", PurchaseLine_LT."BET FN Size Run");

                if PrintContainerCompSetup_LT."Purch. Order Date Compr." then
                    PrintMatrixContainer_PT.SetRange("Date 1", PurchaseLine_LT."Expected Receipt Date");

                if PrintContainerCompSetup_LT."Purch. Order Price Compr." then
                    PrintMatrixContainer_PT.SetRange(Price, PurchaseLine_LT."Direct Unit Cost");

                if PrintContainerCompSetup_LT."Purch. Order Line Disc.%Compr." then
                    PrintMatrixContainer_PT.SetRange("Line Discount %", PurchaseLine_LT."Line Discount %");

                if PrintContainerCompSetup_LT."Purch. Order Location Compr." then
                    PrintMatrixContainer_PT.SetRange("Location Code", PurchaseLine_LT."Location Code");

                if PrintContainerCompSetup_LT."Purch. Unit of Measure" then
                    PrintMatrixContainer_PT.SetRange("Unit of Measure", PurchaseLine_LT."Unit of Measure");

                if not PrintMatrixContainer_PT.FindFirst() or
                   (PurchaseLine_LT.Type = PurchaseLine_LT.Type::" ") or
                   (PurchaseLine_LT.Type = PurchaseLine_LT.Type::"Charge (Item)")
                then begin

                    Clear(PrintMatrixContainerBuffer_LT);
                    PrintMatrixContainerBuffer_LT."Document Type" := PurchaseLine_LT."Document Type";
                    PrintMatrixContainerBuffer_LT."Document No." := PurchaseLine_LT."Document No.";
                    PrintMatrixContainerBuffer_LT.Type := PurchaseLine_LT.Type;
                    PrintMatrixContainerBuffer_LT."No." := PurchaseLine_LT."No.";
                    PrintMatrixContainerBuffer_LT.Colour := PurchaseLine_LT."BET FN Colour";
                    PrintMatrixContainerBuffer_LT."Statistic Colour Code" := PurchaseLine_LT."BET FN Statistic Colour Code";  // BEDAV USC 16.10.15
                    PrintMatrixContainerBuffer_LT."Size Run" := PurchaseLine_LT."BET FN Size Run";
                    PrintMatrixContainerBuffer_LT."Date 1" := PurchaseLine_LT."Expected Receipt Date";
                    PrintMatrixContainerBuffer_LT.Price := PurchaseLine_LT."Direct Unit Cost";
                    PrintMatrixContainerBuffer_LT."Line Discount %" := PurchaseLine_LT."Line Discount %";
                    PrintMatrixContainerBuffer_LT."Location Code" := PurchaseLine_LT."Location Code";
                    PrintMatrixContainerBuffer_LT.Description := PurchaseLine_LT.Description;
                    PrintMatrixContainerBuffer_LT."Unit of Measure" := PurchaseLine_LT."Unit of Measure";
                    PrintMatrixContainerBuffer_LT."Colour Description" := PurchaseLine_LT."BET FN Colour Description";
                    PrintMatrixContainerBuffer_LT."No. 2" := PurchaseLine_LT."BET FN No 2";
                    PrintMatrixContainerBuffer_LT."Source Table" := Database::"Purchase Line";

                    NextEntryNo_L += 10000;
                    CreatePrintContainerLine_FN(PrintMatrixContainer_PT
                                                , NextEntryNo_L
                                                , PrintMatrixContainerBuffer_LT
                                                , false
                                                , false                    //FN ROP 14.06.18
                                                , QuantityType_P           //FN ROP 14.06.18
                                                , false
                                              );

                end;

                CreatePrintContainerEntryLine_FN(PrintMatrixContainer_PT
                                                 , PrintMatrixContainerEntry_PT
                                                 , PurchaseLine_LT."Document Type"
                                                 , PurchaseLine_LT."Document No."
                                                 , PurchaseLine_LT."Line No.");


                if PurchaseLine_LT.Type <> PurchaseLine_LT.Type::" " then begin
                    QuantityBuffer_L := 0;
                    case QuantityType_P of
                        QuantityType_P::Quantity:
                            QuantityBuffer_L := PurchaseLine_LT.Quantity;

                        QuantityType_P::"Outstanding Quantity":
                            QuantityBuffer_L := PurchaseLine_LT."Outstanding Quantity";
                    end;

                    SizeCount_L := 0;

                    PrintMatrixContainer_PT.Get(PrintMatrixContainer_PT."Entry No.");
                    RecRef_LTR.GetTable(PrintMatrixContainer_PT);

                    for i_L := PrintMatrixContainer_PT.FieldNo(PrintMatrixContainer_PT."Size 1") to
                               //FN ROP 07.06.18...
                               PrintMatrixContainer_PT.FieldNo(PrintMatrixContainer_PT."Size 40")
                    //statt:PrintMatrixContainer_PT.FieldNo(PrintMatrixContainer_PT."Size 20")
                    // ...FN ROP 07.06.18
                    do begin
                        SizeCount_L := SizeCount_L + 1;
                        SizeBuffer_L := '';
                        SizeBuffer_L := Format(RecRef_LTR.Field(i_L));
                        if SizeBuffer_L = PurchaseLine_LT."BET FN Size" then// begin
                            //FN ROP 07.06.18...
                            i_L := PrintMatrixContainer_PT.FieldNo(PrintMatrixContainer_PT."Size 40");
                        //statt:i_L := PrintMatrixContainer_PT.FieldNo(PrintMatrixContainer_PT."Size 20");
                        // ...FN ROP 07.06.18
                        //end;
                    end;

                    DecimalBuffer_L := 0;
                    Evaluate(DecimalBuffer_L, Format(RecRef_LTR.Field(100 + SizeCount_L)));

                    FieldRef_L := RecRef_LTR.Field(100 + SizeCount_L);
                    FieldRef_L.Value(DecimalBuffer_L + QuantityBuffer_L);

                    // Summe
                    DecimalBuffer_L := 0;
                    Evaluate(DecimalBuffer_L, Format(RecRef_LTR.Field(1000)));
                    FieldRef_L := RecRef_LTR.Field(1000);
                    FieldRef_L.Value(DecimalBuffer_L + QuantityBuffer_L);

                    RecRef_LTR.Modify();
                end;

            until PurchaseLine_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure FillPrintContainerFromT38RetOr_FN(PurchaseHeader_PT: Record "Purchase Header"; var PrintMatrixContainer_PT: Record "BET FN Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "BET FN Print Matrix Cntr Ent"; PrintAllSizes_P: Boolean; CompressSizes_P: Boolean)
    var
        PrintMatrixContainerBuffer_LT: Record "BET FN Print Matrix Container";
        TempPurchaseLine_LTT: Record "Purchase Line" temporary;
        TempVATAmountLine_LTT: Record "VAT Amount Line" temporary;
        PurchPost_LC: Codeunit "Purch.-Post";
        NextEntryNo_L: Integer;
        QuantityBuffer_L: Decimal;
        CreateNewLine_L: Boolean;
        QuantityType_L: Option Quantity,"Outstanding Quantity";
    begin
        PrintMatrixContainer_PT.Reset();
        if PrintMatrixContainer_PT.FindLast() then
            NextEntryNo_L := PrintMatrixContainer_PT."Entry No.";

        //PrintContainerCompSetup_LT.GET;

        Clear(TempPurchaseLine_LTT);
        Clear(PurchPost_LC);
        TempPurchaseLine_LTT.DeleteAll();
        TempVATAmountLine_LTT.DeleteAll();
        PurchPost_LC.GetPurchLines(PurchaseHeader_PT, TempPurchaseLine_LTT, 0);
        TempPurchaseLine_LTT.CalcVATAmountLines(0, PurchaseHeader_PT, TempPurchaseLine_LTT, TempVATAmountLine_LTT);
        TempPurchaseLine_LTT.UpdateVATOnLines(0, PurchaseHeader_PT, TempPurchaseLine_LTT, TempVATAmountLine_LTT);

        if TempPurchaseLine_LTT.Find('-') then
            repeat
                if TempPurchaseLine_LTT.Type = TempPurchaseLine_LTT.Type::Item then begin
                    // bestehende Zeilen nach Aggregierungskriterien filtern (mindestens alle Felder die in Bericht ausgegeben werden, außer Größen und Mengen)
                    PrintMatrixContainer_PT.Reset();
                    PrintMatrixContainer_PT.SetRange("Document Type", TempPurchaseLine_LTT."Document Type");
                    PrintMatrixContainer_PT.SetRange("Document No.", TempPurchaseLine_LTT."Document No.");
                    PrintMatrixContainer_PT.SetRange(Type, TempPurchaseLine_LTT.Type);

                    PrintMatrixContainer_PT.SetRange("No.", TempPurchaseLine_LTT."No.");
                    PrintMatrixContainer_PT.SetRange(Colour, TempPurchaseLine_LTT."BET FN Colour");
                    PrintMatrixContainer_PT.SetRange("Size Run", TempPurchaseLine_LTT."BET FN Size Run");
                    PrintMatrixContainer_PT.SetRange(Price, TempPurchaseLine_LTT."Direct Unit Cost");
                    PrintMatrixContainer_PT.SetRange("Line Discount %", TempPurchaseLine_LTT."Line Discount %");
                    PrintMatrixContainer_PT.SetRange("Location Code", TempPurchaseLine_LTT."Location Code");
                    PrintMatrixContainer_PT.SetRange("Reason Code", TempPurchaseLine_LTT."Return Reason Code");

                    if PrintMatrixContainer_PT.FindFirst() then
                        CreateNewLine_L := false
                    else
                        CreateNewLine_L := true;
                end else
                    CreateNewLine_L := true;

                if CreateNewLine_L then begin
                    // neue Zeile anlegen
                    Clear(PrintMatrixContainerBuffer_LT);
                    PrintMatrixContainerBuffer_LT."Document Type" := TempPurchaseLine_LTT."Document Type";
                    PrintMatrixContainerBuffer_LT."Document No." := TempPurchaseLine_LTT."Document No.";
                    PrintMatrixContainerBuffer_LT.Type := TempPurchaseLine_LTT.Type;
                    PrintMatrixContainerBuffer_LT."No." := TempPurchaseLine_LTT."No.";
                    PrintMatrixContainerBuffer_LT.Colour := TempPurchaseLine_LTT."BET FN Colour";
                    PrintMatrixContainerBuffer_LT."Statistic Colour Code" := TempPurchaseLine_LTT."BET FN Statistic Colour Code";  // BEDAV USC 16.10.15
                    PrintMatrixContainerBuffer_LT."Size Run" := TempPurchaseLine_LTT."BET FN Size Run";
                    PrintMatrixContainerBuffer_LT.Price := TempPurchaseLine_LTT."Direct Unit Cost";
                    PrintMatrixContainerBuffer_LT."Line Discount %" := TempPurchaseLine_LTT."Line Discount %";
                    PrintMatrixContainerBuffer_LT."Location Code" := TempPurchaseLine_LTT."Location Code";
                    PrintMatrixContainerBuffer_LT.Description := TempPurchaseLine_LTT.Description;
                    PrintMatrixContainerBuffer_LT."Reason Code" := TempPurchaseLine_LTT."Return Reason Code";
                    PrintMatrixContainerBuffer_LT."Colour Description" := TempPurchaseLine_LTT."BET FN Colour Description";
                    PrintMatrixContainerBuffer_LT."Unit of Measure" := TempPurchaseLine_LTT."Unit of Measure";
                    PrintMatrixContainerBuffer_LT."No. 2" := TempPurchaseLine_LTT."BET FN No 2";
                    PrintMatrixContainerBuffer_LT."Source Table" := Database::"Purchase Line";

                    NextEntryNo_L += 10000;
                    CreatePrintContainerLine_FN(PrintMatrixContainer_PT
                                               , NextEntryNo_L
                                               , PrintMatrixContainerBuffer_LT
                                               , PrintAllSizes_P
                                               , CompressSizes_P           //FN ROP 14.06.18
                                               , QuantityType_L::Quantity  //FN ROP 14.06.18
                                               , false
                                             );
                end;

                CreatePrintContainerEntryLine_FN(PrintMatrixContainer_PT
                                                , PrintMatrixContainerEntry_PT
                                                , TempPurchaseLine_LTT."Document Type"
                                                , TempPurchaseLine_LTT."Document No."
                                                , TempPurchaseLine_LTT."Line No.");

                // Menge eintragen
                QuantityBuffer_L := TempPurchaseLine_LTT.Quantity;

                PrintMatrixContainer_PT.Get(PrintMatrixContainer_PT."Entry No.");
                if PrintMatrixContainer_PT.Type = PrintMatrixContainer_PT.Type::Item then
                    AddQuantity_FN(PrintMatrixContainer_PT, TempPurchaseLine_LTT."BET FN Size", QuantityBuffer_L)
                else begin
                    PrintMatrixContainer_PT."Quantity 1" := QuantityBuffer_L;
                    PrintMatrixContainer_PT.Sum := QuantityBuffer_L;
                end;

                // Beträge erhöhen
                PrintMatrixContainer_PT."Amount incl. VAT" += TempPurchaseLine_LTT."Amount Including VAT";
                PrintMatrixContainer_PT."Inv. Discount Amount" += TempPurchaseLine_LTT."Inv. Discount Amount";
                PrintMatrixContainer_PT.Amount += TempPurchaseLine_LTT.Amount;
                PrintMatrixContainer_PT."Line Amount" += TempPurchaseLine_LTT."Line Amount";

                PrintMatrixContainer_PT.Modify();
            until TempPurchaseLine_LTT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure FillPrintContainerFromT122_FN(PurchaseInvoiceHeader_PT: Record "Purch. Inv. Header"; var PrintMatrixContainer_PT: Record "BET FN Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "BET FN Print Matrix Cntr Ent")
    var
        PrintContainerCompSetup_LT: Record "BET FN Print Container Setup";
        PrintMatrixContainerBuffer_LT: Record "BET FN Print Matrix Container";
        PurchaseInvoiceLine_LT: Record "Purch. Inv. Line";
        RecRef_LTR: RecordRef;
        FieldRef_L: FieldRef;
        SizeBuffer_L: Code[10];
        DecimalBuffer_L: Decimal;
        QuantityBuffer_L: Decimal;
        PrintMatrixContDocType_LE: Enum "BET FN Print Mtx Cnt Doc Typ";
        i_L: Integer;
        NextEntryNo_L: Integer;
        SizeCount_L: Integer;
        QuantityType_L: Option Quantity,"Outstanding Quantity";
    begin
        PrintContainerCompSetup_LT.Get();

        PurchaseInvoiceLine_LT.Reset();
        PurchaseInvoiceLine_LT.SetRange("Document No.", PurchaseInvoiceHeader_PT."No.");
        if PurchaseInvoiceLine_LT.Find('-') then
            repeat
                PrintMatrixContainer_PT.Reset();
                PrintMatrixContainer_PT.SetRange("Document Type", PrintMatrixContainer_PT."Document Type"::Invoice);
                PrintMatrixContainer_PT.SetRange("Document No.", PurchaseInvoiceLine_LT."Document No.");
                PrintMatrixContainer_PT.SetRange(Type, PurchaseInvoiceLine_LT.Type);

                if PrintContainerCompSetup_LT."Purch Invoice Item No. Compr." then
                    PrintMatrixContainer_PT.SetRange("No.", PurchaseInvoiceLine_LT."No.");

                if PrintContainerCompSetup_LT."Purch Invoice Colour Compr." then
                    PrintMatrixContainer_PT.SetRange(Colour, PurchaseInvoiceLine_LT."BET FN Colour");

                if PrintContainerCompSetup_LT."Purch Invoice Size Run Compr." then
                    PrintMatrixContainer_PT.SetRange("Size Run", PurchaseInvoiceLine_LT."BET FN Size Run");

                if PrintContainerCompSetup_LT."Purch Invoice Price Compr." then
                    PrintMatrixContainer_PT.SetRange(Price, PurchaseInvoiceLine_LT."Direct Unit Cost");

                if PrintContainerCompSetup_LT."Purch Invoice Order Compr." then
                    PrintMatrixContainer_PT.SetRange("Order No.", PurchaseInvoiceLine_LT."Order No.");

                if PrintContainerCompSetup_LT."Purch Invoice LineDisc.%Compr." then
                    PrintMatrixContainer_PT.SetRange("Line Discount %", PurchaseInvoiceLine_LT."Line Discount %");

                if not PrintMatrixContainer_PT.FindFirst() or
                   (PurchaseInvoiceLine_LT.Type = PurchaseInvoiceLine_LT.Type::" ") or
                   (PurchaseInvoiceLine_LT.Type = PurchaseInvoiceLine_LT.Type::"Charge (Item)")
                then begin

                    Clear(PrintMatrixContainerBuffer_LT);
                    PrintMatrixContainerBuffer_LT."Document Type" := PrintMatrixContainerBuffer_LT."Document Type"::Invoice;
                    PrintMatrixContainerBuffer_LT."Document No." := PurchaseInvoiceLine_LT."Document No.";
                    PrintMatrixContainerBuffer_LT.Type := PurchaseInvoiceLine_LT.Type;
                    PrintMatrixContainerBuffer_LT."No." := PurchaseInvoiceLine_LT."No.";
                    PrintMatrixContainerBuffer_LT.Colour := PurchaseInvoiceLine_LT."BET FN Colour";
                    PrintMatrixContainerBuffer_LT."Statistic Colour Code" := PurchaseInvoiceLine_LT."BET FN Statistic Colour Code";  // BEDAV USC 16.10.15
                    PrintMatrixContainerBuffer_LT."Size Run" := PurchaseInvoiceLine_LT."BET FN Size Run";
                    PrintMatrixContainerBuffer_LT.Price := PurchaseInvoiceLine_LT."Direct Unit Cost";
                    PrintMatrixContainerBuffer_LT."Line Discount %" := PurchaseInvoiceLine_LT."Line Discount %";
                    PrintMatrixContainerBuffer_LT."Location Code" := PurchaseInvoiceLine_LT."Location Code";
                    PrintMatrixContainerBuffer_LT.Description := PurchaseInvoiceLine_LT.Description;
                    PrintMatrixContainerBuffer_LT."Order No." := PurchaseInvoiceLine_LT."Order No.";
                    PrintMatrixContainerBuffer_LT."Unit of Measure" := PurchaseInvoiceLine_LT."Unit of Measure";
                    PrintMatrixContainerBuffer_LT."No. 2" := PurchaseInvoiceLine_LT."BET FN No 2";
                    PrintMatrixContainerBuffer_LT."Source Table" := Database::"Purch. Inv. Line";//FN ROP 14.06.18

                    NextEntryNo_L += 10000;
                    CreatePrintContainerLine_FN(PrintMatrixContainer_PT
                                               , NextEntryNo_L
                                               , PrintMatrixContainerBuffer_LT
                                               , false
                                               , false                     //FN ROP 14.06.18
                                               , QuantityType_L::Quantity  //FN ROP 14.06.18
                                               , false
                                              );

                end;

                CreatePrintContainerEntryLine_FN(PrintMatrixContainer_PT
                                                , PrintMatrixContainerEntry_PT,
                                                PrintMatrixContDocType_LE::Invoice // Invoice
                                                , PurchaseInvoiceLine_LT."Document No."
                                                , PurchaseInvoiceLine_LT."Line No."
                                                );


                if PurchaseInvoiceLine_LT.Type <> PurchaseInvoiceLine_LT.Type::" " then begin
                    QuantityBuffer_L := 0;
                    QuantityBuffer_L := PurchaseInvoiceLine_LT.Quantity;

                    SizeCount_L := 0;

                    PrintMatrixContainer_PT.Get(PrintMatrixContainer_PT."Entry No.");
                    RecRef_LTR.GetTable(PrintMatrixContainer_PT);

                    for i_L := PrintMatrixContainer_PT.FieldNo(PrintMatrixContainer_PT."Size 1") to
                               //FN ROP 07.06.18...
                               PrintMatrixContainer_PT.FieldNo(PrintMatrixContainer_PT."Size 40")
                    //statt:PrintMatrixContainer_PT.FieldNo(PrintMatrixContainer_PT."Size 20")
                    // ...FN ROP 07.06.18
                    do begin
                        SizeCount_L := SizeCount_L + 1;
                        SizeBuffer_L := '';
                        SizeBuffer_L := Format(RecRef_LTR.Field(i_L));
                        if SizeBuffer_L = PurchaseInvoiceLine_LT."BET FN Size" then
                            //FN ROP 07.06.18...
                            i_L := PrintMatrixContainer_PT.FieldNo(PrintMatrixContainer_PT."Size 40");
                        //statt:i_L := PrintMatrixContainer_PT.FieldNo(PrintMatrixContainer_PT."Size 20");
                        // ...FN ROP 07.06.18
                    end;

                    DecimalBuffer_L := 0;
                    Evaluate(DecimalBuffer_L, Format(RecRef_LTR.Field(100 + SizeCount_L)));

                    FieldRef_L := RecRef_LTR.Field(100 + SizeCount_L);
                    FieldRef_L.Value(DecimalBuffer_L + QuantityBuffer_L);

                    // Summe
                    DecimalBuffer_L := 0;
                    Evaluate(DecimalBuffer_L, Format(RecRef_LTR.Field(1000)));
                    FieldRef_L := RecRef_LTR.Field(1000);
                    FieldRef_L.Value(DecimalBuffer_L + QuantityBuffer_L);

                    RecRef_LTR.Modify();
                end;

            until PurchaseInvoiceLine_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure FillPrintContainerFromT124_FN(PurchCrMemoHdr_PT: Record "Purch. Cr. Memo Hdr."; var PrintMatrixContainer_PT: Record "BET FN Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "BET FN Print Matrix Cntr Ent"; PrintAllSizes_P: Boolean; CompressSizes_P: Boolean; PrintReferenceSize_P: Boolean)
    var
        PrintMatrixContainerBuffer_LT: Record "BET FN Print Matrix Container";
        PurchCrMemoLine_LT: Record "Purch. Cr. Memo Line";
        Vendor_LT: Record Vendor;
        CreateNewLine_L: Boolean;
        QuantityBuffer_L: Decimal;
        PrintMatrixContDocType_LE: Enum "BET FN Print Mtx Cnt Doc Typ";
        NextEntryNo_L: Integer;
        QuantityType_L: Option Quantity,"Outstanding Quantity";
    begin
        PrintMatrixContainer_PT.Reset();
        if PrintMatrixContainer_PT.FindLast() then
            NextEntryNo_L := PrintMatrixContainer_PT."Entry No.";

        //PrintContainerCompSetup_LT.GET;

        //FN ROP 28.06.18...
        Clear(Vendor_LT);
        if Vendor_LT.Get(PurchCrMemoHdr_PT."Buy-from Vendor No.") then;
        // ...FN ROP 28.06.18

        PurchCrMemoLine_LT.Reset();
        PurchCrMemoLine_LT.SetRange("Document No.", PurchCrMemoHdr_PT."No.");
        if PurchCrMemoLine_LT.Find('-') then
            repeat
                if PurchCrMemoLine_LT.Type = PurchCrMemoLine_LT.Type::Item then begin
                    // bestehende Zeilen nach Aggregierungskriterien filtern (mindestens alle Felder die in Bericht ausgegeben werden, außer Größen und Mengen)
                    PrintMatrixContainer_PT.Reset();
                    PrintMatrixContainer_PT.SetRange("Document Type", PrintMatrixContainer_PT."Document Type"::"Credit Memo");
                    PrintMatrixContainer_PT.SetRange("Document No.", PurchCrMemoLine_LT."Document No.");
                    PrintMatrixContainer_PT.SetRange(Type, PurchCrMemoLine_LT.Type);

                    PrintMatrixContainer_PT.SetRange("No.", PurchCrMemoLine_LT."No.");
                    PrintMatrixContainer_PT.SetRange(Colour, PurchCrMemoLine_LT."BET FN Colour");
                    PrintMatrixContainer_PT.SetRange("Size Run", PurchCrMemoLine_LT."BET FN Size Run");
                    PrintMatrixContainer_PT.SetRange(Price, PurchCrMemoLine_LT."Direct Unit Cost");
                    PrintMatrixContainer_PT.SetRange("Line Discount %", PurchCrMemoLine_LT."Line Discount %");
                    PrintMatrixContainer_PT.SetRange("Reason Code", PurchCrMemoLine_LT."Return Reason Code");
                    PrintMatrixContainer_PT.SetRange("Return Receipt No.", PurchCrMemoLine_LT."BET FN Return Shipment No FN");

                    if PrintMatrixContainer_PT.FindFirst() then
                        CreateNewLine_L := false
                    else
                        CreateNewLine_L := true;
                end else
                    CreateNewLine_L := true;

                if CreateNewLine_L then begin
                    // neue Zeile anlegen
                    Clear(PrintMatrixContainerBuffer_LT);
                    PrintMatrixContainerBuffer_LT."Document Type" := PrintMatrixContainerBuffer_LT."Document Type"::"Credit Memo";
                    PrintMatrixContainerBuffer_LT."Document No." := PurchCrMemoLine_LT."Document No.";
                    PrintMatrixContainerBuffer_LT.Type := PurchCrMemoLine_LT.Type;
                    PrintMatrixContainerBuffer_LT."No." := PurchCrMemoLine_LT."No.";
                    PrintMatrixContainerBuffer_LT.Colour := PurchCrMemoLine_LT."BET FN Colour";
                    PrintMatrixContainerBuffer_LT."Statistic Colour Code" := PurchCrMemoLine_LT."BET FN Statistic Colour Code";  // BEDAV USC 16.10.15
                    PrintMatrixContainerBuffer_LT."Size Run" := PurchCrMemoLine_LT."BET FN Size Run";
                    PrintMatrixContainerBuffer_LT.Price := PurchCrMemoLine_LT."Direct Unit Cost";
                    PrintMatrixContainerBuffer_LT."Line Discount %" := PurchCrMemoLine_LT."Line Discount %";
                    PrintMatrixContainerBuffer_LT."Location Code" := PurchCrMemoLine_LT."Location Code";
                    PrintMatrixContainerBuffer_LT.Description := PurchCrMemoLine_LT.Description;
                    PrintMatrixContainerBuffer_LT."Reason Code" := PurchCrMemoLine_LT."Return Reason Code";
                    PrintMatrixContainerBuffer_LT."Return Receipt No." := PurchCrMemoLine_LT."BET FN Return Shipment No FN";
                    PrintMatrixContainerBuffer_LT."Unit of Measure" := PurchCrMemoLine_LT."Unit of Measure";
                    PrintMatrixContainerBuffer_LT."Colour Description" := PurchCrMemoLine_LT."BET FN Colour Description";
                    PrintMatrixContainerBuffer_LT."No. 2" := PurchCrMemoLine_LT."BET FN No 2";
                    PrintMatrixContainerBuffer_LT."Source Table" := Database::"Purch. Cr. Memo Line";//FN ROP 14.06.18
                    PrintMatrixContainerBuffer_LT."Country/Region Ref.Size Code" := Vendor_LT."Country/Region Code";

                    NextEntryNo_L += 10000;
                    CreatePrintContainerLine_FN(PrintMatrixContainer_PT
                                               , NextEntryNo_L
                                               , PrintMatrixContainerBuffer_LT
                                               , PrintAllSizes_P
                                               , CompressSizes_P           //FN ROP 14.06.18
                                               , QuantityType_L::Quantity  //FN ROP 14.06.18
                                               , PrintReferenceSize_P
                                              );
                end;

                CreatePrintContainerEntryLine_FN(PrintMatrixContainer_PT
                                                , PrintMatrixContainerEntry_PT
                                                , PrintMatrixContDocType_LE::"Credit Memo"  // Credit Memo
                                                , PurchCrMemoLine_LT."Document No."
                                                , PurchCrMemoLine_LT."Line No."
                                                );

                // Menge eintragen
                QuantityBuffer_L := PurchCrMemoLine_LT.Quantity;

                PrintMatrixContainer_PT.Get(PrintMatrixContainer_PT."Entry No.");
                if PrintMatrixContainer_PT.Type = PrintMatrixContainer_PT.Type::Item then
                    AddQuantity_FN(PrintMatrixContainer_PT, PurchCrMemoLine_LT."BET FN Size", QuantityBuffer_L)
                else begin
                    PrintMatrixContainer_PT."Quantity 1" := QuantityBuffer_L;
                    PrintMatrixContainer_PT.Sum := QuantityBuffer_L;
                end;

                // Beträge erhöhen
                PrintMatrixContainer_PT."Amount incl. VAT" += PurchCrMemoLine_LT."Amount Including VAT";
                PrintMatrixContainer_PT."Inv. Discount Amount" += PurchCrMemoLine_LT."Inv. Discount Amount";
                PrintMatrixContainer_PT.Amount += PurchCrMemoLine_LT.Amount;
                PrintMatrixContainer_PT."Line Amount" += PurchCrMemoLine_LT."Line Amount";

                PrintMatrixContainer_PT.Modify();
            until PurchCrMemoLine_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure FillPrintContainerFromT6650_FN(ReturnShipmentHeader_PT: Record "Return Shipment Header"; var PrintMatrixContainer_PT: Record "BET FN Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "BET FN Print Matrix Cntr Ent"; PrintAllSizes_P: Boolean; CompressSizes_P: Boolean)
    var
        ReturnShipmentLine_LT: Record "Return Shipment Line";
        PrintMatrixContainerBuffer_LT: Record "BET FN Print Matrix Container";
        NextEntryNo_L: Integer;
        QuantityBuffer_L: Decimal;
        CreateNewLine_L: Boolean;
        QuantityType_L: Option Quantity,"Outstanding Quantity";
        PrintMatrixContDocType_LE: Enum "BET FN Print Mtx Cnt Doc Typ";
    begin
        //PrintContainerCompSetup_LT.GET;

        ReturnShipmentLine_LT.Reset();
        ReturnShipmentLine_LT.SetRange("Document No.", ReturnShipmentHeader_PT."No.");
        if ReturnShipmentLine_LT.Find('-') then
            repeat
                if ReturnShipmentLine_LT.Type = ReturnShipmentLine_LT.Type::Item then begin
                    PrintMatrixContainer_PT.Reset();
                    PrintMatrixContainer_PT.SetRange("Document Type", PrintMatrixContainer_PT."Document Type"::"Credit Memo");
                    PrintMatrixContainer_PT.SetRange("Document No.", ReturnShipmentLine_LT."Document No.");
                    PrintMatrixContainer_PT.SetRange(Type, ReturnShipmentLine_LT.Type);

                    PrintMatrixContainer_PT.SetRange("No.", ReturnShipmentLine_LT."No.");
                    PrintMatrixContainer_PT.SetRange(Colour, ReturnShipmentLine_LT."BET FN Colour");
                    PrintMatrixContainer_PT.SetRange("Size Run", ReturnShipmentLine_LT."BET FN Size Run");
                    PrintMatrixContainer_PT.SetRange("Reason Code", ReturnShipmentLine_LT."Return Reason Code");
                    PrintMatrixContainer_PT.SetRange("Location Code", ReturnShipmentLine_LT."Location Code");
                    PrintMatrixContainer_PT.SetRange("Unit of Measure", ReturnShipmentLine_LT."Unit of Measure");

                    if PrintMatrixContainer_PT.FindFirst() then
                        CreateNewLine_L := false
                    else
                        CreateNewLine_L := true;
                end else
                    CreateNewLine_L := true;

                if CreateNewLine_L then begin
                    Clear(PrintMatrixContainerBuffer_LT);
                    PrintMatrixContainerBuffer_LT."Document Type" := PrintMatrixContainerBuffer_LT."Document Type"::"Credit Memo";
                    PrintMatrixContainerBuffer_LT."Document No." := ReturnShipmentLine_LT."Document No.";
                    PrintMatrixContainerBuffer_LT.Type := ReturnShipmentLine_LT.Type;
                    PrintMatrixContainerBuffer_LT."No." := ReturnShipmentLine_LT."No.";
                    PrintMatrixContainerBuffer_LT.Colour := ReturnShipmentLine_LT."BET FN Colour";
                    PrintMatrixContainerBuffer_LT."Statistic Colour Code" := ReturnShipmentLine_LT."BET FN Statistic Colour Code";  // BEDAV USC 16.10.15
                    PrintMatrixContainerBuffer_LT."Size Run" := ReturnShipmentLine_LT."BET FN Size Run";
                    PrintMatrixContainerBuffer_LT."Reason Code" := ReturnShipmentLine_LT."Return Reason Code";
                    PrintMatrixContainerBuffer_LT."Location Code" := ReturnShipmentLine_LT."Location Code";
                    PrintMatrixContainerBuffer_LT."Unit of Measure" := ReturnShipmentLine_LT."Unit of Measure";
                    PrintMatrixContainerBuffer_LT.Description := ReturnShipmentLine_LT.Description;
                    PrintMatrixContainerBuffer_LT."Colour Description" := ReturnShipmentLine_LT."BET FN Colour Description";
                    PrintMatrixContainerBuffer_LT."No. 2" := ReturnShipmentLine_LT."BET FN No 2";
                    PrintMatrixContainerBuffer_LT."Source Table" := Database::"Return Shipment Line";//FN ROP 14.06.18

                    NextEntryNo_L += 10000;
                    CreatePrintContainerLine_FN(PrintMatrixContainer_PT
                                               , NextEntryNo_L
                                               , PrintMatrixContainerBuffer_LT
                                               , PrintAllSizes_P
                                               , CompressSizes_P           //FN ROP 14.06.18
                                               , QuantityType_L::Quantity  //FN ROP 14.06.18
                                               , false
                                             );

                end;

                CreatePrintContainerEntryLine_FN(PrintMatrixContainer_PT
                                                , PrintMatrixContainerEntry_PT
                                                , PrintMatrixContDocType_LE::"Credit Memo" // Credit Memo
                                                , ReturnShipmentLine_LT."Document No."
                                                , ReturnShipmentLine_LT."Line No."
                                                );

                // Menge eintragen
                QuantityBuffer_L := ReturnShipmentLine_LT.Quantity;

                PrintMatrixContainer_PT.Get(PrintMatrixContainer_PT."Entry No.");
                if PrintMatrixContainer_PT.Type = PrintMatrixContainer_PT.Type::Item then
                    AddQuantity_FN(PrintMatrixContainer_PT, ReturnShipmentLine_LT."BET FN Size", QuantityBuffer_L)
                else begin
                    PrintMatrixContainer_PT."Quantity 1" := QuantityBuffer_L;
                    PrintMatrixContainer_PT.Sum := QuantityBuffer_L;
                end;

                PrintMatrixContainer_PT.Modify();
            until ReturnShipmentLine_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure FillPrintContainerFromT5079414_FN(PackageHeader_PT: Record "BET FN Package Header"; var PrintMatrixContainer_PT: Record "BET FN Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "BET FN Print Matrix Cntr Ent"; PrintAllSizes_P: Boolean; CompressSizes_P: Boolean)
    var
        PackageLine_LT: Record "BET FN Package Line";
        PrintMatrixContainerBuffer_LT: Record "BET FN Print Matrix Container";
        Item_LT: Record Item;
        NextEntryNo_L: Integer;
        QuantityBuffer_L: Decimal;
        QuantityType_L: Option Quantity,"Outstanding Quantity";
    begin
        // FN TB 24.06.14 ...
        PrintMatrixContainer_PT.Reset();
        if PrintMatrixContainer_PT.FindLast() then
            NextEntryNo_L := PrintMatrixContainer_PT."Entry No.";

        PackageLine_LT.Reset();
        PackageLine_LT.SetRange("Document No.", PackageHeader_PT."No.");
        if PackageLine_LT.Find('-') then
            repeat
                PrintMatrixContainer_PT.Reset();
                PrintMatrixContainer_PT.SetRange("Document Type", PrintMatrixContainer_PT."Document Type"::Order);
                PrintMatrixContainer_PT.SetRange("Document No.", PackageLine_LT."Document No.");
                PrintMatrixContainer_PT.SetRange(Type, PrintMatrixContainer_PT.Type::Item);
                PrintMatrixContainer_PT.SetRange("No.", PackageLine_LT."Item No.");
                PrintMatrixContainer_PT.SetRange(Colour, PackageLine_LT.Colour);
                PrintMatrixContainer_PT.SetRange("Size Run", PackageLine_LT."Size Run");

                if not PrintMatrixContainer_PT.FindFirst() then begin
                    Clear(PrintMatrixContainerBuffer_LT);
                    PrintMatrixContainerBuffer_LT."Document Type" := PrintMatrixContainerBuffer_LT."Document Type"::Order;
                    PrintMatrixContainerBuffer_LT."Document No." := PackageLine_LT."Document No.";
                    PrintMatrixContainerBuffer_LT.Type := PrintMatrixContainerBuffer_LT.Type::Item;

                    PrintMatrixContainerBuffer_LT."No." := PackageLine_LT."Item No.";
                    PrintMatrixContainerBuffer_LT.Colour := PackageLine_LT.Colour;
                    //!!      PrintMatrixContainerBuffer_LT."Statistic Colour Code" := PackageLine_LT."Statistic Colour Code";  // BEDAV USC 16.10.15
                    PrintMatrixContainerBuffer_LT."Size Run" := PackageLine_LT."Size Run";

                    //      PrintMatrixContainerBuffer_LT.Description := PackageLine_LT.Description;
                    PackageLine_LT.CalcFields("Colour Description"); //FN CLI 06.10.15
                    PrintMatrixContainerBuffer_LT."Colour Description" := PackageLine_LT."Colour Description";
                    PrintMatrixContainerBuffer_LT."No. 2" := PackageLine_LT."Item No. 2";

                    //FN LT 17.04.15...
                    Item_LT.Get(PackageLine_LT."Item No.");
                    PrintMatrixContainerBuffer_LT.Description := Item_LT.Description;
                    //...FN LT 17.04.15

                    PrintMatrixContainerBuffer_LT."Source Table" := Database::"BET FN Package Line";//FN ROP 14.06.18

                    NextEntryNo_L += 10000;
                    CreatePrintContainerLine_FN(PrintMatrixContainer_PT
                                                , NextEntryNo_L
                                                , PrintMatrixContainerBuffer_LT
                                                , PrintAllSizes_P
                                                , CompressSizes_P           //FN ROP 14.06.18
                                                , QuantityType_L::Quantity  //FN ROP 14.06.18
                                                , false
                                             );
                end;

                CreatePrintContainerEntryLine_FN(PrintMatrixContainer_PT
                                                , PrintMatrixContainerEntry_PT
                                                , PrintMatrixContainer_PT."Document Type"::Order
                                                , PackageLine_LT."Document No."
                                                , PackageLine_LT."Line No."
                                                );

                // Menge eintragen
                QuantityBuffer_L := PackageLine_LT.Quantity;

                PrintMatrixContainer_PT.Get(PrintMatrixContainer_PT."Entry No.");

                AddQuantity_FN(PrintMatrixContainer_PT, PackageLine_LT.Size, QuantityBuffer_L);

                PrintMatrixContainer_PT.Modify();
            until PackageLine_LT.Next() = 0;
        // ... FN TB 24.06.14
    end;

    [Scope('OnPrem')]
    procedure FillPrintContainerFromT5740_FN(TransferHeader_PT: Record "Transfer Header"; var PrintMatrixContainer_PT: Record "BET FN Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "BET FN Print Matrix Cntr Ent"; PrintAllSizes_P: Boolean; CompressSizes_P: Boolean)
    var
        TransferLine_LT: Record "Transfer Line";
        PrintMatrixContainerBuffer_LT: Record "BET FN Print Matrix Container";
        NextEntryNo_L: Integer;
        QuantityBuffer_L: Decimal;
        QuantityType_L: Option Quantity,"Outstanding Quantity";
    begin
        // FN TB 25.06.14 ...
        PrintMatrixContainer_PT.Reset();
        if PrintMatrixContainer_PT.FindLast() then
            NextEntryNo_L := PrintMatrixContainer_PT."Entry No.";

        TransferLine_LT.Reset();
        TransferLine_LT.SetRange("Document No.", TransferHeader_PT."No.");
        TransferLine_LT.SetRange("Derived From Line No.", 0); // FN TB 17.11.14
        if TransferLine_LT.Find('-') then
            repeat
                PrintMatrixContainer_PT.Reset();
                PrintMatrixContainer_PT.SetRange("Document Type", PrintMatrixContainer_PT."Document Type"::Order);
                PrintMatrixContainer_PT.SetRange("Document No.", TransferLine_LT."Document No.");
                PrintMatrixContainer_PT.SetRange(Type, PrintMatrixContainer_PT.Type::Item);
                PrintMatrixContainer_PT.SetRange("No.", TransferLine_LT."Item No.");
                PrintMatrixContainer_PT.SetRange(Colour, TransferLine_LT."BET FN Colour");
                PrintMatrixContainer_PT.SetRange("Size Run", TransferLine_LT."BET FN Size Run");

                if not PrintMatrixContainer_PT.FindFirst() then begin
                    Clear(PrintMatrixContainerBuffer_LT);
                    PrintMatrixContainerBuffer_LT."Document Type" := PrintMatrixContainerBuffer_LT."Document Type"::Order;
                    PrintMatrixContainerBuffer_LT."Document No." := TransferLine_LT."Document No.";
                    PrintMatrixContainerBuffer_LT.Type := PrintMatrixContainerBuffer_LT.Type::Item;

                    PrintMatrixContainerBuffer_LT."No." := TransferLine_LT."Item No.";
                    PrintMatrixContainerBuffer_LT.Colour := TransferLine_LT."BET FN Colour";
                    //!!      PrintMatrixContainerBuffer_LT."Statistic Colour Code" := TransferLine_LT."Statistic Colour Code";  // BEDAV USC 16.10.15
                    PrintMatrixContainerBuffer_LT."Size Run" := TransferLine_LT."BET FN Size Run";

                    PrintMatrixContainerBuffer_LT.Description := TransferLine_LT.Description;
                    TransferLine_LT.CalcFields("BET FN Colour Description"); //FN CLI 06.10.2015
                    PrintMatrixContainerBuffer_LT."Colour Description" := TransferLine_LT."BET FN Colour Description";
                    PrintMatrixContainerBuffer_LT."No. 2" := TransferLine_LT."BET FN Item No 2";
                    PrintMatrixContainerBuffer_LT."Source Table" := Database::"Transfer Line";//FN ROP 14.06.18

                    NextEntryNo_L += 10000;
                    CreatePrintContainerLine_FN(PrintMatrixContainer_PT
                                                , NextEntryNo_L
                                                , PrintMatrixContainerBuffer_LT
                                                , PrintAllSizes_P
                                                , CompressSizes_P          //FN ROP 14.06.18
                                                , QuantityType_L::Quantity //FN ROP 14.06.18
                                                , false
                                             );
                end;

                CreatePrintContainerEntryLine_FN(PrintMatrixContainer_PT
                                                , PrintMatrixContainerEntry_PT
                                                , PrintMatrixContainer_PT."Document Type"::Order
                                                , TransferLine_LT."Document No."
                                                , TransferLine_LT."Line No."
                                              );

                // Menge eintragen
                QuantityBuffer_L := TransferLine_LT.Quantity;

                PrintMatrixContainer_PT.Get(PrintMatrixContainer_PT."Entry No.");

                AddQuantity_FN(PrintMatrixContainer_PT, TransferLine_LT."BET FN Size", QuantityBuffer_L);

                PrintMatrixContainer_PT.Modify();
            until TransferLine_LT.Next() = 0;
        // ... FN TB 25.06.14
    end;

    [Scope('OnPrem')]
    procedure FillPrintContainerFromT5744_FN(TransferShipmentHeader_PT: Record "Transfer Shipment Header"; var PrintMatrixContainer_PT: Record "BET FN Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "BET FN Print Matrix Cntr Ent"; PrintAllSizes_P: Boolean; CompressSizes_P: Boolean)
    var
        TransferShipmentLine_LT: Record "Transfer Shipment Line";
        PrintMatrixContainerBuffer_LT: Record "BET FN Print Matrix Container";
        NextEntryNo_L: Integer;
        QuantityBuffer_L: Decimal;
        QuantityType_L: Option Quantity,"Outstanding Quantity";
    begin
        // FN TB 25.06.14 ...
        PrintMatrixContainer_PT.Reset();
        if PrintMatrixContainer_PT.FindLast() then
            NextEntryNo_L := PrintMatrixContainer_PT."Entry No.";

        TransferShipmentLine_LT.Reset();
        TransferShipmentLine_LT.SetRange("Document No.", TransferShipmentHeader_PT."No.");
        if TransferShipmentLine_LT.Find('-') then
            repeat
                PrintMatrixContainer_PT.Reset();
                PrintMatrixContainer_PT.SetRange("Document Type", PrintMatrixContainer_PT."Document Type"::Invoice);
                PrintMatrixContainer_PT.SetRange("Document No.", TransferShipmentLine_LT."Document No.");
                PrintMatrixContainer_PT.SetRange(Type, PrintMatrixContainer_PT.Type::Item);
                PrintMatrixContainer_PT.SetRange("No.", TransferShipmentLine_LT."Item No.");
                PrintMatrixContainer_PT.SetRange(Colour, TransferShipmentLine_LT."BET FN Colour");
                PrintMatrixContainer_PT.SetRange("Size Run", TransferShipmentLine_LT."BET FN Size Run");

                if not PrintMatrixContainer_PT.FindFirst() then begin
                    Clear(PrintMatrixContainerBuffer_LT);
                    PrintMatrixContainerBuffer_LT."Document Type" := PrintMatrixContainerBuffer_LT."Document Type"::Invoice;
                    PrintMatrixContainerBuffer_LT."Document No." := TransferShipmentLine_LT."Document No.";
                    PrintMatrixContainerBuffer_LT.Type := PrintMatrixContainerBuffer_LT.Type::Item;

                    PrintMatrixContainerBuffer_LT."No." := TransferShipmentLine_LT."Item No.";
                    PrintMatrixContainerBuffer_LT.Colour := TransferShipmentLine_LT."BET FN Colour";
                    //!!      PrintMatrixContainerBuffer_LT."Statistic Colour Code" := TransferShipmentLine_LT."Statistic Colour Code";  // BEDAV USC 16.10.15
                    PrintMatrixContainerBuffer_LT."Size Run" := TransferShipmentLine_LT."BET FN Size Run";

                    PrintMatrixContainerBuffer_LT.Description := TransferShipmentLine_LT.Description;
                    //FN CLI 06.10.2015 ...
                    PrintMatrixContainerBuffer_LT."Unit of Measure" := TransferShipmentLine_LT."Unit of Measure Code";
                    TransferShipmentLine_LT.CalcFields("BET FN Colour Description");
                    //... FN CLI 06.10.2015
                    PrintMatrixContainerBuffer_LT."Colour Description" := TransferShipmentLine_LT."BET FN Colour Description";
                    PrintMatrixContainerBuffer_LT."No. 2" := TransferShipmentLine_LT."BET FN Item No 2";
                    PrintMatrixContainerBuffer_LT."Source Table" := Database::"Transfer Shipment Line";//FN ROP 14.06.18

                    NextEntryNo_L += 10000;
                    CreatePrintContainerLine_FN(PrintMatrixContainer_PT
                                                , NextEntryNo_L
                                                , PrintMatrixContainerBuffer_LT
                                                , PrintAllSizes_P
                                                , CompressSizes_P           //FN ROP 14.06.18
                                                , QuantityType_L::Quantity  //FN ROP 14.06.18
                                                , false
                                             );
                end;

                CreatePrintContainerEntryLine_FN(PrintMatrixContainer_PT
                                                , PrintMatrixContainerEntry_PT
                                                , PrintMatrixContainer_PT."Document Type"::Invoice
                                                , TransferShipmentLine_LT."Document No."
                                                , TransferShipmentLine_LT."Line No."
                                                );

                // Menge eintragen
                QuantityBuffer_L := TransferShipmentLine_LT.Quantity;

                PrintMatrixContainer_PT.Get(PrintMatrixContainer_PT."Entry No.");

                AddQuantity_FN(PrintMatrixContainer_PT, TransferShipmentLine_LT."BET FN Size", QuantityBuffer_L);

                PrintMatrixContainer_PT.Modify();
            until TransferShipmentLine_LT.Next() = 0;
        // ... FN TB 25.06.14
    end;

    [Scope('OnPrem')]
    procedure FillPrintContainerFromT5746_FN(TransferReceiptHeader_PT: Record "Transfer Receipt Header"; var PrintMatrixContainer_PT: Record "BET FN Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "BET FN Print Matrix Cntr Ent"; PrintAllSizes_P: Boolean; CompressSizes_P: Boolean)
    var
        TransferReceiptLine_LT: Record "Transfer Receipt Line";
        PrintMatrixContainerBuffer_LT: Record "BET FN Print Matrix Container";
        NextEntryNo_L: Integer;
        QuantityBuffer_L: Decimal;
        QuantityType_L: Option Quantity,"Outstanding Quantity";
    begin
        // FN TB 09.07.14 ...
        PrintMatrixContainer_PT.Reset();
        if PrintMatrixContainer_PT.FindLast() then
            NextEntryNo_L := PrintMatrixContainer_PT."Entry No.";

        TransferReceiptLine_LT.Reset();
        TransferReceiptLine_LT.SetRange("Document No.", TransferReceiptHeader_PT."No.");
        if TransferReceiptLine_LT.Find('-') then
            repeat
                PrintMatrixContainer_PT.Reset();
                PrintMatrixContainer_PT.SetRange("Document Type", PrintMatrixContainer_PT."Document Type"::Invoice);
                PrintMatrixContainer_PT.SetRange("Document No.", TransferReceiptLine_LT."Document No.");
                PrintMatrixContainer_PT.SetRange(Type, PrintMatrixContainer_PT.Type::Item);
                PrintMatrixContainer_PT.SetRange("No.", TransferReceiptLine_LT."Item No.");
                PrintMatrixContainer_PT.SetRange(Colour, TransferReceiptLine_LT."BET FN Colour");
                PrintMatrixContainer_PT.SetRange("Size Run", TransferReceiptLine_LT."BET FN Size Run");

                if not PrintMatrixContainer_PT.FindFirst() then begin
                    Clear(PrintMatrixContainerBuffer_LT);
                    PrintMatrixContainerBuffer_LT."Document Type" := PrintMatrixContainerBuffer_LT."Document Type"::Invoice;
                    PrintMatrixContainerBuffer_LT."Document No." := TransferReceiptLine_LT."Document No.";
                    PrintMatrixContainerBuffer_LT.Type := PrintMatrixContainerBuffer_LT.Type::Item;

                    PrintMatrixContainerBuffer_LT."No." := TransferReceiptLine_LT."Item No.";
                    PrintMatrixContainerBuffer_LT.Colour := TransferReceiptLine_LT."BET FN Colour";
                    //!!      PrintMatrixContainerBuffer_LT."Statistic Colour Code" := TransferReceiptLine_LT."Statistic Colour Code";  // BEDAV USC 16.10.15
                    PrintMatrixContainerBuffer_LT."Size Run" := TransferReceiptLine_LT."BET FN Size Run";

                    PrintMatrixContainerBuffer_LT.Description := TransferReceiptLine_LT.Description;
                    TransferReceiptLine_LT.CalcFields("BET FN Colour Description"); //FN CLI 06.10.2015
                    PrintMatrixContainerBuffer_LT."Colour Description" := TransferReceiptLine_LT."BET FN Colour Description";
                    PrintMatrixContainerBuffer_LT."No. 2" := TransferReceiptLine_LT."BET FN Item No 2";
                    PrintMatrixContainerBuffer_LT."Source Table" := Database::"Transfer Receipt Line";//FN ROP 14.06.18

                    NextEntryNo_L += 10000;
                    CreatePrintContainerLine_FN(PrintMatrixContainer_PT
                                               , NextEntryNo_L
                                               , PrintMatrixContainerBuffer_LT
                                               , PrintAllSizes_P
                                               , CompressSizes_P           //FN ROP 14.06.18
                                               , QuantityType_L::Quantity  //FN ROP 15.06.18
                                               , false
                                             );
                end;

                CreatePrintContainerEntryLine_FN(PrintMatrixContainer_PT
                                                , PrintMatrixContainerEntry_PT
                                                , PrintMatrixContainer_PT."Document Type"::Invoice
                                                , TransferReceiptLine_LT."Document No."
                                                , TransferReceiptLine_LT."Line No."
                                                );

                // Menge eintragen
                QuantityBuffer_L := TransferReceiptLine_LT.Quantity;

                PrintMatrixContainer_PT.Get(PrintMatrixContainer_PT."Entry No.");

                AddQuantity_FN(PrintMatrixContainer_PT, TransferReceiptLine_LT."BET FN Size", QuantityBuffer_L);

                PrintMatrixContainer_PT.Modify();
            until TransferReceiptLine_LT.Next() = 0;
        // ... FN TB 09.07.14
    end;

    [Scope('OnPrem')]
    procedure CreatePrintContainerLine_FN(var PrintMatrixContainer_PT: Record "BET FN Print Matrix Container"; EntryNo_P: Integer; PrintMatrixContainerBuffer_PT: Record "BET FN Print Matrix Container"; PrintAllSizes_P: Boolean; CompressSizes_P: Boolean; QuantityType_P: Option Quantity,"Outstanding Quantity"; PrintReferenceSize_P: Boolean)
    begin
        PrintMatrixContainer_PT.Init();
        PrintMatrixContainer_PT."Entry No." := EntryNo_P;
        // FN TB 22.05.14 ...
        PrintMatrixContainer_PT.TransferFields(PrintMatrixContainerBuffer_PT, false);
        PrintMatrixContainer_PT.Insert();

        // Größen eintragen
        SetSizes_FN(PrintMatrixContainer_PT
                    , PrintAllSizes_P
                    , CompressSizes_P  //FN ROP 14.06.18
                    , QuantityType_P   //FN ROP 14.06.18
                    , PrintReferenceSize_P //FN ROP 28.06.18
                    );

        PrintMatrixContainer_PT.Modify();
        // ... FN TB 22.05.14
    end;

    [Scope('OnPrem')]
    procedure CreatePrintContainerEntryLine_FN(PrintMatrixContainer_PT: Record "BET FN Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "BET FN Print Matrix Cntr Ent"; DocumentType_P: Enum "BET FN Print Mtx Cnt Doc Typ"; DocumentNo_P: Code[20]; DocumentLineNo_P: Integer)
    begin
        PrintMatrixContainerEntry_PT.Init();
        PrintMatrixContainerEntry_PT."Entry No." := PrintMatrixContainer_PT."Entry No.";
        PrintMatrixContainerEntry_PT."Document Type" := DocumentType_P;
        PrintMatrixContainerEntry_PT."Document No." := DocumentNo_P;
        PrintMatrixContainerEntry_PT."Document Line No." := DocumentLineNo_P;
        PrintMatrixContainerEntry_PT.Insert();
    end;

    [Scope('OnPrem')]
    procedure GetNo2ColourSizeRunText_FN(Itemno_P: Code[20]; var Result_P: Text[100])
    begin
        Result_P := Itemno_P;
    end;

    [Scope('OnPrem')]
    procedure GetExtSalesCommentLine_FN(var SalesCommentLine_PT: Record "Sales Comment Line"; var PrintMatrixContainer_PT: Record "BET FN Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "BET FN Print Matrix Cntr Ent"; IsCalledFromWhsShip_P: Boolean)
    var
        SalesCommentLine_LT: Record "Sales Comment Line";
        WhsShipLine_LT: Record "Warehouse Shipment Line";
    begin
        PrintMatrixContainerEntry_PT.Reset();
        PrintMatrixContainerEntry_PT.SetRange("Entry No.", PrintMatrixContainer_PT."Entry No.");
        if PrintMatrixContainerEntry_PT.Find('-') then
            repeat
                SalesCommentLine_LT.Reset();

                case PrintMatrixContainer_PT."Document Type" of
                    PrintMatrixContainer_PT."Document Type"::Order:
                        SalesCommentLine_LT.SetRange("Document Type", SalesCommentLine_LT."Document Type"::Order);
                    PrintMatrixContainer_PT."Document Type"::Invoice:
                        SalesCommentLine_LT.SetRange("Document Type", SalesCommentLine_LT."Document Type"::"Posted Invoice");

                    PrintMatrixContainer_PT."Document Type"::"Credit Memo":
                        SalesCommentLine_LT.SetRange("Document Type", SalesCommentLine_LT."Document Type"::"Posted Credit Memo");

                    PrintMatrixContainer_PT."Document Type"::Shipment:
                        SalesCommentLine_LT.SetRange("Document Type", SalesCommentLine_LT."Document Type"::Shipment);
                end;

                SalesCommentLine_LT.SetRange("No.", PrintMatrixContainerEntry_PT."Document No.");
                SalesCommentLine_LT.SetRange("Document Line No.", PrintMatrixContainerEntry_PT."Document Line No.");

                if IsCalledFromWhsShip_P then begin
                    WhsShipLine_LT.Get(PrintMatrixContainerEntry_PT."Document No.", PrintMatrixContainerEntry_PT."Document Line No.");
                    SalesCommentLine_LT.SetRange("No.", WhsShipLine_LT."Source No.");
                    SalesCommentLine_LT.SetRange("Document Line No.", WhsShipLine_LT."Source Line No.");
                end;

                if SalesCommentLine_LT.Find('-') then
                    repeat
                        SalesCommentLine_PT.Init();
                        SalesCommentLine_PT.TransferFields(SalesCommentLine_LT);
                        SalesCommentLine_PT.Insert();
                    until SalesCommentLine_LT.Next() = 0;
            until PrintMatrixContainerEntry_PT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure CreateLineTariffNo_FN(DocumentNo_P: Code[20]; ItemNo_P: Code[20]; Quantity_P: Decimal; Amount_P: Decimal; Weight_P: Decimal; var TariffNoBuffer_PT: Record "BET FN Print Matrix Container")
    var
        Item_LT: Record Item;
        Country_LT: Record "Country/Region";
        NextEntryNo_L: Integer;
    begin
        if not Item_LT.Get(ItemNo_P) then
            exit;

        TariffNoBuffer_PT.Reset();
        TariffNoBuffer_PT.SetRange("Document No.", DocumentNo_P);
        TariffNoBuffer_PT.SetRange("No.", Item_LT."Tariff No.");
        TariffNoBuffer_PT.SetRange(Colour, Item_LT."Country/Region of Origin Code");
        if not TariffNoBuffer_PT.Find('-') then begin
            TariffNoBuffer_PT.Reset();
            if TariffNoBuffer_PT.FindLast() then
                NextEntryNo_L := TariffNoBuffer_PT."Entry No." + 10000
            else
                NextEntryNo_L := 10000;

            TariffNoBuffer_PT.Init();
            TariffNoBuffer_PT."Entry No." := NextEntryNo_L;
            TariffNoBuffer_PT."Document No." := DocumentNo_P;
            TariffNoBuffer_PT."No." := Item_LT."Tariff No.";
            TariffNoBuffer_PT.Colour := Item_LT."Country/Region of Origin Code";
            if Country_LT.Get(Item_LT."Country/Region of Origin Code") then
                TariffNoBuffer_PT.Description := Country_LT.Name;
            TariffNoBuffer_PT.Insert();
        end;
        TariffNoBuffer_PT.Price := TariffNoBuffer_PT.Price + Quantity_P;
        TariffNoBuffer_PT."Line Discount %" := TariffNoBuffer_PT."Line Discount %" + Amount_P;
        TariffNoBuffer_PT."Quantity 2" := TariffNoBuffer_PT."Quantity 2" + (Weight_P * Quantity_P); // FN TB 12.01.15
        TariffNoBuffer_PT.Modify();
    end;

    [Scope('OnPrem')]
    procedure GetSalesCommentLine_FN(var SalesCommentLine_PT: Record "Sales Comment Line"; var PrintMatrixContainer_PT: Record "BET FN Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "BET FN Print Matrix Cntr Ent")
    var
        SalesCommentLine_LT: Record "Sales Comment Line";
    begin
        PrintMatrixContainerEntry_PT.Reset();
        PrintMatrixContainerEntry_PT.SetRange("Entry No.", PrintMatrixContainer_PT."Entry No.");
        if PrintMatrixContainerEntry_PT.Find('-') then
            repeat
                SalesCommentLine_LT.Reset();
                SalesCommentLine_LT.SetCurrentKey("No.", "Document Line No.", "Line No.", "Document Type");
                SalesCommentLine_LT.SetRange("No.", PrintMatrixContainerEntry_PT."Document No.");
                SalesCommentLine_LT.SetRange("Document Line No.", PrintMatrixContainerEntry_PT."Document Line No.");

                case PrintMatrixContainer_PT."Document Type" of
                    PrintMatrixContainer_PT."Document Type"::Order:
                        begin
                            SalesCommentLine_LT.SetRange("Document Type", SalesCommentLine_LT."Document Type"::Order);
                            SalesCommentLine_LT.SetRange("BET FN Order Confirmation", true);
                        end;
                    PrintMatrixContainer_PT."Document Type"::Invoice:
                        begin
                            SalesCommentLine_LT.SetRange("Document Type", SalesCommentLine_LT."Document Type"::"Posted Invoice");
                            SalesCommentLine_LT.SetRange("BET FN Invoice", true);
                        end;
                    PrintMatrixContainer_PT."Document Type"::"Credit Memo":
                        begin
                            SalesCommentLine_LT.SetRange("Document Type", SalesCommentLine_LT."Document Type"::"Posted Credit Memo");
                            SalesCommentLine_LT.SetRange("BET FN Credit Memo", true);
                        end;
                    PrintMatrixContainer_PT."Document Type"::Shipment:
                        begin
                            SalesCommentLine_LT.SetRange("Document Type", SalesCommentLine_LT."Document Type"::Shipment);
                            SalesCommentLine_LT.SetRange("BET FN Delivery Note", true);
                        end;
                end;

                if SalesCommentLine_LT.Find('-') then
                    repeat
                        SalesCommentLine_PT.Init();
                        SalesCommentLine_PT.TransferFields(SalesCommentLine_LT);
                        SalesCommentLine_PT.Insert();
                    until SalesCommentLine_LT.Next() = 0;
            until PrintMatrixContainerEntry_PT.Next() = 0;
    end;

    local procedure AddQuantity_FN(var PrintMatrixContainer_PT: Record "BET FN Print Matrix Container"; Size_P: Code[10]; Quantity_P: Decimal)
    var
        RecRef_LTR: RecordRef;
        FieldRef_LFR: FieldRef;
        SizeNo_L: Integer;
        DecimalBuffer_L: Decimal;
    begin
        RecRef_LTR.GetTable(PrintMatrixContainer_PT);

        SizeNo_L := GetSizeFieldNo_FN(PrintMatrixContainer_PT, Size_P);

        DecimalBuffer_L := 0;

        if SizeNo_L = 0 then
            exit;

        Evaluate(DecimalBuffer_L, Format(RecRef_LTR.Field((PrintMatrixContainer_PT.FieldNo("Quantity 1") - 1) + SizeNo_L)));
        FieldRef_LFR := RecRef_LTR.Field((PrintMatrixContainer_PT.FieldNo("Quantity 1") - 1) + SizeNo_L);

        FieldRef_LFR.Value(DecimalBuffer_L + Quantity_P);

        // Summe
        DecimalBuffer_L := 0;
        Evaluate(DecimalBuffer_L, Format(RecRef_LTR.Field(1000)));
        FieldRef_LFR := RecRef_LTR.Field(1000);
        FieldRef_LFR.Value(DecimalBuffer_L + Quantity_P);

        RecRef_LTR.SetTable(PrintMatrixContainer_PT);
    end;

    local procedure GetSizeFieldNo_FN(PrintMatrixContainer_PT: Record "BET FN Print Matrix Container"; Size_P: Code[10]): Integer
    var
        RecRef_LTR: RecordRef;
        LoopCounter_L: Integer;
        SizeBuffer_L: Code[10];
        SizeCount_L: Integer;
    begin
        // FN TB 22.05.14 ...
        RecRef_LTR.GetTable(PrintMatrixContainer_PT);

        for LoopCounter_L := PrintMatrixContainer_PT.FieldNo(PrintMatrixContainer_PT."Size 1") to
                             //FN ROP 07.06.18...
                             PrintMatrixContainer_PT.FieldNo(PrintMatrixContainer_PT."Size 40")
        //statt:PrintMatrixContainer_PT.FieldNo(PrintMatrixContainer_PT."Size 20")
        // ...FN ROP 07.06.18
        do begin
            SizeCount_L := SizeCount_L + 1;
            SizeBuffer_L := '';
            SizeBuffer_L := Format(RecRef_LTR.Field(LoopCounter_L));
            if SizeBuffer_L = Size_P then
                exit(SizeCount_L);
        end;
        // ... FN TB 22.05.14
    end;

    local procedure SetSizes_FN(var PrintMatrixContainer_PT: Record "BET FN Print Matrix Container"; PrintAllSizes_P: Boolean; CompressSizes_P: Boolean; QuantityType_P: Option Quantity,"Outstanding Quantity"; PrintReferenceSize_P: Boolean)
    var
        SizesAssigned_LT: Record "BET FN Sizes Assigned";
        ItemVariant_LT: Record "Item Variant";
        RecRef_LTR: RecordRef;
        FieldRef_LFR: FieldRef;
        FieldCounter_L: Integer;
        InsertSize_L: Boolean;
    begin
        if not (PrintMatrixContainer_PT.Type = PrintMatrixContainer_PT.Type::Item) then
            exit;

        SizesAssigned_LT.Reset();
        SizesAssigned_LT.SetCurrentKey("Size Run", Sequence, Size);
        SizesAssigned_LT.SetRange("Size Run", PrintMatrixContainer_PT."Size Run");
        if SizesAssigned_LT.FindSet() then begin
            RecRef_LTR.GetTable(PrintMatrixContainer_PT);
            repeat
                if not PrintAllSizes_P then begin
                    ItemVariant_LT.SetRange("Item No.", PrintMatrixContainer_PT."No.");
                    ItemVariant_LT.SetRange("BET FN Size Run", PrintMatrixContainer_PT."Size Run");
                    ItemVariant_LT.SetRange("BET FN Size", SizesAssigned_LT.Size);


                    if CompressSizes_P then
                        InsertSize_L := CheckSourceTblForInsertItemVariant_FN(PrintMatrixContainer_PT, PrintAllSizes_P, CompressSizes_P, QuantityType_P, SizesAssigned_LT.Size)
                    else
                        InsertSize_L := not ItemVariant_LT.IsEmpty();
                end else
                    InsertSize_L := true;

                if InsertSize_L then begin
                    FieldCounter_L := FieldCounter_L + 1;

                    FieldRef_LFR := RecRef_LTR.Field((PrintMatrixContainer_PT.FieldNo("Size 1") - 1) + FieldCounter_L);
                    FieldRef_LFR.Value(SizesAssigned_LT.Size);

                    //FN ROP 28.06.18...
                    if PrintReferenceSize_P
                    then begin
                        FieldRef_LFR := RecRef_LTR.Field((PrintMatrixContainer_PT.FieldNo("Reference Size 1") - 1) + FieldCounter_L);
                        FieldRef_LFR.Value(GetSizeTranslationByCountry(PrintMatrixContainer_PT."Size Run", SizesAssigned_LT.Size, PrintMatrixContainer_PT."Country/Region Ref.Size Code", PrintReferenceSize_P));
                    end else begin
                        FieldRef_LFR := RecRef_LTR.Field((PrintMatrixContainer_PT.FieldNo("Reference Size 1") - 1) + FieldCounter_L);
                        // beterna CLI 05.11.2018 #1087 ...
                        //FieldRef_LFR.VALUE(SizesAssigned_LT.Size);
                        FieldRef_LFR.Value(GetPrintSize_FN(PrintMatrixContainer_PT."Size Run", SizesAssigned_LT.Size));
                        // ...beterna CLI 05.11.2018
                    end;
                    // ...FN ROP 28.06.18

                    // beterna CLI 05.11.2018 #1087...
                    FieldRef_LFR := RecRef_LTR.Field((PrintMatrixContainer_PT.FieldNo("Print Size 1") - 1) + FieldCounter_L);
                    FieldRef_LFR.Value(GetPrintSize_FN(PrintMatrixContainer_PT."Size Run", SizesAssigned_LT.Size));
                    // ...beterna CLI 05.11.2018
                end;

            until (SizesAssigned_LT.Next() = 0) or (FieldCounter_L = 40);


            RecRef_LTR.SetTable(PrintMatrixContainer_PT);
        end;
    end;

    [Scope('OnPrem')]
    procedure TranslateSizes_FN(var PrintMatrixContainer_PT: Record "BET FN Print Matrix Container"; Language_P: Code[10])
    var
        SizesAssigned_LT: Record "BET FN Sizes Assigned";
        RecRef_LTR: RecordRef;
        FieldRef_LFR: FieldRef;
        FieldCounter_L: Integer;
        SizeBuffer_L: Code[10];
    begin
        // FN TB 22.05.14 ...
        if PrintMatrixContainer_PT.Type <> PrintMatrixContainer_PT.Type::Item then
            exit;

        RecRef_LTR.GetTable(PrintMatrixContainer_PT);
        for FieldCounter_L := PrintMatrixContainer_PT.FieldNo("Size 1") to
                              //FN ROP 07.06.18...
                              PrintMatrixContainer_PT.FieldNo(PrintMatrixContainer_PT."Size 40")
        //statt:PrintMatrixContainer_PT.FieldNo(PrintMatrixContainer_PT."Size 20")
        // ...FN ROP 07.06.18
        do begin
            FieldRef_LFR := RecRef_LTR.Field(FieldCounter_L);
            SizeBuffer_L := FieldRef_LFR.Value();
            if SizeBuffer_L <> '' then begin
                SizesAssigned_LT.Get(PrintMatrixContainer_PT."Size Run", SizeBuffer_L);
                if SizesAssigned_LT."Print Size" <> '' then
                    //SizesAssigned_LT.TranslatePrintSize(SizesAssigned_LT,Language_P); später einkommentieren, wenn implementiert ist
                    FieldRef_LFR.Value(SizesAssigned_LT."Print Size");
            end;
        end;
        RecRef_LTR.SetTable(PrintMatrixContainer_PT);
        // ... FN TB 22.05.14
    end;

    [Scope('OnPrem')]
    procedure InsertQuanitiy_FN(QuantityType_P: Option Quantity,"Outstanding Quantity"; PrintMatrixContainer_PT: Record "BET FN Print Matrix Container"; TempPurchaseLine_PTT: Record "Purchase Line" temporary; var QuantityBuffer_P: Decimal)
    begin
        QuantityBuffer_P := 0;
        case QuantityType_P of
            QuantityType_P::Quantity:
                if PrintMatrixContainer_PT."Lot Code" = '' then
                    QuantityBuffer_P := TempPurchaseLine_PTT.Quantity
                else
                    QuantityBuffer_P := TempPurchaseLine_PTT."BET FN Lot Quantity Base";

            QuantityType_P::"Outstanding Quantity":
                QuantityBuffer_P := TempPurchaseLine_PTT."Outstanding Quantity";

        end;
    end;

    [Scope('OnPrem')]
    procedure GetCountryForSizeTranslation_FN(var RecordRef_PTT: RecordRef) CountryCode_R: Code[10]
    var
        Customer_LT: Record Customer;
        Vendor_LT: Record Vendor;
        PostedWhseShipmentHeader_LT: Record "Posted Whse. Shipment Header";
        PurchaseHeader_LT: Record "Purchase Header";
        SalesHeader_LT: Record "Sales Header";
        SalesInvoiceHeader_LT: Record "Sales Invoice Header";
        SalesCrMemoHeader_LT: Record "Sales Cr.Memo Header";
    begin
        case RecordRef_PTT.Number() of
            Database::"Posted Whse. Shipment Header":
                begin
                    RecordRef_PTT.SetTable(PostedWhseShipmentHeader_LT);
                    case PostedWhseShipmentHeader_LT."BET FN Destination Type" of
                        PostedWhseShipmentHeader_LT."BET FN Destination Type"::Customer:
                            begin
                                if not Customer_LT.Get(PostedWhseShipmentHeader_LT."BET FN Destination No") then
                                    Clear(Customer_LT);
                                CountryCode_R := Customer_LT."Country/Region Code";
                            end;

                        PostedWhseShipmentHeader_LT."BET FN Destination Type"::Vendor:
                            begin
                                if not Vendor_LT.Get(PostedWhseShipmentHeader_LT."BET FN Destination No") then
                                    Clear(Vendor_LT);
                                CountryCode_R := Vendor_LT."Country/Region Code";
                            end;

                    end;
                end;

            Database::"Purchase Header":
                begin
                    RecordRef_PTT.SetTable(PurchaseHeader_LT);
                    Vendor_LT.Get(PurchaseHeader_LT."Buy-from Vendor No.");
                    CountryCode_R := Vendor_LT."Country/Region Code";
                end;

            Database::"Sales Header":
                begin
                    RecordRef_PTT.SetTable(SalesHeader_LT);
                    Customer_LT.Get(SalesHeader_LT."Sell-to Customer No.");
                    CountryCode_R := Customer_LT."Country/Region Code";
                end;

            Database::"Sales Invoice Header":
                begin
                    RecordRef_PTT.SetTable(SalesInvoiceHeader_LT);
                    Customer_LT.Get(SalesInvoiceHeader_LT."Sell-to Customer No.");
                    CountryCode_R := Customer_LT."Country/Region Code";
                end;

            Database::"Sales Cr.Memo Header":
                begin
                    RecordRef_PTT.SetTable(SalesCrMemoHeader_LT);
                    Customer_LT.Get(SalesCrMemoHeader_LT."Sell-to Customer No.");
                    CountryCode_R := Customer_LT."Country/Region Code";
                end;

        end;

        exit(CountryCode_R);
    end;

    [Scope('OnPrem')]
    procedure CheckSourceTblForInsertItemVariant_FN(var PrintMatrixContainer_PT: Record "BET FN Print Matrix Container"; PrintAllSizes_P: Boolean; CompressSizes_P: Boolean; QuantityType_P: Option Quantity,"Outstanding Quantity"; Size_P: Code[10]): Boolean
    var
        PurchaseLine_LT: Record "Purchase Line";
        PostedWhseReceiptLine_LT: Record "Posted Whse. Receipt Line";
        PostedWhseShipmentLine_LT: Record "Posted Whse. Shipment Line";
        ReturnShipmentLine_LT: Record "Return Shipment Line";
        PurchCrMemoLine_LT: Record "Purch. Cr. Memo Line";
        SalesLine_LT: Record "Sales Line";
        WarehouseReceiptLine_LT: Record "Warehouse Receipt Line";
        TransferLine_LT: Record "Transfer Line";
        TransferShipmentLine_LT: Record "Transfer Shipment Line";
        TransferReceiptLine_LT: Record "Transfer Receipt Line";
        SalesCrMemoLine_LT: Record "Sales Cr.Memo Line";
        SalesInvoiceLine_LT: Record "Sales Invoice Line";
        SalesShipmentLine_LT: Record "Sales Shipment Line";
        ReturnReceiptLine_LT: Record "Return Receipt Line";
        WarehouseShipmentLine_LT: Record "Warehouse Shipment Line";
        PackageLine_LT: Record "BET FN Package Line";
    begin
        if PrintAllSizes_P then
            exit(true);

        //wenn eine Variante mit Mengen existiert, muss diese auch eingefügt werden
        case true of
            PrintMatrixContainer_PT."Source Table" = Database::"Purchase Line":
                begin
                    PurchaseLine_LT.Reset();
                    PurchaseLine_LT.SetRange("Document Type", PrintMatrixContainer_PT."Document Type");
                    PurchaseLine_LT.SetRange("Document No.", PrintMatrixContainer_PT."Document No.");
                    PurchaseLine_LT.SetRange(Type, PrintMatrixContainer_PT.Type);

                    PurchaseLine_LT.SetRange("No.", PrintMatrixContainer_PT."No.");
                    PurchaseLine_LT.SetRange("BET FN Size", Size_P);
                    PurchaseLine_LT.SetRange("BET FN Size Run", PrintMatrixContainer_PT."Size Run");
                    PurchaseLine_LT.SetRange("BET FN Colour", PrintMatrixContainer_PT.Colour);
                    if (QuantityType_P = QuantityType_P::"Outstanding Quantity") then
                        PurchaseLine_LT.SetFilter("Outstanding Quantity", '<>%1', 0)
                    else
                        PurchaseLine_LT.SetFilter(Quantity, '<>%1', 0);

                    exit(not PurchaseLine_LT.IsEmpty());
                end;

            PrintMatrixContainer_PT."Source Table" = Database::"Posted Whse. Receipt Line":
                begin
                    PostedWhseReceiptLine_LT.Reset();
                    PostedWhseReceiptLine_LT.SetRange("No.", PrintMatrixContainer_PT."Document No.");

                    PostedWhseReceiptLine_LT.SetRange("Item No.", PrintMatrixContainer_PT."No.");
                    PostedWhseReceiptLine_LT.SetRange("BET FN Size Run", PrintMatrixContainer_PT."Size Run");
                    PostedWhseReceiptLine_LT.SetRange("BET FN Size", Size_P);
                    PostedWhseReceiptLine_LT.SetRange("BET FN Colour", PrintMatrixContainer_PT.Colour);

                    PostedWhseReceiptLine_LT.SetFilter(Quantity, '<>%1', 0);

                    exit(not PostedWhseReceiptLine_LT.IsEmpty());
                end;

            PrintMatrixContainer_PT."Source Table" = Database::"Posted Whse. Shipment Line":
                begin
                    PostedWhseShipmentLine_LT.Reset();
                    PostedWhseShipmentLine_LT.SetRange("No.", PrintMatrixContainer_PT."Document No.");

                    PostedWhseShipmentLine_LT.SetRange("Item No.", PrintMatrixContainer_PT."No.");
                    PostedWhseShipmentLine_LT.SetRange("BET FN Size Run", PrintMatrixContainer_PT."Size Run");
                    PostedWhseShipmentLine_LT.SetRange("BET FN Size", Size_P);
                    PostedWhseShipmentLine_LT.SetRange("BET FN Colour", PrintMatrixContainer_PT.Colour);

                    PostedWhseShipmentLine_LT.SetFilter(Quantity, '<>%1', 0);

                    exit(not PostedWhseShipmentLine_LT.IsEmpty());
                end;


            PrintMatrixContainer_PT."Source Table" = Database::"Warehouse Receipt Line":
                begin
                    WarehouseReceiptLine_LT.Reset();
                    WarehouseReceiptLine_LT.SetRange("No.", PrintMatrixContainer_PT."Document No.");

                    WarehouseReceiptLine_LT.SetRange("Item No.", PrintMatrixContainer_PT."No.");
                    WarehouseReceiptLine_LT.SetRange("BET FN Size Run", PrintMatrixContainer_PT."Size Run");
                    WarehouseReceiptLine_LT.SetRange("BET FN Size", Size_P);
                    WarehouseReceiptLine_LT.SetRange("BET FN Colour", PrintMatrixContainer_PT.Colour);

                    WarehouseReceiptLine_LT.SetFilter(Quantity, '<>%1', 0);

                    exit(not WarehouseReceiptLine_LT.IsEmpty());
                end;

            PrintMatrixContainer_PT."Source Table" = Database::"Warehouse Shipment Line":
                begin
                    WarehouseShipmentLine_LT.Reset();
                    WarehouseShipmentLine_LT.SetRange("No.", PrintMatrixContainer_PT."Document No.");

                    WarehouseShipmentLine_LT.SetRange("Item No.", PrintMatrixContainer_PT."No.");
                    WarehouseShipmentLine_LT.SetRange("BET FN Size Run", PrintMatrixContainer_PT."Size Run");
                    WarehouseShipmentLine_LT.SetRange("BET FN Size", Size_P);
                    WarehouseShipmentLine_LT.SetRange("BET FN Colour", PrintMatrixContainer_PT.Colour);

                    WarehouseShipmentLine_LT.SetFilter(Quantity, '<>%1', 0);

                    exit(not WarehouseShipmentLine_LT.IsEmpty());
                end;


            PrintMatrixContainer_PT."Source Table" = Database::"Transfer Line":
                begin
                    TransferLine_LT.Reset();
                    TransferLine_LT.SetRange("Document No.", PrintMatrixContainer_PT."Document No.");

                    TransferLine_LT.SetRange("Item No.", PrintMatrixContainer_PT."No.");
                    TransferLine_LT.SetRange("BET FN Size Run", PrintMatrixContainer_PT."Size Run");
                    TransferLine_LT.SetRange("BET FN Size", Size_P);
                    TransferLine_LT.SetRange("BET FN Colour", PrintMatrixContainer_PT.Colour);

                    TransferLine_LT.SetFilter(Quantity, '<>%1', 0);

                    exit(not TransferLine_LT.IsEmpty());
                end;

            PrintMatrixContainer_PT."Source Table" = Database::"Transfer Shipment Line":
                begin
                    TransferShipmentLine_LT.Reset();
                    TransferShipmentLine_LT.SetRange("Document No.", PrintMatrixContainer_PT."Document No.");

                    TransferShipmentLine_LT.SetRange("Item No.", PrintMatrixContainer_PT."No.");
                    TransferShipmentLine_LT.SetRange("BET FN Size Run", PrintMatrixContainer_PT."Size Run");
                    TransferShipmentLine_LT.SetRange("BET FN Size", Size_P);
                    TransferShipmentLine_LT.SetRange("BET FN Colour", PrintMatrixContainer_PT.Colour);

                    TransferShipmentLine_LT.SetFilter(Quantity, '<>%1', 0);

                    exit(not TransferShipmentLine_LT.IsEmpty());
                end;

            PrintMatrixContainer_PT."Source Table" = Database::"Transfer Receipt Line":
                begin
                    TransferReceiptLine_LT.Reset();
                    TransferReceiptLine_LT.SetRange("Document No.", PrintMatrixContainer_PT."Document No.");

                    TransferReceiptLine_LT.SetRange("Item No.", PrintMatrixContainer_PT."No.");
                    TransferReceiptLine_LT.SetRange("BET FN Size Run", PrintMatrixContainer_PT."Size Run");
                    TransferReceiptLine_LT.SetRange("BET FN Size", Size_P);
                    TransferReceiptLine_LT.SetRange("BET FN Colour", PrintMatrixContainer_PT.Colour);

                    TransferReceiptLine_LT.SetFilter(Quantity, '<>%1', 0);

                    exit(not TransferReceiptLine_LT.IsEmpty());
                end;


            PrintMatrixContainer_PT."Source Table" = Database::"Return Shipment Line":
                begin
                    ReturnShipmentLine_LT.Reset();
                    ReturnShipmentLine_LT.SetRange("Document No.", PrintMatrixContainer_PT."Document No.");
                    ReturnShipmentLine_LT.SetRange(Type, PrintMatrixContainer_PT.Type);

                    ReturnShipmentLine_LT.SetRange("No.", PrintMatrixContainer_PT."No.");
                    ReturnShipmentLine_LT.SetRange("BET FN Size Run", PrintMatrixContainer_PT."Size Run");
                    ReturnShipmentLine_LT.SetRange("BET FN Size", Size_P);
                    ReturnShipmentLine_LT.SetRange("BET FN Colour", PrintMatrixContainer_PT.Colour);

                    ReturnShipmentLine_LT.SetFilter(Quantity, '<>%1', 0);

                    exit(not ReturnShipmentLine_LT.IsEmpty());
                end;

            PrintMatrixContainer_PT."Source Table" = Database::"Return Receipt Line":
                begin
                    ReturnReceiptLine_LT.Reset();
                    ReturnReceiptLine_LT.SetRange("Document No.", PrintMatrixContainer_PT."Document No.");
                    ReturnReceiptLine_LT.SetRange(Type, PrintMatrixContainer_PT.Type);

                    ReturnReceiptLine_LT.SetRange("No.", PrintMatrixContainer_PT."No.");
                    ReturnReceiptLine_LT.SetRange("BET FN Size Run", PrintMatrixContainer_PT."Size Run");
                    ReturnReceiptLine_LT.SetRange("BET FN Size", Size_P);
                    ReturnReceiptLine_LT.SetRange("BET FN Colour", PrintMatrixContainer_PT.Colour);

                    ReturnReceiptLine_LT.SetFilter(Quantity, '<>%1', 0);

                    exit(not ReturnReceiptLine_LT.IsEmpty());
                end;


            PrintMatrixContainer_PT."Source Table" = Database::"Purch. Cr. Memo Line":
                begin
                    PurchCrMemoLine_LT.Reset();
                    PurchCrMemoLine_LT.SetRange("Document No.", PrintMatrixContainer_PT."Document No.");
                    PurchCrMemoLine_LT.SetRange(Type, PrintMatrixContainer_PT.Type);

                    PurchCrMemoLine_LT.SetRange("No.", PrintMatrixContainer_PT."No.");
                    PurchCrMemoLine_LT.SetRange("BET FN Size Run", PrintMatrixContainer_PT."Size Run");
                    PurchCrMemoLine_LT.SetRange("BET FN Size", Size_P);
                    PurchCrMemoLine_LT.SetRange("BET FN Colour", PrintMatrixContainer_PT.Colour);

                    PurchCrMemoLine_LT.SetFilter(Quantity, '<>%1', 0);

                    exit(not PurchCrMemoLine_LT.IsEmpty());
                end;

            PrintMatrixContainer_PT."Source Table" = Database::"Sales Line":
                begin
                    SalesLine_LT.Reset();
                    SalesLine_LT.SetRange("Document No.", PrintMatrixContainer_PT."Document No.");
                    SalesLine_LT.SetRange("Document Type", PrintMatrixContainer_PT."Document Type");
                    SalesLine_LT.SetRange(Type, PrintMatrixContainer_PT.Type);

                    SalesLine_LT.SetRange("No.", PrintMatrixContainer_PT."No.");
                    SalesLine_LT.SetRange("BET FN Size Run", PrintMatrixContainer_PT."Size Run");
                    SalesLine_LT.SetRange("BET FN Size", Size_P);
                    SalesLine_LT.SetRange("BET FN Colour", PrintMatrixContainer_PT.Colour);

                    SalesLine_LT.SetFilter(Quantity, '<>%1', 0);

                    exit(not SalesLine_LT.IsEmpty());
                end;


            PrintMatrixContainer_PT."Source Table" = Database::"Sales Invoice Line":
                begin
                    SalesInvoiceLine_LT.Reset();
                    SalesInvoiceLine_LT.SetRange("Document No.", PrintMatrixContainer_PT."Document No.");
                    SalesInvoiceLine_LT.SetRange(Type, PrintMatrixContainer_PT.Type);

                    SalesInvoiceLine_LT.SetRange("No.", PrintMatrixContainer_PT."No.");
                    SalesInvoiceLine_LT.SetRange("BET FN Size Run", PrintMatrixContainer_PT."Size Run");
                    SalesInvoiceLine_LT.SetRange("BET FN Size", Size_P);
                    SalesInvoiceLine_LT.SetRange("BET FN Colour", PrintMatrixContainer_PT.Colour);

                    SalesInvoiceLine_LT.SetFilter(Quantity, '<>%1', 0);

                    exit(not SalesInvoiceLine_LT.IsEmpty());
                end;

            PrintMatrixContainer_PT."Source Table" = Database::"Sales Shipment Line":
                begin
                    SalesShipmentLine_LT.Reset();
                    SalesShipmentLine_LT.SetRange("Document No.", PrintMatrixContainer_PT."Document No.");
                    SalesShipmentLine_LT.SetRange(Type, PrintMatrixContainer_PT.Type);

                    SalesShipmentLine_LT.SetRange("No.", PrintMatrixContainer_PT."No.");
                    SalesShipmentLine_LT.SetRange("BET FN Size Run", PrintMatrixContainer_PT."Size Run");
                    SalesShipmentLine_LT.SetRange("BET FN Size", Size_P);
                    SalesShipmentLine_LT.SetRange("BET FN Colour", PrintMatrixContainer_PT.Colour);

                    SalesShipmentLine_LT.SetFilter(Quantity, '<>%1', 0);

                    exit(not SalesShipmentLine_LT.IsEmpty());
                end;

            PrintMatrixContainer_PT."Source Table" = Database::"Sales Cr.Memo Line":
                begin
                    SalesCrMemoLine_LT.Reset();
                    SalesCrMemoLine_LT.SetRange("Document No.", PrintMatrixContainer_PT."Document No.");
                    SalesCrMemoLine_LT.SetRange(Type, PrintMatrixContainer_PT.Type);

                    SalesCrMemoLine_LT.SetRange("No.", PrintMatrixContainer_PT."No.");
                    SalesCrMemoLine_LT.SetRange("BET FN Size Run", PrintMatrixContainer_PT."Size Run");
                    SalesCrMemoLine_LT.SetRange("BET FN Size", Size_P);
                    SalesCrMemoLine_LT.SetRange("BET FN Colour", PrintMatrixContainer_PT.Colour);

                    SalesCrMemoLine_LT.SetFilter(Quantity, '<>%1', 0);

                    exit(not SalesCrMemoLine_LT.IsEmpty());
                end;

            PrintMatrixContainer_PT."Source Table" = Database::"BET FN Package Line":
                begin
                    PackageLine_LT.Reset();
                    PackageLine_LT.SetRange("Document No.", PrintMatrixContainer_PT."Document No.");

                    PackageLine_LT.SetRange("Item No.", PrintMatrixContainer_PT."No.");
                    PackageLine_LT.SetRange("Size Run", PrintMatrixContainer_PT."Size Run");
                    PackageLine_LT.SetRange(Size, Size_P);
                    PackageLine_LT.SetRange(Colour, PrintMatrixContainer_PT.Colour);

                    PackageLine_LT.SetFilter(Quantity, '<>%1', 0);

                    exit(not PackageLine_LT.IsEmpty());
                end;



            else
                //Variante Immer einfügen
                exit(true)
        end;
    end;

    [Scope('OnPrem')]
    procedure GetPrintSize_FN(SizeRunCode_P: Code[10]; Size_P: Code[10]): Code[10]
    var
        SizesAssigned_LT: Record "BET FN Sizes Assigned";
    begin
        // Aufruf zum Befüllen des Print Matrix Containers
        Clear(SizesAssigned_LT);
        if SizesAssigned_LT.Get(SizeRunCode_P, Size_P) then
            exit(SizesAssigned_LT."Print Size")
        else
            exit(Size_P);
    end;

    [Obsolete('Replaced by GetItemRefSalesOrder().', '17.0')]
    procedure GetCrossRefSalesOrder_FN(var ItemCrossReference_PT: Record "Item Cross Reference"; var PrintMatrixContainer_PT: Record "BET FN Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "BET FN Print Matrix Cntr Ent")
    var
        SalesLine_LT: Record "Sales Line";
        PrintMatrixContainer_LT: Record "BET FN Print Matrix Container";
    begin
        ItemCrossReference_PT.Reset();
        ItemCrossReference_PT.DeleteAll();

        PrintMatrixContainerEntry_PT.Reset();
        PrintMatrixContainerEntry_PT.SetRange("Entry No.", PrintMatrixContainer_PT."Entry No.");

        if PrintMatrixContainerEntry_PT.Find('-') then
            repeat
                SalesLine_LT.Get(PrintMatrixContainer_LT."Document Type"::Order,
                  PrintMatrixContainerEntry_PT."Document No.", PrintMatrixContainerEntry_PT."Document Line No.");
                if SalesLine_LT.Type = SalesLine_LT.Type::Item then
                    GetCustItemVarUOMCrossRef_FN(
                                                 SalesLine_LT."Sell-to Customer No."
                                                , SalesLine_LT."No."
                                                , SalesLine_LT."Variant Code"
                                                , SalesLine_LT."Unit of Measure Code"
                                                , ItemCrossReference_PT
                      );
            until PrintMatrixContainerEntry_PT.Next() = 0;
    end;

    procedure GetItemRefSalesOrder(var ItemReference_PT: Record "Item Reference"; var PrintMatrixContainer_PT: Record "BET FN Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "BET FN Print Matrix Cntr Ent")
    var
        SalesLine_LT: Record "Sales Line";
        PrintMatrixContainer_LT: Record "BET FN Print Matrix Container";
    begin
        ItemReference_PT.Reset();
        ItemReference_PT.DeleteAll();

        PrintMatrixContainerEntry_PT.Reset();
        PrintMatrixContainerEntry_PT.SetRange("Entry No.", PrintMatrixContainer_PT."Entry No.");

        if PrintMatrixContainerEntry_PT.Find('-') then
            repeat
                SalesLine_LT.Get(PrintMatrixContainer_LT."Document Type"::Order,
                  PrintMatrixContainerEntry_PT."Document No.", PrintMatrixContainerEntry_PT."Document Line No.");
                if SalesLine_LT.Type = SalesLine_LT.Type::Item then
                    GetCustItemVarUOMItemReference(
                                                 SalesLine_LT."Sell-to Customer No."
                                                , SalesLine_LT."No."
                                                , SalesLine_LT."Variant Code"
                                                , SalesLine_LT."Unit of Measure Code"
                                                , ItemReference_PT
                      );
            until PrintMatrixContainerEntry_PT.Next() = 0;
    end;

    [Obsolete('Replaced by GetItemRefSalesInvoic().', '17.0')]
    procedure GetCrossRefSalesInvoice_FN(var ItemCrossReference_PT: Record "Item Cross Reference"; var PrintMatrixContainer_PT: Record "BET FN Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "BET FN Print Matrix Cntr Ent")
    var
        SalesInvoiceLine_LT: Record "Sales Invoice Line";
    begin
        ItemCrossReference_PT.Reset();
        ItemCrossReference_PT.DeleteAll();

        PrintMatrixContainerEntry_PT.Reset();
        PrintMatrixContainerEntry_PT.SetRange("Entry No.", PrintMatrixContainer_PT."Entry No.");

        if PrintMatrixContainerEntry_PT.Find('-') then
            repeat
                SalesInvoiceLine_LT.Get(
                  PrintMatrixContainerEntry_PT."Document No.", PrintMatrixContainerEntry_PT."Document Line No.");
                if SalesInvoiceLine_LT.Type = SalesInvoiceLine_LT.Type::Item then
                    GetCustItemVarUOMCrossRef_FN(
                                                 SalesInvoiceLine_LT."Sell-to Customer No."
                                                , SalesInvoiceLine_LT."No."
                                                , SalesInvoiceLine_LT."Variant Code"
                                                , SalesInvoiceLine_LT."Unit of Measure Code"
                                                , ItemCrossReference_PT
                      );
            until PrintMatrixContainerEntry_PT.Next() = 0;
    end;

    procedure GetItemRefSalesInvoice(var ItemReference_PT: Record "Item Reference"; var PrintMatrixContainer_PT: Record "BET FN Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "BET FN Print Matrix Cntr Ent")
    var
        SalesInvoiceLine_LT: Record "Sales Invoice Line";
    begin
        ItemReference_PT.Reset();
        ItemReference_PT.DeleteAll();

        PrintMatrixContainerEntry_PT.Reset();
        PrintMatrixContainerEntry_PT.SetRange("Entry No.", PrintMatrixContainer_PT."Entry No.");

        if PrintMatrixContainerEntry_PT.Find('-') then
            repeat
                SalesInvoiceLine_LT.Get(
                  PrintMatrixContainerEntry_PT."Document No.", PrintMatrixContainerEntry_PT."Document Line No.");
                if SalesInvoiceLine_LT.Type = SalesInvoiceLine_LT.Type::Item then
                    GetCustItemVarUOMItemReference(
                                                 SalesInvoiceLine_LT."Sell-to Customer No."
                                                , SalesInvoiceLine_LT."No."
                                                , SalesInvoiceLine_LT."Variant Code"
                                                , SalesInvoiceLine_LT."Unit of Measure Code"
                                                , ItemReference_PT
                      );
            until PrintMatrixContainerEntry_PT.Next() = 0;
    end;

    [Obsolete('Replaced by GetItemRefSalesCrMemo().', '17.0')]
    procedure GetCrossRefSalesCrMemo_FN(var ItemCrossReference_PT: Record "Item Cross Reference"; var PrintMatrixContainer_PT: Record "BET FN Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "BET FN Print Matrix Cntr Ent")
    var
        SalesCrMemoLine_LT: Record "Sales Cr.Memo Line";
    begin
        ItemCrossReference_PT.Reset();
        ItemCrossReference_PT.DeleteAll();

        PrintMatrixContainerEntry_PT.Reset();
        PrintMatrixContainerEntry_PT.SetRange("Entry No.", PrintMatrixContainer_PT."Entry No.");

        if PrintMatrixContainerEntry_PT.Find('-') then
            repeat
                SalesCrMemoLine_LT.Get(
                  PrintMatrixContainerEntry_PT."Document No.", PrintMatrixContainerEntry_PT."Document Line No.");
                if SalesCrMemoLine_LT.Type = SalesCrMemoLine_LT.Type::Item then
                    GetCustItemVarUOMCrossRef_FN(
                                                   SalesCrMemoLine_LT."Sell-to Customer No."
                                                  , SalesCrMemoLine_LT."No."
                                                  , SalesCrMemoLine_LT."Variant Code"
                                                  , SalesCrMemoLine_LT."Unit of Measure Code"
                                                  , ItemCrossReference_PT
                                                  );
            until PrintMatrixContainerEntry_PT.Next() = 0;
    end;

    procedure GetItemRefSalesCrMemo(var ItemReference_PT: Record "Item Reference"; var PrintMatrixContainer_PT: Record "BET FN Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "BET FN Print Matrix Cntr Ent")
    var
        SalesCrMemoLine_LT: Record "Sales Cr.Memo Line";
    begin
        ItemReference_PT.Reset();
        ItemReference_PT.DeleteAll();

        PrintMatrixContainerEntry_PT.Reset();
        PrintMatrixContainerEntry_PT.SetRange("Entry No.", PrintMatrixContainer_PT."Entry No.");

        if PrintMatrixContainerEntry_PT.Find('-') then
            repeat
                SalesCrMemoLine_LT.Get(
                  PrintMatrixContainerEntry_PT."Document No.", PrintMatrixContainerEntry_PT."Document Line No.");
                if SalesCrMemoLine_LT.Type = SalesCrMemoLine_LT.Type::Item then
                    GetCustItemVarUOMItemReference(
                                                   SalesCrMemoLine_LT."Sell-to Customer No."
                                                  , SalesCrMemoLine_LT."No."
                                                  , SalesCrMemoLine_LT."Variant Code"
                                                  , SalesCrMemoLine_LT."Unit of Measure Code"
                                                  , ItemReference_PT
                                                  );
            until PrintMatrixContainerEntry_PT.Next() = 0;
    end;

    [Obsolete('Replaced by GetItemRefPostedWhseShip().', '17.0')]
    procedure GetCrossRefPostedWhseShip_FN(var ItemCrossReference_PT: Record "Item Cross Reference"; var PrintMatrixContainer_PT: Record "BET FN Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "BET FN Print Matrix Cntr Ent")
    var
        PostedWhseShipmentHeader_LT: Record "Posted Whse. Shipment Header";
        PostedWhseShipmentLine_LT: Record "Posted Whse. Shipment Line";
    begin
        ItemCrossReference_PT.Reset();
        ItemCrossReference_PT.DeleteAll();

        PrintMatrixContainerEntry_PT.Reset();
        PrintMatrixContainerEntry_PT.SetRange("Entry No.", PrintMatrixContainer_PT."Entry No.");

        PostedWhseShipmentHeader_LT.Get(PrintMatrixContainerEntry_PT."Document No.");

        if PrintMatrixContainerEntry_PT.Find('-') then
            repeat
                PostedWhseShipmentLine_LT.Get(
                  PrintMatrixContainerEntry_PT."Document No.", PrintMatrixContainerEntry_PT."Document Line No.");
                GetCustItemVarUOMCrossRef_FN(
                                               PostedWhseShipmentLine_LT."Destination No."
                                              , PostedWhseShipmentLine_LT."Item No."
                                              , PostedWhseShipmentLine_LT."Variant Code"
                                              , PostedWhseShipmentLine_LT."Unit of Measure Code"
                                              , ItemCrossReference_PT
                  );
            until PrintMatrixContainerEntry_PT.Next() = 0;
    end;

    procedure GetItemRefPostedWhseShip(var ItemReference_PT: Record "Item Reference"; var PrintMatrixContainer_PT: Record "BET FN Print Matrix Container"; var PrintMatrixContainerEntry_PT: Record "BET FN Print Matrix Cntr Ent")
    var
        PostedWhseShipmentHeader_LT: Record "Posted Whse. Shipment Header";
        PostedWhseShipmentLine_LT: Record "Posted Whse. Shipment Line";
    begin
        ItemReference_PT.Reset();
        ItemReference_PT.DeleteAll();

        PrintMatrixContainerEntry_PT.Reset();
        PrintMatrixContainerEntry_PT.SetRange("Entry No.", PrintMatrixContainer_PT."Entry No.");

        PostedWhseShipmentHeader_LT.Get(PrintMatrixContainerEntry_PT."Document No.");

        if PrintMatrixContainerEntry_PT.Find('-') then
            repeat
                PostedWhseShipmentLine_LT.Get(
                  PrintMatrixContainerEntry_PT."Document No.", PrintMatrixContainerEntry_PT."Document Line No.");
                GetCustItemVarUOMItemReference(
                                               PostedWhseShipmentLine_LT."Destination No."
                                              , PostedWhseShipmentLine_LT."Item No."
                                              , PostedWhseShipmentLine_LT."Variant Code"
                                              , PostedWhseShipmentLine_LT."Unit of Measure Code"
                                              , ItemReference_PT
                  );
            until PrintMatrixContainerEntry_PT.Next() = 0;
    end;

    [Obsolete('Replaced by GetCustItemVarUOMItemReference().', '17.0')]
    procedure GetCustItemVarUOMCrossRef_FN(CustomerNo_P: Code[20]; ItemNo_P: Code[20]; VariantCode_P: Code[10]; UOM_P: Code[10]; var ItemCrossReference_PT: Record "Item Cross Reference")
    var
        ItemCrossReference_LT: Record "Item Cross Reference";
        Find_L: Boolean;
    begin
        if CustomerNo_P = '' then
            exit;


        ItemCrossReference_LT.SetRange("Item No.", ItemNo_P);
        ItemCrossReference_LT.SetRange("Variant Code", VariantCode_P);
        ItemCrossReference_LT.SetFilter("Unit of Measure", '%1|%2', UOM_P, '');
        ItemCrossReference_LT.SetRange("Cross-Reference Type", ItemCrossReference_LT."Cross-Reference Type"::Customer);
        ItemCrossReference_LT.SetRange("Cross-Reference Type No.", CustomerNo_P);

        // 1. Versuch
        if ItemCrossReference_LT.FindFirst() then begin
            PutCrossRef_FN(ItemCrossReference_LT, ItemCrossReference_PT);
            Find_L := true;
        end;

        // 2. Versuch
        if not Find_L then begin
            ItemCrossReference_LT.SetFilter("Variant Code", '%1', '');
            if ItemCrossReference_LT.FindFirst() then begin
                PutCrossRef_FN(ItemCrossReference_LT, ItemCrossReference_PT);
                Find_L := true;
            end;
        end;

        // weitere Versuche...
    end;

    procedure GetCustItemVarUOMItemReference(CustomerNo_P: Code[20]; ItemNo_P: Code[20]; VariantCode_P: Code[10]; UOM_P: Code[10]; var ItemReference_PT: Record "Item Reference")
    var
        ItemReference_LT: Record "Item Reference";
        Find_L: Boolean;
    begin
        if CustomerNo_P = '' then
            exit;


        ItemReference_LT.SetRange("Item No.", ItemNo_P);
        ItemReference_LT.SetRange("Variant Code", VariantCode_P);
        ItemReference_LT.SetFilter("Unit of Measure", '%1|%2', UOM_P, '');
        ItemReference_LT.SetRange("Reference Type", ItemReference_LT."Reference Type"::Customer);
        ItemReference_LT.SetRange("Reference Type No.", CustomerNo_P);

        // 1. Versuch
        if ItemReference_LT.FindFirst() then begin
            PutItemReference(ItemReference_LT, ItemReference_PT);
            Find_L := true;
        end;

        // 2. Versuch
        if not Find_L then begin
            ItemReference_LT.SetFilter("Variant Code", '%1', '');
            if ItemReference_LT.FindFirst() then begin
                PutItemReference(ItemReference_LT, ItemReference_PT);
                Find_L := true;
            end;
        end;

        // weitere Versuche...
    end;

    [Obsolete('Replaced by PutItemReference_FN().', '17.0')]
    procedure PutCrossRef_FN(ItemCrossReference_PT: Record "Item Cross Reference"; var ItemCrossReference_RPT: Record "Item Cross Reference")
    var
        ItemVariant_LT: Record "Item Variant";
    begin
        if not ItemCrossReference_RPT.Get(ItemCrossReference_PT."Item No.",
                                              ItemCrossReference_PT."Variant Code",
                                              ItemCrossReference_PT."Unit of Measure",
                                              ItemCrossReference_PT."Cross-Reference Type",
                                              ItemCrossReference_PT."Cross-Reference Type No.",
                                              ItemCrossReference_PT."Cross-Reference No.")
            then begin
            ItemCrossReference_RPT.Init();
            ItemCrossReference_RPT."Item No." := ItemCrossReference_PT."Item No.";
            ItemCrossReference_RPT."Variant Code" := ItemCrossReference_PT."Variant Code";
            ItemCrossReference_RPT."Unit of Measure" := ItemCrossReference_PT."Unit of Measure";
            ItemCrossReference_RPT."Cross-Reference Type" := ItemCrossReference_PT."Cross-Reference Type";
            ItemCrossReference_RPT."Cross-Reference Type No." := ItemCrossReference_PT."Cross-Reference Type No.";
            ItemCrossReference_RPT."Cross-Reference No." := ItemCrossReference_PT."Cross-Reference No.";
            if ItemVariant_LT.Get(ItemCrossReference_PT."Item No.", ItemCrossReference_PT."Variant Code") then begin
                // ItemCrossReference_RPT."Size Run tmp." := ItemVariant_LT."Size Run";
                // ItemCrossReference_RPT."Size tmp." := ItemVariant_LT.Size;
                // ItemCrossReference_RPT."Colour tmp." := ItemVariant_LT.Colour;
            end;
            ItemCrossReference_RPT.Insert();
        end;
    end;

    procedure PutItemReference(ItemReference_PT: Record "Item Reference"; var ItemReference_RPT: Record "Item Reference")
    var
        ItemVariant_LT: Record "Item Variant";
    begin
        if not ItemReference_RPT.Get(ItemReference_PT."Item No.",
                                              ItemReference_PT."Variant Code",
                                              ItemReference_PT."Unit of Measure",
                                              ItemReference_PT."Reference Type",
                                              ItemReference_PT."Reference Type No.",
                                              ItemReference_PT."Reference No.")
            then begin
            ItemReference_RPT.Init();
            ItemReference_RPT."Item No." := ItemReference_RPT."Item No.";
            ItemReference_RPT."Variant Code" := ItemReference_RPT."Variant Code";
            ItemReference_RPT."Unit of Measure" := ItemReference_RPT."Unit of Measure";
            ItemReference_RPT."Reference Type" := ItemReference_RPT."Reference Type";
            ItemReference_RPT."Reference Type No." := ItemReference_RPT."Reference Type No.";
            ItemReference_RPT."Reference No." := ItemReference_RPT."Reference No.";
            if ItemVariant_LT.Get(ItemReference_RPT."Item No.", ItemReference_RPT."Variant Code") then begin
                ItemReference_RPT."Size Run tmp." := ItemVariant_LT."BET FN Size Run";
                ItemReference_RPT."Size tmp." := ItemVariant_LT."BET FN Size";
                ItemReference_RPT."Colour tmp." := ItemVariant_LT."BET FN Colour";
            end;
            ItemReference_RPT.Insert();
        end;
    end;

    [Scope('OnPrem')]
    procedure GenerateMatrixData_FN(var RecRef: RecordRef; SetWanted: Option Initial,Previous,Same,Next,PreviousColumn,NextColumn; MaximumSetLength: Integer; FirstCaptionFieldNo: Integer; SecondCaptionFieldNo: Integer; var PKFirstRecInCurrSet: Text[1024]; var CaptionSet: array[32] of Text[1024]; var CaptionRange: Text[1024]; var CurrSetLength: Integer)
    var
        Steps: Integer;
        PreviousColumnSetCouldNotBeFoundErr: Label 'The previous column set could not be found.';
    begin
        // beterna CLI 24.02.19
        // Kopie von GenerateMatrixData, erweitert um zweite CaptionFieldNo
        Clear(CaptionSet);
        CaptionRange := '';
        CurrSetLength := 0;

        if RecRef.IsEmpty() then begin
            PKFirstRecInCurrSet := '';
            exit;
        end;

        case SetWanted of
            SetWanted::Initial:
                RecRef.FindFirst();
            SetWanted::Previous:
                begin
                    RecRef.SetPosition(PKFirstRecInCurrSet);
                    RecRef.Find('=');
                    Steps := RecRef.Next(-MaximumSetLength);
                    if not (Steps in [-MaximumSetLength, 0]) then
                        RecRef.FindFirst();
                end;
            SetWanted::Same:
                begin
                    RecRef.SetPosition(PKFirstRecInCurrSet);
                    RecRef.Find('=')
                end;
            SetWanted::Next:
                begin
                    RecRef.SetPosition(PKFirstRecInCurrSet);
                    RecRef.Find('=');
                    if not (RecRef.Next(MaximumSetLength) = MaximumSetLength) then begin
                        RecRef.SetPosition(PKFirstRecInCurrSet);
                        RecRef.Find('=');
                    end;
                end;
            SetWanted::PreviousColumn:
                begin
                    RecRef.SetPosition(PKFirstRecInCurrSet);
                    RecRef.Find('=');
                    Steps := RecRef.Next(-1);
                    if not (Steps in [-1, 0]) then
                        Error(PreviousColumnSetCouldNotBeFoundErr);
                end;
            SetWanted::NextColumn:
                begin
                    RecRef.SetPosition(PKFirstRecInCurrSet);
                    RecRef.Find('=');
                    if not (RecRef.Next(1) = 1) then begin
                        RecRef.SetPosition(PKFirstRecInCurrSet);
                        RecRef.Find('=');
                    end;
                end;
        end;

        PKFirstRecInCurrSet := RecRef.GetPosition();

        repeat
            CurrSetLength := CurrSetLength + 1;
            CaptionSet[CurrSetLength] := Format(RecRef.Field(FirstCaptionFieldNo).Value())
                                         + ' '
                                         + Format(RecRef.Field(SecondCaptionFieldNo).Value());
        until (CurrSetLength = MaximumSetLength) or (RecRef.Next() <> 1);

        if CurrSetLength = 1 then
            CaptionRange := CaptionSet[1]
        else
            CaptionRange := CaptionSet[1] + '..' + CaptionSet[CurrSetLength];
    end;
}

