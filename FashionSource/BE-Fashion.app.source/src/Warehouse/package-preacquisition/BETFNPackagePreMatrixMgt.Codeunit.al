codeunit 5581062 "BET FN Package Pre. Matrix Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN Package Pre. Int. P." = rmid,
                      tabledata "BET FN Package Pre. Variant" = rmid,
                      tabledata "BET FN Package Preacqu. Header" = rm,
                      tabledata "BET FN Package Preacqu. Line" = rmid,
                      tabledata "BET FN Package Preacqu. Lot" = rmid,
                      tabledata "BET FN Package Preacqu. Matrix" = rid,
                      tabledata "BET FN Package Preacqu. Unit" = rmid,
                      tabledata "BET FN Sizes Assigned" = rid,
                      tabledata "BET FN Size Runs Total" = rimd,
                      tabledata "Item" = r,
                      tabledata "Item Variant" = r;

    var
        TempBETFNPackagePreVariant: Record "BET FN Package Pre. Variant" temporary;

    procedure OpenMatrix(BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header")
    var
        BETFNPackagePreMatrix: Page "BET FN Package Pre. Matrix";
        StatusErr: Label 'Matrix capture can only be used in state %1 or %2.', Comment = '%1 %2';
    begin
        if not (BETFNPackagePreacquHeader.Status in [BETFNPackagePreacquHeader.Status::"Purchase Orders Assigned", BETFNPackagePreacquHeader.Status::"Processing Packages"]) then
            Error(StatusErr, Format(BETFNPackagePreacquHeader.Status::"Purchase Orders Assigned"), Format(BETFNPackagePreacquHeader.Status::"Processing Packages"));

        BETFNPackagePreacquHeader.TestField("Input by Scanning", false);

        Clear(BETFNPackagePreMatrix);
        BETFNPackagePreMatrix.SetPackageHeader(BETFNPackagePreacquHeader);
        BETFNPackagePreMatrix.LookupMode(true);
        BETFNPackagePreMatrix.RunModal();
    end;

    procedure CreateMatrix(var BETFNPackagePreacquMatrix: Record "BET FN Package Preacqu. Matrix"; BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header";
                           var BETFNSizeRunsTotal: Record "BET FN Size Runs Total"; var Sizes: array[10, 20] of Code[10]; var BETFNPackagePreacquUnit: Record "BET FN Package Preacqu. Unit";
                           var BETFNPackagePreacquLot: Record "BET FN Package Preacqu. Lot"; var BETFNPackagePreVariant: Record "BET FN Package Pre. Variant";
                           var BETFNPackagePreIntP: Record "BET FN Package Pre. Int. P."; var BETFNPackagePreacquLine: Record "BET FN Package Preacqu. Line"; var FromSizeNo: Integer;
                           var ToSizeNo: Integer)
    var
        BETFNPackagePreIntP2: Record "BET FN Package Pre. Int. P.";
        TempBETFNPackagePreIntP: Record "BET FN Package Pre. Int. P." temporary;
        BETFNPackagePreVariant2: Record "BET FN Package Pre. Variant";
        BETFNPackagePreVariant3: Record "BET FN Package Pre. Variant";
        BETFNPackagePreacquLine2: Record "BET FN Package Preacqu. Line";
        xSizeRun: Code[10];
        xColour: Code[35];
        LineType: Enum "BET FN Package P. M. Line Type";
        LineNoOutstQtyToPack: Integer;
        LineNoPOrderQty: Integer;
        LineNoQtyPacked: Integer;
        LineNoQtyToPack: Integer;
        NextLineNo: Integer;
        TotalNoOfPackages: Integer;
    begin
        BETFNPackagePreacquMatrix.Reset();
        BETFNPackagePreacquMatrix.DeleteAll();

        if not TempBETFNPackagePreIntP.IsTemporary() then
            Error('');

        Clear(xColour);
        Clear(xSizeRun);
        Clear(NextLineNo);
        BETFNPackagePreVariant2.Reset();
        BETFNPackagePreVariant2.SetCurrentKey("Document No.", Colour, "Size Run Sequence", "Size Run", "Size Sequence", Size);
        BETFNPackagePreVariant2.SetRange("Document No.", BETFNPackagePreacquHeader."No.");
        BETFNPackagePreVariant2.SetRange("Item No.", BETFNPackagePreacquHeader."Item No.");
        if BETFNPackagePreVariant2.FindSet(false) then
            repeat
                if (BETFNPackagePreVariant2.Colour <> xColour) or (BETFNPackagePreVariant2."Size Run" <> xSizeRun) then begin
                    // Gesamtmengen berechnen
                    BETFNPackagePreVariant3.Reset();
                    BETFNPackagePreVariant3.SetRange("Document No.", BETFNPackagePreacquHeader."No.");
                    BETFNPackagePreVariant3.SetRange("Item No.", BETFNPackagePreVariant2."Item No.");
                    BETFNPackagePreVariant3.SetRange(Colour, BETFNPackagePreVariant2.Colour);
                    BETFNPackagePreVariant3.SetRange("Size Run", BETFNPackagePreVariant2."Size Run");
                    BETFNPackagePreVariant3.CalcSums("Purchase Order Quantity", "Quantity to Pack", "Quantity Packed");

                    Clear(TotalNoOfPackages);
                    TempBETFNPackagePreIntP.Reset();
                    TempBETFNPackagePreIntP.DeleteAll();
                    BETFNPackagePreacquLine2.Reset();
                    BETFNPackagePreacquLine2.SetRange("Document No.", BETFNPackagePreVariant2."Document No.");
                    BETFNPackagePreacquLine2.SetRange("Item No.", BETFNPackagePreVariant2."Item No.");
                    BETFNPackagePreacquLine2.SetRange(Colour, BETFNPackagePreVariant2.Colour);
                    BETFNPackagePreacquLine2.SetRange("Size Run", BETFNPackagePreVariant2."Size Run");
                    if BETFNPackagePreacquLine2.FindSet(false) then
                        repeat
                            BETFNPackagePreIntP2.Get(BETFNPackagePreacquLine2."Document No.", BETFNPackagePreacquLine2."Internal Package No.");
                            if not TempBETFNPackagePreIntP.Get(BETFNPackagePreIntP2."Document No.", BETFNPackagePreIntP2."Internal Package No.") then begin
                                TempBETFNPackagePreIntP.Init();
                                TempBETFNPackagePreIntP := BETFNPackagePreIntP2;
                                TempBETFNPackagePreIntP.Insert();
                                TotalNoOfPackages += TempBETFNPackagePreIntP."No. of Packages";
                            end;
                        until BETFNPackagePreacquLine2.Next() = 0;

                    // Leerzeile
                    if NextLineNo > 0 then
                        CreateMatrixLine(BETFNPackagePreacquMatrix, BETFNPackagePreacquHeader, NextLineNo, BETFNPackagePreVariant2.Colour, BETFNPackagePreVariant2."Size Run",
                                         BETFNPackagePreVariant2."Size Run Sequence", BETFNPackagePreVariant2."Size Run Group", LineType::Empty, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);

                    // Bestellmengenzeile
                    CreateMatrixLine(BETFNPackagePreacquMatrix, BETFNPackagePreacquHeader, NextLineNo, BETFNPackagePreVariant2.Colour, BETFNPackagePreVariant2."Size Run",
                                     BETFNPackagePreVariant2."Size Run Sequence", BETFNPackagePreVariant2."Size Run Group", LineType::"Order Quantity", NextLineNo + 1,
                                     NextLineNo + 2, NextLineNo + 3, NextLineNo + 4, 0, 0, 0, 0, 0, 0, 0, BETFNPackagePreVariant3."Purchase Order Quantity");
                    LineNoPOrderQty := NextLineNo;

                    // Menge-zu-packen-Zeile
                    CreateMatrixLine(BETFNPackagePreacquMatrix, BETFNPackagePreacquHeader, NextLineNo, BETFNPackagePreVariant2.Colour, BETFNPackagePreVariant2."Size Run",
                                     BETFNPackagePreVariant2."Size Run Sequence", BETFNPackagePreVariant2."Size Run Group", LineType::"Quantity to Pack", LineNoPOrderQty,
                                     NextLineNo + 1, NextLineNo + 2, NextLineNo + 3, 0, 0, 0, 0, 0, 0, 0, BETFNPackagePreVariant3."Quantity to Pack");
                    LineNoQtyToPack := NextLineNo;

                    // Restmenge-zu-packen-Zeile
                    CreateMatrixLine(BETFNPackagePreacquMatrix, BETFNPackagePreacquHeader, NextLineNo, BETFNPackagePreVariant2.Colour, BETFNPackagePreVariant2."Size Run",
                                     BETFNPackagePreVariant2."Size Run Sequence", BETFNPackagePreVariant2."Size Run Group", LineType::"Outstanding Qty. to Pack", LineNoPOrderQty,
                                     LineNoQtyToPack, NextLineNo + 1, NextLineNo + 2, 0, 0, 0, 0, 0, 0, 0, BETFNPackagePreVariant3."Quantity to Pack" - BETFNPackagePreVariant3."Quantity Packed");
                    LineNoOutstQtyToPack := NextLineNo;

                    // Menge-gepackt-Zeile
                    CreateMatrixLine(BETFNPackagePreacquMatrix, BETFNPackagePreacquHeader, NextLineNo, BETFNPackagePreVariant2.Colour, BETFNPackagePreVariant2."Size Run",
                                     BETFNPackagePreVariant2."Size Run Sequence", BETFNPackagePreVariant2."Size Run Group", LineType::"Quantity Packed", LineNoPOrderQty,
                                     LineNoQtyToPack, LineNoOutstQtyToPack, NextLineNo + 1, 0, 0, 0, 0, 0, 0, TotalNoOfPackages, BETFNPackagePreVariant3."Quantity Packed");
                    LineNoQtyPacked := NextLineNo;

                    OnCreateMatrixBeforeCreatePackageLines(BETFNPackagePreacquMatrix, BETFNPackagePreacquHeader, NextLineNo, BETFNPackagePreVariant2);

                    // Paketzeilen
                    BETFNPackagePreIntP2.Reset();
                    BETFNPackagePreIntP2.SetRange("Document No.", BETFNPackagePreVariant2."Document No.");
                    if BETFNPackagePreIntP2.FindSet(false) then
                        repeat
                            BETFNPackagePreacquLine2.Reset();
                            BETFNPackagePreacquLine2.SetRange("Document No.", BETFNPackagePreVariant2."Document No.");
                            BETFNPackagePreacquLine2.SetRange("Internal Package No.", BETFNPackagePreIntP2."Internal Package No.");
                            BETFNPackagePreacquLine2.SetRange("Item No.", BETFNPackagePreVariant2."Item No.");
                            BETFNPackagePreacquLine2.SetRange(Colour, BETFNPackagePreVariant2.Colour);
                            BETFNPackagePreacquLine2.SetRange("Size Run", BETFNPackagePreVariant2."Size Run");
                            BETFNPackagePreacquLine2.CalcSums(Quantity);

                            CreateMatrixLine(BETFNPackagePreacquMatrix, BETFNPackagePreacquHeader, NextLineNo, BETFNPackagePreVariant2.Colour, BETFNPackagePreVariant2."Size Run",
                                             BETFNPackagePreVariant2."Size Run Sequence", BETFNPackagePreVariant2."Size Run Group", LineType::Package, LineNoPOrderQty,
                                             LineNoQtyToPack, LineNoOutstQtyToPack, LineNoQtyPacked, BETFNPackagePreIntP2.Lenght, BETFNPackagePreIntP2.Width,
                                             BETFNPackagePreIntP2.Height, BETFNPackagePreIntP2."Net Weight", BETFNPackagePreIntP2."Gross Weight", BETFNPackagePreIntP2."Internal Package No.",
                                             BETFNPackagePreIntP2."No. of Packages", BETFNPackagePreacquLine2.Quantity * BETFNPackagePreIntP2."No. of Packages");
                        until BETFNPackagePreIntP2.Next() = 0;

                    OnCreateMatrixAfterCreatePackageLines(BETFNPackagePreacquMatrix, BETFNPackagePreacquHeader, NextLineNo, BETFNPackagePreVariant2);
                end;

                xColour := BETFNPackagePreVariant2.Colour;
                xSizeRun := BETFNPackagePreVariant2."Size Run";
            until BETFNPackagePreVariant2.Next() = 0;

        // Größenarray füllen
        FromSizeNo := 1;
        ToSizeNo := BETFNPackagePreacquHeader."No. of Matrix Fields";
        CreateSizeArray(BETFNPackagePreacquHeader, BETFNSizeRunsTotal, Sizes, FromSizeNo, ToSizeNo);

        // Globale temp. Tabellen füllen zur Änderungsverfolgung
        SetGlobalTemps(BETFNPackagePreacquHeader, BETFNPackagePreacquUnit, BETFNPackagePreacquLot, BETFNPackagePreVariant, BETFNPackagePreIntP, BETFNPackagePreacquLine);

        // Matrix füllen
        FillMatrixLines(BETFNPackagePreacquHeader, BETFNPackagePreacquUnit, BETFNPackagePreacquLot, BETFNPackagePreVariant, BETFNPackagePreacquLine, BETFNPackagePreacquMatrix,
                        BETFNSizeRunsTotal, Sizes);

        // Standardsortierung
        BETFNPackagePreacquMatrix.Reset();
        BETFNPackagePreacquMatrix.SetCurrentKey(Sequence, "Line No.");
    end;

    local procedure CreateMatrixLine(var BETFNPackagePreacquMatrix: Record "BET FN Package Preacqu. Matrix"; BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header";
                                     var NextLineNo: Integer; Colour: Code[35]; SizeRun: Code[10]; SizeRunSequence: Integer; SizeRunGroup: Code[10]; LineType: Enum "BET FN Package P. M. Line Type";
                                     LineNoPOrderQty: Integer; LineNoQtyToPack: Integer; LineNoOutstQtyToPack: Integer; LineNoQtyPacked: Integer; Length: Decimal;
                                     Width: Decimal; Height: Decimal; NetWeight: Decimal; GrossWeight: Decimal; InternalPackageNo: Integer; NoOfPackages: Integer;
                                     TotalQty: Decimal)
    var
        IsHandled: Boolean;
    begin
        OnBeforeCreateMatrixLine(BETFNPackagePreacquMatrix, BETFNPackagePreacquHeader, NextLineNo, Colour, SizeRun, SizeRunSequence, SizeRunGroup, LineType, LineNoPOrderQty,
                                 LineNoQtyToPack, LineNoOutstQtyToPack, LineNoQtyPacked, Length, Width, Height, NetWeight, GrossWeight, InternalPackageNo, NoOfPackages,
                                 TotalQty, IsHandled);
        if IsHandled then
            exit;

        BETFNPackagePreacquMatrix.Init();
        NextLineNo += 1;
        BETFNPackagePreacquMatrix."Line No." := NextLineNo;
        BETFNPackagePreacquMatrix."Line Type" := LineType;
        if LineType = LineType::Package then
            BETFNPackagePreacquMatrix.Description := Format(BETFNPackagePreacquMatrix."Line Type") + ' ' + Format(InternalPackageNo)
        else
            BETFNPackagePreacquMatrix.Description := Format(BETFNPackagePreacquMatrix."Line Type");
        if BETFNPackagePreacquMatrix.Description = '0' then
            BETFNPackagePreacquMatrix.Description := '';

        BETFNPackagePreacquMatrix."Internal Package No." := InternalPackageNo;
        BETFNPackagePreacquMatrix."Package Preacquisition No." := BETFNPackagePreacquHeader."No.";
        BETFNPackagePreacquMatrix.Colour := Colour;
        BETFNPackagePreacquMatrix."Size Run" := SizeRun;
        BETFNPackagePreacquMatrix."Size Run Sequence" := SizeRunSequence;
        BETFNPackagePreacquMatrix."Size Run Group" := SizeRunGroup;

        BETFNPackagePreacquMatrix."Line No. P. Order Qty." := LineNoPOrderQty;
        BETFNPackagePreacquMatrix."Line No. Qty. to Pack" := LineNoQtyToPack;
        BETFNPackagePreacquMatrix."Line No. Outst. Qty. to Pack" := LineNoOutstQtyToPack;
        BETFNPackagePreacquMatrix."Line No. Qty. Packed" := LineNoQtyPacked;

        BETFNPackagePreacquMatrix.Lenght := Length;
        BETFNPackagePreacquMatrix.Width := Width;
        BETFNPackagePreacquMatrix.Height := Height;
        BETFNPackagePreacquMatrix."Net Weight" := NetWeight;
        BETFNPackagePreacquMatrix."Gross Weight" := GrossWeight;

        BETFNPackagePreacquMatrix."Total Quantity" := TotalQty;
        BETFNPackagePreacquMatrix."No. of Packages" := NoOfPackages;
        BETFNPackagePreacquMatrix.Sequence := GetSequence(BETFNPackagePreacquMatrix);
        OnCreateMatrixLineBeforeInsert(BETFNPackagePreacquMatrix, BETFNPackagePreacquHeader, NextLineNo, LineType);
        BETFNPackagePreacquMatrix.Insert();
    end;

    local procedure CreateSizeArray(BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header"; var BETFNSizeRunsTotal: Record "BET FN Size Runs Total";
                                    var Sizes: array[10, 20] of Code[10]; FromSizeNo: Integer; ToSizeNo: Integer)
    var
        BETFNPackagePreVariant: Record "BET FN Package Pre. Variant";
        TempBETFNSizesAssigned: Record "BET FN Sizes Assigned" temporary;
        CurrSizeNo: Integer;
        Index: Integer;
        Index2: Integer;
    begin
        Clear(Sizes);
        Clear(Index);
        Clear(Index2);

        if not BETFNSizeRunsTotal.IsTemporary() then
            Error('');
        BETFNSizeRunsTotal.Reset();
        BETFNSizeRunsTotal.DeleteAll(false);

        if not TempBETFNSizesAssigned.IsTemporary() then
            Error('');
        TempBETFNSizesAssigned.Reset();
        TempBETFNSizesAssigned.DeleteAll();

        BETFNPackagePreVariant.Reset();
        BETFNPackagePreVariant.SetCurrentKey("Item No.", "Size Run Sequence", "Size Run", "Size Sequence", Size);
        BETFNPackagePreVariant.SetRange("Document No.", BETFNPackagePreacquHeader."No.");
        BETFNPackagePreVariant.SetRange("Item No.", BETFNPackagePreacquHeader."Item No.");
        if BETFNPackagePreVariant.FindSet(false) then
            repeat
                if not BETFNSizeRunsTotal.Get(BETFNPackagePreVariant."Size Run") then begin
                    BETFNSizeRunsTotal.Init();
                    BETFNSizeRunsTotal.Code := BETFNPackagePreVariant."Size Run";
                    BETFNSizeRunsTotal."Size Run Group" := BETFNPackagePreVariant."Size Run Group";
                    Index += 1;
                    BETFNSizeRunsTotal."Size Run Group Sequence" := Index;
                    BETFNSizeRunsTotal.Insert();
                    Clear(CurrSizeNo);
                    Clear(Index2);
                end;

                if not TempBETFNSizesAssigned.Get(BETFNPackagePreVariant."Size Run", BETFNPackagePreVariant.Size) then begin
                    TempBETFNSizesAssigned.Init();
                    TempBETFNSizesAssigned."Size Run" := BETFNPackagePreVariant."Size Run";
                    TempBETFNSizesAssigned.Size := BETFNPackagePreVariant.Size;
                    TempBETFNSizesAssigned.Insert();

                    TempBETFNSizesAssigned.Reset();
                    TempBETFNSizesAssigned.SetRange("Size Run", BETFNPackagePreVariant."Size Run");
                    CurrSizeNo := TempBETFNSizesAssigned.Count();
                    if (CurrSizeNo >= FromSizeNo) and (CurrSizeNo <= ToSizeNo) then begin
                        Index2 += 1;
                        Sizes[Index, Index2] := BETFNPackagePreVariant.Size;
                    end;
                end;
            until BETFNPackagePreVariant.Next() = 0;
    end;

    local procedure SetGlobalTemps(BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header"; var BETFNPackagePreacquUnit: Record "BET FN Package Preacqu. Unit";
                           var BETFNPackagePreacquLot: Record "BET FN Package Preacqu. Lot"; var BETFNPackagePreVariant: Record "BET FN Package Pre. Variant";
                           var BETFNPackagePreIntP: Record "BET FN Package Pre. Int. P."; var BETFNPackagePreacquLine: Record "BET FN Package Preacqu. Line")
    var
        BETFNPackagePreIntP2: Record "BET FN Package Pre. Int. P.";
        BETFNPackagePreVariant2: Record "BET FN Package Pre. Variant";
        BETFNPackagePreacquLine2: Record "BET FN Package Preacqu. Line";
        BETFNPackagePreacquLot2: Record "BET FN Package Preacqu. Lot";
        BETFNPackagePreacquUnit2: Record "BET FN Package Preacqu. Unit";
    begin
        if not BETFNPackagePreacquUnit.IsTemporary() then
            Error('');
        BETFNPackagePreacquUnit.Reset();
        BETFNPackagePreacquUnit.DeleteAll(false);

        if not BETFNPackagePreacquLot.IsTemporary() then
            Error('');
        BETFNPackagePreacquLot.Reset();
        BETFNPackagePreacquLot.DeleteAll(false);

        if not BETFNPackagePreVariant.IsTemporary() then
            Error('');
        BETFNPackagePreVariant.Reset();
        BETFNPackagePreVariant.DeleteAll(false);

        if not BETFNPackagePreIntP.IsTemporary() then
            Error('');
        BETFNPackagePreIntP.Reset();
        BETFNPackagePreIntP.DeleteAll(false);

        if not BETFNPackagePreacquLine.IsTemporary() then
            Error('');
        BETFNPackagePreacquLine.Reset();
        BETFNPackagePreacquLine.DeleteAll(false);

        BETFNPackagePreacquUnit2.Reset();
        BETFNPackagePreacquUnit2.SetRange("Document No.", BETFNPackagePreacquHeader."No.");
        if BETFNPackagePreacquUnit2.FindSet(false) then
            repeat
                BETFNPackagePreacquUnit.Init();
                BETFNPackagePreacquUnit := BETFNPackagePreacquUnit2;
                BETFNPackagePreacquUnit.Insert();
            until BETFNPackagePreacquUnit2.Next() = 0;

        BETFNPackagePreacquLot2.Reset();
        BETFNPackagePreacquLot2.SetRange("Document No.", BETFNPackagePreacquHeader."No.");
        if BETFNPackagePreacquLot2.FindSet(false) then
            repeat
                BETFNPackagePreacquLot.Init();
                BETFNPackagePreacquLot := BETFNPackagePreacquLot2;
                BETFNPackagePreacquLot.Insert();
            until BETFNPackagePreacquLot2.Next() = 0;

        BETFNPackagePreVariant2.Reset();
        BETFNPackagePreVariant2.SetRange("Document No.", BETFNPackagePreacquHeader."No.");
        if BETFNPackagePreVariant2.FindSet(false) then
            repeat
                BETFNPackagePreVariant.Init();
                BETFNPackagePreVariant := BETFNPackagePreVariant2;
                BETFNPackagePreVariant.Insert();
            until BETFNPackagePreVariant2.Next() = 0;

        BETFNPackagePreIntP2.Reset();
        BETFNPackagePreIntP2.SetRange("Document No.", BETFNPackagePreacquHeader."No.");
        if BETFNPackagePreIntP2.FindSet(false) then
            repeat
                BETFNPackagePreIntP.Init();
                BETFNPackagePreIntP := BETFNPackagePreIntP2;
                BETFNPackagePreIntP.Insert();
            until BETFNPackagePreIntP2.Next() = 0;

        BETFNPackagePreacquLine2.Reset();
        BETFNPackagePreacquLine2.SetRange("Document No.", BETFNPackagePreacquHeader."No.");
        if BETFNPackagePreacquLine2.FindSet(false) then
            repeat
                BETFNPackagePreacquLine.Init();
                BETFNPackagePreacquLine := BETFNPackagePreacquLine2;
                BETFNPackagePreacquLine.Insert();
            until BETFNPackagePreacquLine2.Next() = 0;
    end;
#pragma warning disable AA0137
    local procedure FillMatrixLines(BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header"; var BETFNPackagePreacquUnit: Record "BET FN Package Preacqu. Unit";
                                    var BETFNPackagePreacquLot: Record "BET FN Package Preacqu. Lot"; var BETFNPackagePreVariant: Record "BET FN Package Pre. Variant";
                                    var BETFNPackagePreacquLine: Record "BET FN Package Preacqu. Line"; var BETFNPackagePreacquMatrix: Record "BET FN Package Preacqu. Matrix";
                                    var BETFNSizeRunsTotal: Record "BET FN Size Runs Total"; Sizes: array[10, 20] of Code[10])
#pragma warning restore AA0137
    var
        ItemVariant: Record "Item Variant";
        BETFNPurchaseLineFunctions: Codeunit "BET FN Purchase Line Functions";
        RecRef: RecordRef;
        FRef: FieldRef;
        FieldIndex: Integer;
        Index: Integer;
    begin
        BETFNPackagePreacquMatrix.Reset();
        if BETFNPackagePreacquMatrix.FindSet(true) then
            repeat
                Clear(Index);
                RecRef.GetTable(BETFNPackagePreacquMatrix);
                for FieldIndex := BETFNPackagePreacquMatrix.FieldNo("Field 1") to BETFNPackagePreacquMatrix.FieldNo("Field 20") do begin
                    Index += 1;
                    FRef := RecRef.Field(FieldIndex);

                    if BETFNPackagePreacquMatrix."Line Type" in [BETFNPackagePreacquMatrix."Line Type"::"Order Quantity", BETFNPackagePreacquMatrix."Line Type"::"Quantity to Pack",
                                                                 BETFNPackagePreacquMatrix."Line Type"::"Outstanding Qty. to Pack", BETFNPackagePreacquMatrix."Line Type"::"Quantity Packed"]
                    then begin
                        BETFNSizeRunsTotal.Get(BETFNPackagePreacquMatrix."Size Run");

                        BETFNPackagePreVariant.Reset();
                        BETFNPackagePreVariant.SetRange("Document No.", BETFNPackagePreacquHeader."No.");
                        BETFNPackagePreVariant.SetRange("Item No.", BETFNPackagePreacquHeader."Item No.");
                        BETFNPackagePreVariant.SetRange(Colour, BETFNPackagePreacquMatrix.Colour);
                        BETFNPackagePreVariant.SetRange("Size Run", BETFNPackagePreacquMatrix."Size Run");
                        BETFNPackagePreVariant.SetRange(Size, Sizes[BETFNSizeRunsTotal."Size Run Group Sequence", Index]);
                        BETFNPackagePreVariant.CalcSums("Purchase Order Quantity", "Quantity to Pack", "Quantity Packed");
                        if BETFNPackagePreVariant."Purchase Order Quantity" > 0 then
                            case BETFNPackagePreacquMatrix."Line Type" of
                                BETFNPackagePreacquMatrix."Line Type"::"Order Quantity":
                                    FRef.Value(BETFNPackagePreVariant."Purchase Order Quantity");
                                BETFNPackagePreacquMatrix."Line Type"::"Quantity to Pack":
                                    FRef.Value(BETFNPackagePreVariant."Quantity to Pack");
                                BETFNPackagePreacquMatrix."Line Type"::"Outstanding Qty. to Pack":
                                    FRef.Value(BETFNPackagePreVariant."Quantity to Pack" - BETFNPackagePreVariant."Quantity Packed");
                                BETFNPackagePreacquMatrix."Line Type"::"Quantity Packed":
                                    FRef.Value(BETFNPackagePreVariant."Quantity Packed");
                            end
                        else
                            FRef.Value(0);
                    end;

                    if BETFNPackagePreacquMatrix."Line Type" = BETFNPackagePreacquMatrix."Line Type"::Package then
                        if Sizes[BETFNSizeRunsTotal."Size Run Group Sequence", Index] <> '' then begin
                            if BETFNPurchaseLineFunctions.CheckItemVariantExists_FN(ItemVariant, BETFNPackagePreacquHeader."Item No.", BETFNPackagePreacquMatrix."Size Run",
                                                                                    Sizes[BETFNSizeRunsTotal."Size Run Group Sequence", Index], BETFNPackagePreacquMatrix.Colour, false)
                            then begin
                                if BETFNPackagePreacquLine.Get(BETFNPackagePreacquHeader."No.", BETFNPackagePreacquMatrix."Internal Package No.", ItemVariant."Item No.",
                                                               ItemVariant.Code)
                                then
                                    FRef.Value(BETFNPackagePreacquLine.Quantity)
                                else
                                    FRef.Value(0);
                            end else
                                FRef.Value(0);
                        end else
                            FRef.Value(0);
                end;
                RecRef.SetTable(BETFNPackagePreacquMatrix);
                BETFNPackagePreacquMatrix.Modify();
            until BETFNPackagePreacquMatrix.Next() = 0;
    end;

    procedure ValidatePackageInfo(var BETFNPackagePreacquMatrix: Record "BET FN Package Preacqu. Matrix"; var BETFNPackagePreIntP: Record "BET FN Package Pre. Int. P."; FieldNo: Integer)
    begin
        BETFNPackagePreIntP.Get(BETFNPackagePreacquMatrix."Package Preacquisition No.", BETFNPackagePreacquMatrix."Internal Package No.");
        case FieldNo of
            BETFNPackagePreacquMatrix.FieldNo(Lenght):
                BETFNPackagePreIntP.Lenght := BETFNPackagePreacquMatrix.Lenght;
            BETFNPackagePreacquMatrix.FieldNo(Width):
                BETFNPackagePreIntP.Width := BETFNPackagePreacquMatrix.Width;
            BETFNPackagePreacquMatrix.FieldNo(Height):
                BETFNPackagePreIntP.Height := BETFNPackagePreacquMatrix.Height;
            BETFNPackagePreacquMatrix.FieldNo("Net Weight"):
                BETFNPackagePreIntP."Net Weight" := BETFNPackagePreacquMatrix."Net Weight";
            BETFNPackagePreacquMatrix.FieldNo("Gross Weight"):
                BETFNPackagePreIntP."Gross Weight" := BETFNPackagePreacquMatrix."Gross Weight";
        end;
        BETFNPackagePreIntP.Modify();
    end;

    procedure ValidateMatrixField(var BETFNPackagePreacquMatrix: Record "BET FN Package Preacqu. Matrix"; BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header";
                                  var BETFNPackagePreacquUnit: Record "BET FN Package Preacqu. Unit"; var BETFNPackagePreVariant: Record "BET FN Package Pre. Variant";
                                  var BETFNPackagePreacquLine: Record "BET FN Package Preacqu. Line"; var BETFNPackagePreIntP: Record "BET FN Package Pre. Int. P.";
                                  var BETFNSizeRunsTotal: Record "BET FN Size Runs Total"; Sizes: array[10, 20] of Code[10]; FieldValue: Decimal; xFieldValue: Decimal;
                                  FieldNo: Integer)
    var
        BETFNPackagePreacquMatrix2: Record "BET FN Package Preacqu. Matrix";
        BETFNPackagePreacquMatrix3: Record "BET FN Package Preacqu. Matrix";
        Item: Record Item;
        ItemVariant: Record "Item Variant";
        BETFNPurchaseLineFunctions: Codeunit "BET FN Purchase Line Functions";
        RecRef: RecordRef;
        FRef: FieldRef;
        DecBuffer: Decimal;
        DiffQty: Decimal;
        OutstQty: Decimal;
    begin
        if FieldValue <> xFieldValue then begin
            CheckBeforeValidateMatrixField(BETFNPackagePreacquMatrix, BETFNPackagePreacquHeader, BETFNSizeRunsTotal, Sizes, FieldValue, xFieldValue, FieldNo);

            BETFNPackagePreacquMatrix2 := BETFNPackagePreacquMatrix;
            case BETFNPackagePreacquMatrix."Line Type" of
                BETFNPackagePreacquMatrix."Line Type"::"Quantity to Pack":
                    DiffQty := FieldValue - xFieldValue;
                BETFNPackagePreacquMatrix."Line Type"::Package:
                    DiffQty := (FieldValue - xFieldValue) * BETFNPackagePreacquMatrix."No. of Packages";
                else
                    Error('');
            end;

            // Gesamtmenge berechnen
            BETFNPackagePreacquMatrix."Total Quantity" += DiffQty;
            BETFNPackagePreacquMatrix.Modify();
            BETFNPackagePreacquMatrix3 := BETFNPackagePreacquMatrix;

            // Änderungen in temp. Tabellen festhalten
            BETFNSizeRunsTotal.Get(BETFNPackagePreacquMatrix."Size Run");
            BETFNPurchaseLineFunctions.CheckItemVariantExists_FN(ItemVariant, BETFNPackagePreacquHeader."Item No.", BETFNPackagePreacquMatrix."Size Run",
                                                                 Sizes[BETFNSizeRunsTotal."Size Run Group Sequence", FieldNo - 19], BETFNPackagePreacquMatrix.Colour, true);

            BETFNPackagePreacquUnit.Reset();
            BETFNPackagePreacquUnit.Get(BETFNPackagePreacquMatrix."Package Preacquisition No.", BETFNPackagePreacquHeader."Item No.", BETFNPackagePreacquMatrix."Size Run",
                                        Sizes[BETFNSizeRunsTotal."Size Run Group Sequence", FieldNo - 19]);

            BETFNPackagePreVariant.Reset();
            BETFNPackagePreVariant.Get(BETFNPackagePreacquMatrix."Package Preacquisition No.", ItemVariant."Item No.", ItemVariant.Code);

            case BETFNPackagePreacquMatrix."Line Type" of
                BETFNPackagePreacquMatrix."Line Type"::"Quantity to Pack":
                    begin
                        BETFNPackagePreacquUnit."Quantity to Pack" += DiffQty;
                        BETFNPackagePreVariant."Quantity to Pack" += DiffQty;
                    end;
                BETFNPackagePreacquMatrix."Line Type"::Package:
                    begin
                        BETFNPackagePreacquLine.Reset();
                        if not BETFNPackagePreacquLine.Get(BETFNPackagePreacquMatrix."Package Preacquisition No.", BETFNPackagePreacquMatrix."Internal Package No.",
                                                           ItemVariant."Item No.", ItemVariant.Code)
                        then begin
                            Item.Get(ItemVariant."Item No.");
                            CreatePackagePreLine(BETFNPackagePreacquLine, BETFNPackagePreacquMatrix."Package Preacquisition No.", BETFNPackagePreacquMatrix."Internal Package No.",
                                                 ItemVariant."Item No.", Item."No. 2", ItemVariant.Code, ItemVariant."BET FN Colour", BETFNPackagePreacquMatrix."Size Run Group",
                                                 ItemVariant."BET FN Size Run", ItemVariant."BET FN Size", 0);
                        end;

                        BETFNPackagePreacquLine.Quantity += (FieldValue - xFieldValue);
                        BETFNPackagePreacquLine.Modify();

                        BETFNPackagePreIntP.Reset();
                        BETFNPackagePreIntP.Get(BETFNPackagePreacquMatrix."Package Preacquisition No.", BETFNPackagePreacquMatrix."Internal Package No.");
                        BETFNPackagePreIntP."Total Quantity" += DiffQty;
                        BETFNPackagePreIntP."Qty. per Package Unit" += (FieldValue - xFieldValue);
                        BETFNPackagePreIntP.Modify();

                        BETFNPackagePreacquUnit."Quantity Packed" += DiffQty;
                        BETFNPackagePreVariant."Quantity Packed" += DiffQty;
                    end;
            end;

            BETFNPackagePreacquUnit.Modify();
            BETFNPackagePreVariant.Modify();

            // Gepackte Menge aktualisieren
            if BETFNPackagePreacquMatrix."Line Type" = BETFNPackagePreacquMatrix."Line Type"::Package then begin
                BETFNPackagePreacquMatrix.Get(BETFNPackagePreacquMatrix."Line No. Qty. Packed");
                RecRef.GetTable(BETFNPackagePreacquMatrix);
                if not Evaluate(DecBuffer, Format(RecRef.Field(FieldNo))) then
                    DecBuffer := 0;

                FRef := RecRef.Field(FieldNo);
                FRef.Value(DecBuffer + DiffQty);
                RecRef.SetTable(BETFNPackagePreacquMatrix);
                BETFNPackagePreacquMatrix."Total Quantity" += DiffQty;
                if (BETFNPackagePreacquMatrix2."Total Quantity" = 0) and (BETFNPackagePreacquMatrix3."Total Quantity" <> 0) then
                    BETFNPackagePreacquMatrix."No. of Packages" += BETFNPackagePreacquMatrix2."No. of Packages";
                if (BETFNPackagePreacquMatrix2."Total Quantity" <> 0) and (BETFNPackagePreacquMatrix3."Total Quantity" = 0) then
                    BETFNPackagePreacquMatrix."No. of Packages" -= BETFNPackagePreacquMatrix2."No. of Packages";
                BETFNPackagePreacquMatrix.Modify();
            end;

            // Restmengenzeile aktualisieren
            BETFNPackagePreacquMatrix.Get(BETFNPackagePreacquMatrix."Line No. Outst. Qty. to Pack");
            RecRef.GetTable(BETFNPackagePreacquMatrix);
            if not Evaluate(DecBuffer, Format(RecRef.Field(FieldNo))) then
                DecBuffer := 0;
            if BETFNPackagePreacquMatrix2."Line Type" = BETFNPackagePreacquMatrix2."Line Type"::Package then
                DiffQty := -DiffQty;
            OutstQty := DecBuffer + DiffQty;
            FRef := RecRef.Field(FieldNo);
            FRef.Value(OutstQty);
            RecRef.SetTable(BETFNPackagePreacquMatrix);
            BETFNPackagePreacquMatrix."Total Quantity" += DiffQty;
            BETFNPackagePreacquMatrix.Modify();

            BETFNPackagePreacquMatrix.Reset();
            BETFNPackagePreacquMatrix.SetCurrentKey(Sequence, "Line No.");
            BETFNPackagePreacquMatrix.Get(BETFNPackagePreacquMatrix2."Line No.");
        end;
    end;

    local procedure CheckBeforeValidateMatrixField(var BETFNPackagePreacquMatrix: Record "BET FN Package Preacqu. Matrix"; BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header";
                                                   var BETFNSizeRunsTotal: Record "BET FN Size Runs Total"; Sizes: array[10, 20] of Code[10]; FieldValue: Decimal; xFieldValue: Decimal;
                                                   FieldNo: Integer)
    var
        BETFNPackagePreacquMatrix2: Record "BET FN Package Preacqu. Matrix";
        ItemVariant: Record "Item Variant";
        BETFNPurchaseLineFunctions: Codeunit "BET FN Purchase Line Functions";
        RecRef: RecordRef;
        DecBuffer: Decimal;
        DiffQty: Decimal;
        OutstQty: Decimal;
        OrderQtyErr: Label 'The quantity to be packed must not be larger than the order quantity.';
        OutstQtyErr: Label 'The remaining quantity must not be less than 0.';
    begin
        BETFNPackagePreacquMatrix2 := BETFNPackagePreacquMatrix;

        // Prüfung ob Variante existiert
        BETFNPurchaseLineFunctions.CheckItemVariantExists_FN(ItemVariant, BETFNPackagePreacquHeader."Item No.", BETFNPackagePreacquMatrix2."Size Run",
                                                             Sizes[BETFNSizeRunsTotal."Size Run Group Sequence", FieldNo - 19], BETFNPackagePreacquMatrix.Colour, true);

        case BETFNPackagePreacquMatrix."Line Type" of
            BETFNPackagePreacquMatrix."Line Type"::"Quantity to Pack":
                DiffQty := FieldValue - xFieldValue;
            BETFNPackagePreacquMatrix."Line Type"::Package:
                DiffQty := (FieldValue - xFieldValue) * BETFNPackagePreacquMatrix."No. of Packages";
            else
                Error('');
        end;

        // Prüfung gegen Bestellmengen
        if BETFNPackagePreacquMatrix."Line Type" = BETFNPackagePreacquMatrix."Line Type"::"Quantity to Pack" then begin
            BETFNPackagePreacquMatrix.Get(BETFNPackagePreacquMatrix."Line No. P. Order Qty.");
            RecRef.GetTable(BETFNPackagePreacquMatrix);
            if not Evaluate(DecBuffer, Format(RecRef.Field(FieldNo))) then
                DecBuffer := 0;
            if FieldValue > DecBuffer then
                Error(OrderQtyErr);
        end;

        // Prüfung gegen Restmenge
        BETFNPackagePreacquMatrix.Get(BETFNPackagePreacquMatrix."Line No. Outst. Qty. to Pack");
        RecRef.GetTable(BETFNPackagePreacquMatrix);
        if not Evaluate(DecBuffer, Format(RecRef.Field(FieldNo))) then
            DecBuffer := 0;
        if BETFNPackagePreacquMatrix2."Line Type" = BETFNPackagePreacquMatrix2."Line Type"::Package then
            DiffQty := -DiffQty;
        OutstQty := DecBuffer + DiffQty;
        if OutstQty < 0 then
            Error(OutstQtyErr);

        BETFNPackagePreacquMatrix.Get(BETFNPackagePreacquMatrix2."Line No.");
        BETFNPackagePreacquMatrix := BETFNPackagePreacquMatrix2;
    end;

    procedure ValidateNoOfPackages(var BETFNPackagePreacquMatrix: Record "BET FN Package Preacqu. Matrix"; xBETFNPackagePreacquMatrix: Record "BET FN Package Preacqu. Matrix";
                                   var BETFNPackagePreacquUnit: Record "BET FN Package Preacqu. Unit"; var BETFNPackagePreVariant: Record "BET FN Package Pre. Variant";
                                   var BETFNPackagePreacquLine: Record "BET FN Package Preacqu. Line"; var BETFNPackagePreIntP: Record "BET FN Package Pre. Int. P.";
                                   var BETFNSizeRunsTotal: Record "BET FN Size Runs Total"; Sizes: array[10, 20] of Code[10])
    var
        BETFNPackagePreacquMatrix2: Record "BET FN Package Preacqu. Matrix";
        TempBETFNPackagePreacquMatrix3: Record "BET FN Package Preacqu. Matrix" temporary;
        RecRef: RecordRef;
        FRef: FieldRef;
        TotalQtyChanged: Boolean;
        DecBuffer: Decimal;
        DiffQtyArray: array[20] of Decimal;
        TotalDiffQty: Decimal;
        xTotalQty: Decimal;
        DiffNoOf: Integer;
        FieldIndex: Integer;
        Index: Integer;
    begin
        if (BETFNPackagePreacquMatrix."No. of Packages" <> xBETFNPackagePreacquMatrix."No. of Packages") and
           (BETFNPackagePreacquMatrix."Line Type" = BETFNPackagePreacquMatrix."Line Type"::Package)
        then begin
            CheckBeforeValidateNoOfPackages(BETFNPackagePreacquMatrix, xBETFNPackagePreacquMatrix, BETFNPackagePreacquLine, BETFNPackagePreVariant);

            if not TempBETFNPackagePreacquMatrix3.IsTemporary() then
                Error('');
            TempBETFNPackagePreacquMatrix3.Reset();
            TempBETFNPackagePreacquMatrix3.DeleteAll();

            BETFNPackagePreacquMatrix2 := BETFNPackagePreacquMatrix;
            DiffNoOf := BETFNPackagePreacquMatrix."No. of Packages" - xBETFNPackagePreacquMatrix."No. of Packages";

            BETFNPackagePreacquMatrix.Modify();
            BETFNPackagePreacquMatrix.Reset();
            BETFNPackagePreacquMatrix.SetRange("Internal Package No.", BETFNPackagePreacquMatrix2."Internal Package No.");
            if BETFNPackagePreacquMatrix.FindSet(true) then
                repeat
                    TempBETFNPackagePreacquMatrix3.Init();
                    TempBETFNPackagePreacquMatrix3 := BETFNPackagePreacquMatrix;
                    TempBETFNPackagePreacquMatrix3.Insert();
                until BETFNPackagePreacquMatrix.Next() = 0;

            TempBETFNPackagePreacquMatrix3.Reset();
            if TempBETFNPackagePreacquMatrix3.FindSet(false) then
                repeat
                    BETFNPackagePreacquMatrix.Get(TempBETFNPackagePreacquMatrix3."Line No.");
                    BETFNPackagePreacquMatrix."No. of Packages" := BETFNPackagePreacquMatrix2."No. of Packages";

                    // Gesamtmenge berechnen
                    BETFNPackagePreacquLine.Reset();
                    BETFNPackagePreacquLine.SetRange("Document No.", BETFNPackagePreacquMatrix."Package Preacquisition No.");
                    BETFNPackagePreacquLine.SetRange("Internal Package No.", BETFNPackagePreacquMatrix."Internal Package No.");
                    BETFNPackagePreacquLine.SetRange(Colour, BETFNPackagePreacquMatrix.Colour);
                    BETFNPackagePreacquLine.SetRange("Size Run", BETFNPackagePreacquMatrix."Size Run");
                    BETFNPackagePreacquLine.CalcSums(Quantity);
                    xTotalQty := BETFNPackagePreacquMatrix."Total Quantity";
                    BETFNPackagePreacquMatrix."Total Quantity" += (BETFNPackagePreacquLine.Quantity * DiffNoOf);
                    BETFNPackagePreacquMatrix.Modify();
                    TotalQtyChanged := xTotalQty <> BETFNPackagePreacquMatrix."Total Quantity";

                    BETFNPackagePreIntP.Reset();
                    BETFNPackagePreIntP.Get(BETFNPackagePreacquMatrix."Package Preacquisition No.", BETFNPackagePreacquMatrix."Internal Package No.");
                    BETFNPackagePreIntP."Total Quantity" += (BETFNPackagePreacquLine.Quantity * DiffNoOf);
                    BETFNPackagePreIntP."No. of Packages" := BETFNPackagePreacquMatrix2."No. of Packages";
                    BETFNPackagePreIntP.Modify();

                    // Änderungen in Matrix festhalten
                    Clear(DiffQtyArray);
                    Clear(Index);
                    RecRef.GetTable(BETFNPackagePreacquMatrix);
                    for FieldIndex := BETFNPackagePreacquMatrix.FieldNo("Field 1") to BETFNPackagePreacquMatrix.FieldNo("Field 20") do begin
                        Index += 1;
                        if not Evaluate(DecBuffer, Format(RecRef.Field(FieldIndex))) then
                            DecBuffer := 0;
                        if DecBuffer > 0 then
                            DiffQtyArray[Index] := DecBuffer * DiffNoOf
                        else
                            DiffQtyArray[Index] := 0;
                    end;

                    // Gepackte Mengen aktualisieren
                    Clear(Index);
                    BETFNPackagePreacquMatrix.Get(BETFNPackagePreacquMatrix."Line No. Qty. Packed");
                    RecRef.GetTable(BETFNPackagePreacquMatrix);
                    for FieldIndex := BETFNPackagePreacquMatrix.FieldNo("Field 1") to BETFNPackagePreacquMatrix.FieldNo("Field 20") do begin
                        Index += 1;
                        if DiffQtyArray[Index] <> 0 then begin
                            if not Evaluate(DecBuffer, Format(RecRef.Field(FieldIndex))) then
                                DecBuffer := 0;
                            FRef := RecRef.Field(FieldIndex);
                            FRef.Value(DecBuffer + DiffQtyArray[Index]);
                        end;
                    end;
                    RecRef.SetTable(BETFNPackagePreacquMatrix);

                    // Temp. Tabellen aktualisieren
                    Clear(TotalDiffQty);
                    BETFNPackagePreacquLine.Reset();
                    BETFNPackagePreacquLine.SetRange("Document No.", BETFNPackagePreacquMatrix."Package Preacquisition No.");
                    BETFNPackagePreacquLine.SetRange("Internal Package No.", BETFNPackagePreacquMatrix2."Internal Package No.");
                    BETFNPackagePreacquLine.SetRange(Colour, BETFNPackagePreacquMatrix.Colour);
                    BETFNPackagePreacquLine.SetRange("Size Run", BETFNPackagePreacquMatrix."Size Run");
                    if BETFNPackagePreacquLine.FindSet(false) then
                        repeat
                            BETFNPackagePreacquUnit.Reset();
                            BETFNPackagePreacquUnit.Get(BETFNPackagePreacquLine."Document No.", BETFNPackagePreacquLine."Item No.", BETFNPackagePreacquLine."Size Run",
                                                        BETFNPackagePreacquLine.Size);
                            BETFNPackagePreacquUnit."Quantity Packed" += (DiffNoOf * BETFNPackagePreacquLine.Quantity);
                            BETFNPackagePreacquUnit.Modify();
                            TotalDiffQty += (DiffNoOf * BETFNPackagePreacquLine.Quantity);

                            BETFNPackagePreVariant.Reset();
                            BETFNPackagePreVariant.Get(BETFNPackagePreacquLine."Document No.", BETFNPackagePreacquLine."Item No.", BETFNPackagePreacquLine."Variant Code");
                            BETFNPackagePreVariant."Quantity Packed" += (DiffNoOf * BETFNPackagePreacquLine.Quantity);
                            BETFNPackagePreVariant.Modify();
                        until BETFNPackagePreacquLine.Next() = 0;

                    BETFNPackagePreacquMatrix."Total Quantity" += TotalDiffQty;
                    //if (BETFNPackagePreacquMatrix."Total Quantity" > 0) and TotalQtyChanged then
                    if TotalQtyChanged then
                        BETFNPackagePreacquMatrix."No. of Packages" += DiffNoOf;
                    BETFNPackagePreacquMatrix.Modify();

                    // Restmengenzeile aktualisieren
                    Clear(Index);
                    BETFNPackagePreacquMatrix.Get(BETFNPackagePreacquMatrix."Line No. Outst. Qty. to Pack");
                    BETFNSizeRunsTotal.Get(BETFNPackagePreacquMatrix."Size Run");
                    RecRef.GetTable(BETFNPackagePreacquMatrix);
                    for FieldIndex := BETFNPackagePreacquMatrix.FieldNo("Field 1") to BETFNPackagePreacquMatrix.FieldNo("Field 20") do begin
                        Index += 1;
                        if DiffQtyArray[Index] <> 0 then begin
                            if not Evaluate(DecBuffer, Format(RecRef.Field(FieldIndex))) then
                                DecBuffer := 0;
                            FRef := RecRef.Field(FieldIndex);
                            FRef.Value(DecBuffer - DiffQtyArray[Index]);
                        end;
                    end;
                    RecRef.SetTable(BETFNPackagePreacquMatrix);

                    BETFNPackagePreVariant.Reset();
                    BETFNPackagePreVariant.SetRange("Document No.", BETFNPackagePreacquMatrix."Package Preacquisition No.");
                    BETFNPackagePreVariant.SetRange(Colour, BETFNPackagePreacquMatrix.Colour);
                    BETFNPackagePreVariant.SetRange("Size Run", BETFNPackagePreacquMatrix."Size Run");
                    BETFNPackagePreVariant.CalcSums("Quantity to Pack", "Quantity Packed");
                    BETFNPackagePreacquMatrix."Total Quantity" := BETFNPackagePreVariant."Quantity to Pack" - BETFNPackagePreVariant."Quantity Packed";
                    BETFNPackagePreacquMatrix.Modify();
                until TempBETFNPackagePreacquMatrix3.Next() = 0;

            BETFNPackagePreacquMatrix.Reset();
            BETFNPackagePreacquMatrix.SetCurrentKey(Sequence, "Line No.");
            BETFNPackagePreacquMatrix.Get(BETFNPackagePreacquMatrix2."Line No.");
        end;
    end;

    local procedure CheckBeforeValidateNoOfPackages(var BETFNPackagePreacquMatrix: Record "BET FN Package Preacqu. Matrix"; xBETFNPackagePreacquMatrix: Record "BET FN Package Preacqu. Matrix";
                                                    var BETFNPackagePreacquLine: Record "BET FN Package Preacqu. Line"; var BETFNPackagePreVariant: Record "BET FN Package Pre. Variant")
    var
        DiffNoOf: Integer;
        OutstQtyErr: Label 'The remaining quantity of colour %1, size run %2 and size %3 must not be less than 0.', Comment = '%1 %2 %3';
    begin
        DiffNoOf := BETFNPackagePreacquMatrix."No. of Packages" - xBETFNPackagePreacquMatrix."No. of Packages";

        BETFNPackagePreacquLine.Reset();
        BETFNPackagePreacquLine.SetRange("Document No.", BETFNPackagePreacquMatrix."Package Preacquisition No.");
        BETFNPackagePreacquLine.SetRange("Internal Package No.", BETFNPackagePreacquMatrix."Internal Package No.");
        BETFNPackagePreacquLine.SetRange(Colour, BETFNPackagePreacquMatrix.Colour);
        BETFNPackagePreacquLine.SetRange("Size Run", BETFNPackagePreacquMatrix."Size Run");
        if BETFNPackagePreacquLine.FindSet(false) then
            repeat
                BETFNPackagePreVariant.Reset();
                BETFNPackagePreVariant.Get(BETFNPackagePreacquLine."Document No.", BETFNPackagePreacquLine."Item No.", BETFNPackagePreacquLine."Variant Code");
                if (DiffNoOf * BETFNPackagePreacquLine.Quantity) > (BETFNPackagePreVariant."Quantity to Pack" - BETFNPackagePreVariant."Quantity Packed") then
                    Error(OutstQtyErr, BETFNPackagePreVariant.Colour, BETFNPackagePreVariant."Size Run", BETFNPackagePreVariant.Size);
            until BETFNPackagePreacquLine.Next() = 0;
    end;

    procedure DisbandMatrix(BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header"; var BETFNPackagePreacquUnit: Record "BET FN Package Preacqu. Unit";
                            var BETFNPackagePreacquLot: Record "BET FN Package Preacqu. Lot"; var BETFNPackagePreVariant: Record "BET FN Package Pre. Variant";
                            var BETFNPackagePreIntP: Record "BET FN Package Pre. Int. P."; var BETFNPackagePreacquLine: Record "BET FN Package Preacqu. Line")
    var
        BETFNPackagePreIntP2: Record "BET FN Package Pre. Int. P.";
        BETFNPackagePreVariant2: Record "BET FN Package Pre. Variant";
        BETFNPackagePreacquHeader2: Record "BET FN Package Preacqu. Header";
        BETFNPackagePreacquLine2: Record "BET FN Package Preacqu. Line";
        BETFNPackagePreacquLot2: Record "BET FN Package Preacqu. Lot";
        BETFNPackagePreacquUnit2: Record "BET FN Package Preacqu. Unit";
    begin
        // Varianten
        BETFNPackagePreVariant.Reset();
        BETFNPackagePreVariant.SetRange("Document No.", BETFNPackagePreacquHeader."No.");
        if BETFNPackagePreVariant.FindSet(false) then
            repeat
                BETFNPackagePreVariant2.Get(BETFNPackagePreVariant."Document No.", BETFNPackagePreVariant."Item No.", BETFNPackagePreVariant."Variant Code");
                BETFNPackagePreVariant2."Quantity to Pack" := BETFNPackagePreVariant."Quantity to Pack";
                BETFNPackagePreVariant2."Quantity Packed" := BETFNPackagePreVariant."Quantity Packed";
                BETFNPackagePreVariant2.Modify();
            until BETFNPackagePreVariant.Next() = 0;

        // Verpackungseinheiten
        BETFNPackagePreacquUnit.Reset();
        BETFNPackagePreacquUnit.SetRange("Document No.", BETFNPackagePreacquHeader."No.");
        if BETFNPackagePreacquUnit.FindSet(false) then
            repeat
                BETFNPackagePreacquUnit2.Get(BETFNPackagePreacquUnit."Document No.", BETFNPackagePreacquUnit."Item No.", BETFNPackagePreacquUnit."Size Run",
                                             BETFNPackagePreacquUnit.Size);
                BETFNPackagePreacquUnit2."Quantity to Pack" := BETFNPackagePreacquUnit."Quantity to Pack";
                BETFNPackagePreacquUnit2."Quantity Packed" := BETFNPackagePreacquUnit."Quantity Packed";
                BETFNPackagePreacquUnit2.Modify();
            until BETFNPackagePreacquUnit.Next() = 0;

        // Lots
        BETFNPackagePreacquLot.Reset();
        BETFNPackagePreacquLot.SetRange("Document No.", BETFNPackagePreacquHeader."No.");
        if BETFNPackagePreacquLot.FindSet(false) then
            repeat
                BETFNPackagePreacquLot2.Get(BETFNPackagePreacquLot."Document No.", BETFNPackagePreacquLot."Item No.", BETFNPackagePreacquLot."Lot Code");
                BETFNPackagePreacquLot2."No. of Lots" := BETFNPackagePreacquLot."No. of Lots";
                BETFNPackagePreacquLot2."Quantity to Pack" := BETFNPackagePreacquLot."Quantity to Pack";
                BETFNPackagePreacquLot2."Quantity Packed" := BETFNPackagePreacquLot."Quantity Packed";
                BETFNPackagePreacquLot2.Modify();
            until BETFNPackagePreacquLot.Next() = 0;

        // Interne Pakete
        BETFNPackagePreIntP.Reset();
        BETFNPackagePreIntP.SetRange("Document No.", BETFNPackagePreacquHeader."No.");
        if BETFNPackagePreIntP.FindSet(false) then
            repeat
                Clear(BETFNPackagePreIntP2);
                BETFNPackagePreIntP2.ReadIsolation := BETFNPackagePreIntP2.ReadIsolation::UpdLock;

                if not BETFNPackagePreIntP2.Get(BETFNPackagePreIntP."Document No.", BETFNPackagePreIntP."Internal Package No.") then begin
                    BETFNPackagePreIntP2.Init();
                    BETFNPackagePreIntP2 := BETFNPackagePreIntP;
                    BETFNPackagePreIntP2.Insert();
                end else begin
                    BETFNPackagePreIntP2.Lenght := BETFNPackagePreIntP.Lenght;
                    BETFNPackagePreIntP2.Width := BETFNPackagePreIntP.Width;
                    BETFNPackagePreIntP2.Height := BETFNPackagePreIntP.Height;
                    BETFNPackagePreIntP2."Net Weight" := BETFNPackagePreIntP."Net Weight";
                    BETFNPackagePreIntP2."Gross Weight" := BETFNPackagePreIntP."Gross Weight";
                    BETFNPackagePreIntP2."Qty. per Package Unit" := BETFNPackagePreIntP."Qty. per Package Unit";
                    BETFNPackagePreIntP2."Total Quantity" := BETFNPackagePreIntP."Total Quantity";
                    BETFNPackagePreIntP2."No. of Packages" := BETFNPackagePreIntP."No. of Packages";
                    BETFNPackagePreIntP2.Modify();
                end;
            until BETFNPackagePreIntP.Next() = 0;

        BETFNPackagePreIntP2.Reset();
        BETFNPackagePreIntP2.SetRange("Document No.", BETFNPackagePreacquHeader."No.");
        if BETFNPackagePreIntP2.FindSet(false) then
            repeat
                if not BETFNPackagePreIntP.Get(BETFNPackagePreIntP2."Document No.", BETFNPackagePreIntP2."Internal Package No.") then
                    BETFNPackagePreIntP2.Delete();
            until BETFNPackagePreIntP2.Next() = 0;

        // Zeilen
        BETFNPackagePreacquLine.Reset();
        BETFNPackagePreacquLine.SetRange("Document No.", BETFNPackagePreacquHeader."No.");
        if BETFNPackagePreacquLine.FindSet(false) then
            repeat
                Clear(BETFNPackagePreacquLine2);
                BETFNPackagePreacquLine2.ReadIsolation := BETFNPackagePreacquLine2.ReadIsolation::UpdLock;

                if not BETFNPackagePreacquLine2.Get(BETFNPackagePreacquLine."Document No.", BETFNPackagePreacquLine."Internal Package No.", BETFNPackagePreacquLine."Item No.",
                                                    BETFNPackagePreacquLine."Variant Code")
                then begin
                    if BETFNPackagePreacquLine.Quantity <> 0 then begin
                        BETFNPackagePreacquLine2.Init();
                        BETFNPackagePreacquLine2 := BETFNPackagePreacquLine;
                        BETFNPackagePreacquLine2.Insert();
                    end;
                end else
                    if BETFNPackagePreacquLine.Quantity <> 0 then begin
                        BETFNPackagePreacquLine2.Quantity := BETFNPackagePreacquLine.Quantity;
                        BETFNPackagePreacquLine2.Modify();
                    end else
                        BETFNPackagePreacquLine2.Delete();
            until BETFNPackagePreacquLine.Next() = 0;

        BETFNPackagePreacquLine2.Reset();
        BETFNPackagePreacquLine2.SetRange("Document No.", BETFNPackagePreacquHeader."No.");
        if BETFNPackagePreacquLine2.FindSet(false) then
            repeat
                if not BETFNPackagePreacquLine.Get(BETFNPackagePreacquLine2."Document No.", BETFNPackagePreacquLine2."Internal Package No.", BETFNPackagePreacquLine2."Item No.",
                                                   BETFNPackagePreacquLine2."Variant Code")
                then
                    BETFNPackagePreacquLine2.Delete();
            until BETFNPackagePreacquLine2.Next() = 0;

        // Status
        BETFNPackagePreacquHeader2.Get(BETFNPackagePreacquHeader."No.");
        if BETFNPackagePreacquHeader2.Status = BETFNPackagePreacquHeader2.Status::"Purchase Orders Assigned" then begin
            BETFNPackagePreacquHeader2.Status := BETFNPackagePreacquHeader2.Status::"Processing Packages";
            BETFNPackagePreacquHeader2.Modify();
        end;
    end;

    procedure CreateNewPackageLine(var BETFNPackagePreacquMatrix: Record "BET FN Package Preacqu. Matrix"; BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header";
                                   var BETFNPackagePreIntP: Record "BET FN Package Pre. Int. P.")
    var
        TempBETFNPackagePreacquMatrix2: Record "BET FN Package Preacqu. Matrix" temporary;
        BETFNPackagePMLineType: Enum "BET FN Package P. M. Line Type";
        NextIntPackageNo: Integer;
        NextLineNo: Integer;
    begin
        if not TempBETFNPackagePreacquMatrix2.IsTemporary() then
            Error('');
        TempBETFNPackagePreacquMatrix2.Reset();
        TempBETFNPackagePreacquMatrix2.DeleteAll();

        BETFNPackagePreacquMatrix.Reset();
        BETFNPackagePreacquMatrix.SetRange("Line Type", BETFNPackagePreacquMatrix."Line Type"::"Order Quantity");
        if BETFNPackagePreacquMatrix.FindSet(false) then
            repeat
                TempBETFNPackagePreacquMatrix2.Init();
                TempBETFNPackagePreacquMatrix2 := BETFNPackagePreacquMatrix;
                TempBETFNPackagePreacquMatrix2.Insert();
            until BETFNPackagePreacquMatrix.Next() = 0;

        BETFNPackagePreacquMatrix.Reset();
        BETFNPackagePreacquMatrix.FindLast();
        NextLineNo := BETFNPackagePreacquMatrix."Line No.";
        NextIntPackageNo := BETFNPackagePreacquMatrix."Internal Package No." + 1;

        TempBETFNPackagePreacquMatrix2.Reset();
        if TempBETFNPackagePreacquMatrix2.FindSet(false) then
            repeat
                CreateMatrixLine(BETFNPackagePreacquMatrix, BETFNPackagePreacquHeader, NextLineNo, TempBETFNPackagePreacquMatrix2.Colour, TempBETFNPackagePreacquMatrix2."Size Run",
                                 TempBETFNPackagePreacquMatrix2."Size Run Sequence", TempBETFNPackagePreacquMatrix2."Size Run Group", BETFNPackagePMLineType::Package,
                                 TempBETFNPackagePreacquMatrix2."Line No. P. Order Qty.", TempBETFNPackagePreacquMatrix2."Line No. Qty. to Pack", TempBETFNPackagePreacquMatrix2."Line No. Outst. Qty. to Pack",
                                 TempBETFNPackagePreacquMatrix2."Line No. Qty. Packed", BETFNPackagePreacquHeader.Lenght, BETFNPackagePreacquHeader.Width, BETFNPackagePreacquHeader.Height,
                                 0, 0, NextIntPackageNo, 0, 0);
            until TempBETFNPackagePreacquMatrix2.Next() = 0;

        CreateInteralPackage(BETFNPackagePreIntP, BETFNPackagePreacquHeader."No.", NextIntPackageNo, BETFNPackagePreacquHeader.Lenght, BETFNPackagePreacquHeader.Width,
                             BETFNPackagePreacquHeader.Height, 0, 0, 0, 0, 0);

        // Standardsortierung
        BETFNPackagePreacquMatrix.Reset();
        BETFNPackagePreacquMatrix.SetCurrentKey(Sequence, "Line No.");
    end;

    procedure DeletePackageLine(var BETFNPackagePreacquMatrix: Record "BET FN Package Preacqu. Matrix"; var BETFNPackagePreacquUnit: Record "BET FN Package Preacqu. Unit";
                                var BETFNPackagePreacquLot: Record "BET FN Package Preacqu. Lot"; var BETFNPackagePreVariant: Record "BET FN Package Pre. Variant";
                                var BETFNPackagePreIntP: Record "BET FN Package Pre. Int. P."; var BETFNPackagePreacquLine: Record "BET FN Package Preacqu. Line";
                                var BETFNSizeRunsTotal: Record "BET FN Size Runs Total"; Sizes: array[10, 20] of Code[10])
    var
        BETFNPackagePreacquMatrix2: Record "BET FN Package Preacqu. Matrix";
    begin
        BETFNPackagePreacquMatrix.TestField("Line Type", BETFNPackagePreacquMatrix."Line Type"::Package);
        BETFNPackagePreacquMatrix2 := BETFNPackagePreacquMatrix;
        BETFNPackagePreacquMatrix."No. of Packages" := 0;
        ValidateNoOfPackages(BETFNPackagePreacquMatrix, BETFNPackagePreacquMatrix2, BETFNPackagePreacquUnit, BETFNPackagePreVariant, BETFNPackagePreacquLine, BETFNPackagePreIntP,
                             BETFNSizeRunsTotal, Sizes);

        BETFNPackagePreIntP.Get(BETFNPackagePreacquMatrix2."Package Preacquisition No.", BETFNPackagePreacquMatrix2."Internal Package No.");
        BETFNPackagePreIntP.Delete();

        BETFNPackagePreacquLine.Reset();
        BETFNPackagePreacquLine.SetRange("Document No.", BETFNPackagePreacquMatrix2."Package Preacquisition No.");
        BETFNPackagePreacquLine.SetRange("Internal Package No.", BETFNPackagePreacquMatrix2."Internal Package No.");
        BETFNPackagePreacquLine.DeleteAll();

        BETFNPackagePreacquMatrix.Reset();
        BETFNPackagePreacquMatrix.SetRange("Internal Package No.", BETFNPackagePreacquMatrix2."Internal Package No.");
        BETFNPackagePreacquMatrix.DeleteAll();

        BETFNPackagePreacquMatrix.Reset();
    end;

    procedure SwitchMatrixVision(BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header"; var BETFNPackagePreacquMatrix: Record "BET FN Package Preacqu. Matrix";
                                 var BETFNPackagePreacquUnit: Record "BET FN Package Preacqu. Unit"; var BETFNPackagePreacquLot: Record "BET FN Package Preacqu. Lot";
                                 var BETFNPackagePreVariant: Record "BET FN Package Pre. Variant"; var BETFNPackagePreacquLine: Record "BET FN Package Preacqu. Line";
                                 var BETFNSizeRunsTotal: Record "BET FN Size Runs Total"; var Sizes: array[10, 20] of Code[10]; var FromSizeNo: Integer; var ToSizeNo: Integer;
                                 Forward: Boolean)
    var
        BETFNPackagePreacquMatrix2: Record "BET FN Package Preacqu. Matrix";
        BETFNPackagePreacquUnit2: Record "BET FN Package Preacqu. Unit";
        xSizeRunCode: Code[10];
        MaxNoOfSizes: Integer;
        NoOfSize: Integer;
    begin
        if (not Forward) and (FromSizeNo = 1) then
            exit;

        if Forward then begin
            Clear(MaxNoOfSizes);
            Clear(xSizeRunCode);
            BETFNPackagePreacquUnit2.Reset();
            BETFNPackagePreacquUnit2.SetRange("Document No.", BETFNPackagePreacquHeader."No.");
            BETFNPackagePreacquUnit2.SetRange("Item No.", BETFNPackagePreacquHeader."Item No.");
            if BETFNPackagePreacquUnit2.FindSet(false) then
                repeat
                    if BETFNPackagePreacquUnit2."Size Run" <> xSizeRunCode then
                        Clear(NoOfSize);
                    NoOfSize += 1;
                    if NoOfSize > MaxNoOfSizes then
                        MaxNoOfSizes := NoOfSize;
                    xSizeRunCode := BETFNPackagePreacquUnit2."Size Run";
                until BETFNPackagePreacquUnit2.Next() = 0;

            if (FromSizeNo + BETFNPackagePreacquHeader."No. of Matrix Fields") > MaxNoOfSizes then
                exit;
        end;

        if Forward then begin
            FromSizeNo += BETFNPackagePreacquHeader."No. of Matrix Fields";
            ToSizeNo += BETFNPackagePreacquHeader."No. of Matrix Fields";
        end else begin
            FromSizeNo -= BETFNPackagePreacquHeader."No. of Matrix Fields";
            ToSizeNo -= BETFNPackagePreacquHeader."No. of Matrix Fields";
        end;

        // Größenarray füllen
        CreateSizeArray(BETFNPackagePreacquHeader, BETFNSizeRunsTotal, Sizes, FromSizeNo, ToSizeNo);

        // Matrix füllen
        BETFNPackagePreacquMatrix2 := BETFNPackagePreacquMatrix;
        FillMatrixLines(BETFNPackagePreacquHeader, BETFNPackagePreacquUnit, BETFNPackagePreacquLot, BETFNPackagePreVariant, BETFNPackagePreacquLine, BETFNPackagePreacquMatrix,
                        BETFNSizeRunsTotal, Sizes);
        BETFNPackagePreacquMatrix.Get(BETFNPackagePreacquMatrix2."Line No.");
    end;

    procedure InitializeMatrix(var BETFNPackagePreacquMatrix: Record "BET FN Package Preacqu. Matrix"; BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header";
                               var BETFNPackagePreacquUnit: Record "BET FN Package Preacqu. Unit"; var BETFNPackagePreacquLot: Record "BET FN Package Preacqu. Lot";
                               var BETFNPackagePreIntP: Record "BET FN Package Pre. Int. P."; var BETFNPackagePreVariant: Record "BET FN Package Pre. Variant";
                               var BETFNPackagePreacquLine: Record "BET FN Package Preacqu. Line"; var BETFNSizeRunsTotal: Record "BET FN Size Runs Total";
                               var Sizes: array[10, 20] of Code[10])
    var
        BETFNPackagePreacquUnit2: Record "BET FN Package Preacqu. Unit";
        InitQtyToPack: Boolean;
        NoOfPackageUnits: Integer;
        NotToInitErr: Label 'The matrix can no longer be initialized because package lines already exist.';
    begin
        BETFNPackagePreIntP.Reset();
        BETFNPackagePreIntP.SetRange("Document No.", BETFNPackagePreacquHeader."No.");
        if not BETFNPackagePreIntP.IsEmpty() then
            Error(NotToInitErr);

        Clear(InitQtyToPack);
        BETFNPackagePreacquUnit.Reset();
        BETFNPackagePreacquUnit.SetRange("Document No.", BETFNPackagePreacquHeader."No.");
        BETFNPackagePreacquUnit.SetRange("Item No.", BETFNPackagePreacquHeader."Item No.");
        BETFNPackagePreacquUnit.SetFilter("Quantity to Pack", '<>%1', 0);
        InitQtyToPack := BETFNPackagePreacquUnit.IsEmpty();

        BETFNPackagePreacquUnit2.Reset();
        BETFNPackagePreacquUnit2.SetRange("Document No.", BETFNPackagePreacquHeader."No.");
        BETFNPackagePreacquUnit2.SetRange("Item No.", BETFNPackagePreacquHeader."Item No.");
        BETFNPackagePreacquUnit2.SetFilter("Qty. per Package Unit", '>%1', 0);
        if BETFNPackagePreacquUnit2.FindSet(false) then
            repeat
                BETFNPackagePreacquUnit.Get(BETFNPackagePreacquUnit2."Document No.", BETFNPackagePreacquUnit2."Item No.", BETFNPackagePreacquUnit2."Size Run", BETFNPackagePreacquUnit2.Size);
                if InitQtyToPack then
                    BETFNPackagePreacquUnit."Quantity to Pack" := BETFNPackagePreacquUnit."Purchase Order Quantity";

                BETFNPackagePreVariant.Reset();
                BETFNPackagePreVariant.SetRange("Item No.", BETFNPackagePreacquUnit."Item No.");
                BETFNPackagePreVariant.SetRange("Size Run", BETFNPackagePreacquUnit."Size Run");
                BETFNPackagePreVariant.SetRange(Size, BETFNPackagePreacquUnit.Size);
                if BETFNPackagePreVariant.FindSet(true) then
                    repeat
                        if InitQtyToPack then begin
                            BETFNPackagePreVariant."Quantity to Pack" := BETFNPackagePreVariant."Purchase Order Quantity";
                            BETFNPackagePreVariant.Modify();
                        end;
                        NoOfPackageUnits := Round((BETFNPackagePreVariant."Quantity to Pack" - BETFNPackagePreVariant."Quantity Packed") /
                                                   BETFNPackagePreacquUnit."Qty. per Package Unit", 1, '<');

                        if NoOfPackageUnits > 0 then begin
                            CreateNewPackageLine(BETFNPackagePreacquMatrix, BETFNPackagePreacquHeader, BETFNPackagePreIntP);
                            CreatePackagePreLine(BETFNPackagePreacquLine, BETFNPackagePreacquHeader."No.", BETFNPackagePreacquMatrix."Internal Package No.", BETFNPackagePreacquHeader."Item No.",
                                                 BETFNPackagePreacquHeader."Item No. 2", BETFNPackagePreVariant."Variant Code", BETFNPackagePreVariant.Colour, BETFNPackagePreVariant."Size Run Group",
                                                 BETFNPackagePreVariant."Size Run", BETFNPackagePreVariant.Size, BETFNPackagePreacquUnit."Qty. per Package Unit");

                            BETFNPackagePreVariant."Quantity Packed" := NoOfPackageUnits * BETFNPackagePreacquUnit."Qty. per Package Unit";
                            BETFNPackagePreVariant.Modify();

                            BETFNPackagePreIntP."No. of Packages" := NoOfPackageUnits;
                            BETFNPackagePreIntP."Qty. per Package Unit" := BETFNPackagePreacquUnit."Qty. per Package Unit";
                            BETFNPackagePreIntP."Total Quantity" := BETFNPackagePreIntP."No. of Packages" * BETFNPackagePreIntP."Qty. per Package Unit";
                            BETFNPackagePreIntP.Modify();

                            BETFNPackagePreacquUnit."Quantity Packed" += NoOfPackageUnits * BETFNPackagePreacquUnit."Qty. per Package Unit";

                            BETFNPackagePreacquMatrix.Reset();
                            BETFNPackagePreacquMatrix.SetFilter("Line Type", '%1|%2', BETFNPackagePreacquMatrix."Line Type"::Package, BETFNPackagePreacquMatrix."Line Type"::"Quantity Packed");
                            BETFNPackagePreacquMatrix.SetFilter("Internal Package No.", '%1|%2', BETFNPackagePreIntP."Internal Package No.", 0);
                            if BETFNPackagePreacquMatrix.FindSet(true) then
                                repeat
                                    case BETFNPackagePreacquMatrix."Line Type" of
                                        BETFNPackagePreacquMatrix."Line Type"::Package:
                                            begin
                                                BETFNPackagePreacquMatrix."No. of Packages" := NoOfPackageUnits;
                                                if (BETFNPackagePreacquMatrix."Size Run" = BETFNPackagePreVariant."Size Run") and
                                                   (BETFNPackagePreacquMatrix.Colour = BETFNPackagePreVariant.Colour) then
                                                    BETFNPackagePreacquMatrix."Total Quantity" := NoOfPackageUnits * BETFNPackagePreacquUnit."Qty. per Package Unit";
                                            end;
                                        BETFNPackagePreacquMatrix."Line Type"::"Quantity Packed":
                                            if (BETFNPackagePreacquMatrix."Size Run" = BETFNPackagePreVariant."Size Run") and
                                               (BETFNPackagePreacquMatrix.Colour = BETFNPackagePreVariant.Colour) then begin
                                                BETFNPackagePreacquMatrix."Total Quantity" += NoOfPackageUnits * BETFNPackagePreacquUnit."Qty. per Package Unit";
                                                if BETFNPackagePreacquMatrix."Total Quantity" <> 0 then
                                                    BETFNPackagePreacquMatrix."No. of Packages" += NoOfPackageUnits;
                                            end;
                                    end;
                                    BETFNPackagePreacquMatrix.Modify();
                                until BETFNPackagePreacquMatrix.Next() = 0;
                        end;
                    until BETFNPackagePreVariant.Next() = 0;

                BETFNPackagePreacquUnit.Modify();
            until BETFNPackagePreacquUnit2.Next() = 0;

        // Gesamtmengen aktualisieren
        BETFNPackagePreacquMatrix.Reset();
        BETFNPackagePreacquMatrix.SetFilter("Line Type", '%1|%2', BETFNPackagePreacquMatrix."Line Type"::"Quantity to Pack", BETFNPackagePreacquMatrix."Line Type"::"Outstanding Qty. to Pack");
        if BETFNPackagePreacquMatrix.FindSet(true) then
            repeat
                // BETFNPackagePreacquUnit.Reset();
                // BETFNPackagePreacquUnit.SetRange("Document No.", BETFNPackagePreacquMatrix."Package Preacquisition No.");
                // BETFNPackagePreacquUnit.SetRange("Item No.", BETFNPackagePreacquHeader."Item No.");
                // BETFNPackagePreacquUnit.SetRange("Size Run", BETFNPackagePreacquMatrix."Size Run");
                // BETFNPackagePreacquUnit.CalcSums("Quantity to Pack", "Quantity Packed");

                BETFNPackagePreVariant.Reset();
                BETFNPackagePreVariant.SetRange("Document No.", BETFNPackagePreacquMatrix."Package Preacquisition No.");
                BETFNPackagePreVariant.SetRange("Item No.", BETFNPackagePreacquHeader."Item No.");
                BETFNPackagePreVariant.SetRange(Colour, BETFNPackagePreacquMatrix.Colour);
                BETFNPackagePreVariant.SetRange("Size Run", BETFNPackagePreacquMatrix."Size Run");
                BETFNPackagePreVariant.CalcSums("Quantity to Pack", "Quantity Packed");

                case BETFNPackagePreacquMatrix."Line Type" of
                    BETFNPackagePreacquMatrix."Line Type"::"Quantity to Pack":
                        BETFNPackagePreacquMatrix."Total Quantity" := BETFNPackagePreVariant."Quantity to Pack";
                    BETFNPackagePreacquMatrix."Line Type"::"Outstanding Qty. to Pack":
                        BETFNPackagePreacquMatrix."Total Quantity" := BETFNPackagePreVariant."Quantity to Pack" - BETFNPackagePreVariant."Quantity Packed";
                end;
                BETFNPackagePreacquMatrix.Modify();
            until BETFNPackagePreacquMatrix.Next() = 0;

        // Matrix füllen
        FillMatrixLines(BETFNPackagePreacquHeader, BETFNPackagePreacquUnit, BETFNPackagePreacquLot, BETFNPackagePreVariant, BETFNPackagePreacquLine, BETFNPackagePreacquMatrix,
                        BETFNSizeRunsTotal, Sizes);

        // Standardsortierung
        BETFNPackagePreacquMatrix.Reset();
        BETFNPackagePreacquMatrix.SetCurrentKey(Sequence, "Line No.");
    end;

    local procedure GetSequence(BETFNPackagePreacquMatrix: Record "BET FN Package Preacqu. Matrix"): Integer
    var
        NextEntryCode: Code[10];
        NextSequence: Integer;
    begin
        // Create a sorting sequence dependent on colour and size run
        TempBETFNPackagePreVariant.Reset();
        TempBETFNPackagePreVariant.SetRange(Colour, BETFNPackagePreacquMatrix.Colour);
        TempBETFNPackagePreVariant.SetRange("Size Run", BETFNPackagePreacquMatrix."Size Run");
        if not TempBETFNPackagePreVariant.FindFirst() then begin
            TempBETFNPackagePreVariant.Reset();
            if TempBETFNPackagePreVariant.FindLast() then begin
                NextEntryCode := TempBETFNPackagePreVariant."Variant Code";
                NextSequence := TempBETFNPackagePreVariant."Size Run Sequence";
            end else begin
                NextEntryCode := '000';
                NextSequence := 0;
            end;

            TempBETFNPackagePreVariant.Init();
            NextEntryCode := IncStr(NextEntryCode);
            TempBETFNPackagePreVariant."Variant Code" := NextEntryCode;
            TempBETFNPackagePreVariant.Colour := BETFNPackagePreacquMatrix.Colour;
            TempBETFNPackagePreVariant."Size Run" := BETFNPackagePreacquMatrix."Size Run";
            NextSequence += 10000;
            TempBETFNPackagePreVariant."Size Run Sequence" := NextSequence;
            TempBETFNPackagePreVariant.Insert();
        end;
        exit(TempBETFNPackagePreVariant."Size Run Sequence");
    end;

    procedure CreateInteralPackage(var BETFNPackagePreIntP: Record "BET FN Package Pre. Int. P."; DocumentNo: Code[20]; NextIntPackageNo: Integer; Length: Decimal;
                                   Width: Decimal; Heigt: Decimal; NetWeight: Decimal; GrossWeight: Decimal; QtyPerPackageUnit: Decimal; NoOfPackages: Integer; TotalQty: Decimal)
    begin
        BETFNPackagePreIntP.Reset();
        BETFNPackagePreIntP.Init();
        BETFNPackagePreIntP."Document No." := DocumentNo;
        BETFNPackagePreIntP."Internal Package No." := NextIntPackageNo;
        BETFNPackagePreIntP.Lenght := Length;
        BETFNPackagePreIntP.Width := Width;
        BETFNPackagePreIntP.Height := Heigt;
        BETFNPackagePreIntP."Net Weight" := NetWeight;
        BETFNPackagePreIntP."Gross Weight" := GrossWeight;
        BETFNPackagePreIntP."Qty. per Package Unit" := QtyPerPackageUnit;
        BETFNPackagePreIntP."No. of Packages" := NoOfPackages;
        BETFNPackagePreIntP."Total Quantity" := TotalQty;
        BETFNPackagePreIntP.Insert();
    end;

    procedure CreatePackagePreLine(var BETFNPackagePreacquLine: Record "BET FN Package Preacqu. Line"; DocumentNo: Code[20]; IntPackageNo: Integer; ItemNo: Code[20]; ItemNo2: Code[20];
                                   VariantCode: Code[10]; Colour: Code[35]; SizeRunGroup: Code[10]; SizeRun: Code[10]; Size: Code[10]; Quantity: Decimal)
    begin
        BETFNPackagePreacquLine.Reset();
        BETFNPackagePreacquLine.Init();
        BETFNPackagePreacquLine."Document No." := DocumentNo;
        BETFNPackagePreacquLine."Internal Package No." := IntPackageNo;
        BETFNPackagePreacquLine."Item No." := ItemNo;
        BETFNPackagePreacquLine."Item No. 2" := ItemNo2;

        BETFNPackagePreacquLine."Variant Code" := VariantCode;
        BETFNPackagePreacquLine.Colour := Colour;
        BETFNPackagePreacquLine."Size Run Group" := SizeRunGroup;
        BETFNPackagePreacquLine."Size Run" := SizeRun;
        BETFNPackagePreacquLine.Size := Size;
        BETFNPackagePreacquLine.Quantity := Quantity;
        BETFNPackagePreacquLine.Insert();
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateMatrixLineBeforeInsert(var BETFNPackagePreacquMatrix: Record "BET FN Package Preacqu. Matrix"; BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header";
                                                   NextLineNo: Integer; LineType: Enum "BET FN Package P. M. Line Type")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateMatrixBeforeCreatePackageLines(var BETFNPackagePreacquMatrix: Record "BET FN Package Preacqu. Matrix"; BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header";
                                                           var NextLineNo: Integer; BETFNPackagePreVariant: Record "BET FN Package Pre. Variant")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreateMatrixAfterCreatePackageLines(var BETFNPackagePreacquMatrix: Record "BET FN Package Preacqu. Matrix"; BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header";
                                                           var NextLineNo: Integer; BETFNPackagePreVariant: Record "BET FN Package Pre. Variant")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeCreateMatrixLine(var BETFNPackagePreacquMatrix: Record "BET FN Package Preacqu. Matrix"; BETFNPackagePreacquHeader: Record "BET FN Package Preacqu. Header";
                                             var NextLineNo: Integer; Colour: Code[35]; SizeRun: Code[10]; SizeRunSequence: Integer; SizeRunGroup: Code[10]; LineType: Enum "BET FN Package P. M. Line Type";
                                             LineNoPOrderQty: Integer; LineNoQtyToPack: Integer; LineNoOutstQtyToPack: Integer; LineNoQtyPacked: Integer; Length: Decimal;
                                             Width: Decimal; Height: Decimal; NetWeight: Decimal; GrossWeight: Decimal; InternalPackageNo: Integer; NoOfPackages: Integer;
                                             TotalQty: Decimal; var IsHandled: Boolean)
    begin
    end;
}