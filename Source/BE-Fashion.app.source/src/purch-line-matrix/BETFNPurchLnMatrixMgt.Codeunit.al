/// <summary>
/// [purch-line-matrix]
/// Modules: 
/// </summary>
codeunit 5079282 "BET FN Purch Ln Matrix Mgt"
{

    var
        TempOldPurchLine_GT: Record "Purchase Line" temporary;
        MatrixLineRef_GTR: RecordRef;
        MatrixLineRefSize_GTR: RecordRef;
        MatrixLineFieldRef_G: FieldRef;
        MatrixLineFieldRefSize_G: FieldRef;
        Prefacing_G: Boolean;
        UseVendorColours_G: Boolean;
        CurrentColour_G: Code[35];
        NewOrderLineNo_G: Integer;

    /// <summary>
    /// Open matrix from purchase documents
    /// </summary>
    /// <param name="PurchaseLine">current purchase line</param>
    procedure MatrixOpenPrefacing(var PurchaseLine: Record "Purchase Line")
    var
        BETFNPurchLnMatrixMgt: Codeunit "BET FN Purch Ln Matrix Mgt";
        BETFNPurchaseLineMatrixPage: Page "BET FN Purchase Line Matrix";
        IsHandled: Boolean;
    begin
        IsHandled := false;
        OnBeforeMatrixOpenPrefacing(PurchaseLine, IsHandled);
        if IsHandled then
            exit;

        PurchaseLine.TestField(Type, PurchaseLine.Type::Item);
        PurchaseLine.TestField("No.");

        BETFNPurchLnMatrixMgt.CreateLines(PurchaseLine, true);
        BETFNPurchaseLineMatrixPage.DefPrefacing(PurchaseLine, true);
        BETFNPurchaseLineMatrixPage.Run();
    end;

    /// <summary>
    /// Update the lot quantities
    /// </summary>
    /// <param name="BETFNPurchaseLineMatrix">current matrix line</param>
    procedure UpdateLotQuantity(BETFNPurchaseLineMatrix: Record "BET FN Purchase Line Matrix")
    var
        BETFNPurchaseLineMatrixFilter: Record "BET FN Purchase Line Matrix";
    begin
        BETFNPurchaseLineMatrixFilter.Reset();
        BETFNPurchaseLineMatrixFilter.SetRange("Document Class", BETFNPurchaseLineMatrix."Document Class");
        BETFNPurchaseLineMatrixFilter.SetRange("Document Type", BETFNPurchaseLineMatrix."Document Type");
        BETFNPurchaseLineMatrixFilter.SetRange("Document No.", BETFNPurchaseLineMatrix."Document No.");
        BETFNPurchaseLineMatrixFilter.SetRange("Item Category Code", BETFNPurchaseLineMatrix."Item Category Code");
        BETFNPurchaseLineMatrixFilter.SetRange("Item No.", BETFNPurchaseLineMatrix."Item No.");
        BETFNPurchaseLineMatrixFilter.SetRange("Lot Code", BETFNPurchaseLineMatrix."Lot Code");
        BETFNPurchaseLineMatrixFilter.SetRange("Assigned Order Line No.", BETFNPurchaseLineMatrix."Assigned Order Line No.");
        BETFNPurchaseLineMatrixFilter.SetRange("Line Type", BETFNPurchaseLineMatrixFilter."Line Type"::"Qty.");
        BETFNPurchaseLineMatrixFilter.SetFilter(BETFNPurchaseLineMatrixFilter."Entry No.", '<>%1', BETFNPurchaseLineMatrix."Entry No.");
        if BETFNPurchaseLineMatrixFilter.FindSet(true) then
            repeat
                BETFNPurchaseLineMatrixFilter."Lot Quantity" := BETFNPurchaseLineMatrix."Lot Quantity";
                BETFNPurchaseLineMatrixFilter.Modify();
            until BETFNPurchaseLineMatrixFilter.Next() = 0;
    end;

    procedure AddColourLine(SizeLineNo: Integer; xBETFNPurchaseLineMatrix: Record "BET FN Purchase Line Matrix"; var BETFNPurchaseLineMatrix: Record "BET FN Purchase Line Matrix")
    var
        BETFNPurchaseLineMatrixFilter: Record "BET FN Purchase Line Matrix";
        MatrixLineSize: Record "BET FN Purchase Line Matrix";
        LineNo: Integer;
    begin
        MatrixLineSize.SetRange("Document Class", BETFNPurchaseLineMatrix."Document Class");
        MatrixLineSize.SetRange("Document Type", BETFNPurchaseLineMatrix."Document Type");
        MatrixLineSize.SetRange("Document No.", BETFNPurchaseLineMatrix."Document No.");
        MatrixLineSize.SetRange("Line Type", MatrixLineSize."Line Type"::Size);
        MatrixLineSize.SetRange("Entry No.", SizeLineNo);
        MatrixLineSize.FindFirst();

        if xBETFNPurchaseLineMatrix."Line Type" <> xBETFNPurchaseLineMatrix."Line Type"::"Qty." then begin
            BETFNPurchaseLineMatrixFilter.Reset();
            BETFNPurchaseLineMatrixFilter.SetRange("Document Class", BETFNPurchaseLineMatrixFilter."Document Class"::Purchase);
            BETFNPurchaseLineMatrixFilter.SetRange("Document Type", MatrixLineSize."Document Type");
            BETFNPurchaseLineMatrixFilter.SetRange("Document No.", MatrixLineSize."Document No.");
            BETFNPurchaseLineMatrixFilter.SetRange("Item No.", MatrixLineSize."Item No.");
            BETFNPurchaseLineMatrixFilter.SetRange("Size Run", MatrixLineSize."Size Run");
            BETFNPurchaseLineMatrixFilter.SetRange("Line Type", BETFNPurchaseLineMatrixFilter."Line Type"::"Qty.");
            if BETFNPurchaseLineMatrixFilter.FindLast() then
                LineNo := BETFNPurchaseLineMatrixFilter."Entry No." + 100
            else
                LineNo := MatrixLineSize."Entry No." + 100;
        end else
            LineNo := BETFNPurchaseLineMatrix."Entry No.";

        BETFNPurchaseLineMatrix."Document Class" := BETFNPurchaseLineMatrix."Document Class"::Purchase;
        BETFNPurchaseLineMatrix."Document Type" := MatrixLineSize."Document Type";
        BETFNPurchaseLineMatrix."Document No." := MatrixLineSize."Document No.";
        BETFNPurchaseLineMatrix."Entry No." := LineNo;
        BETFNPurchaseLineMatrix."Item Category Code" := MatrixLineSize."Item Category Code";
        BETFNPurchaseLineMatrix."Item No." := MatrixLineSize."Item No.";
        BETFNPurchaseLineMatrix."Assigned Order Line No." := MatrixLineSize."Assigned Order Line No.";
        BETFNPurchaseLineMatrix."Line Type" := BETFNPurchaseLineMatrixFilter."Line Type"::"Qty.";
        BETFNPurchaseLineMatrix."Size Run" := MatrixLineSize."Size Run";
        BETFNPurchaseLineMatrix."Size Line Line No." := MatrixLineSize."Size Line Line No.";
        BETFNPurchaseLineMatrix."Buy-from Vendor No." := MatrixLineSize."Buy-from Vendor No.";
#pragma warning disable AL0432
        BETFNPurchaseLineMatrix."Vendor Item No." := MatrixLineSize."Vendor Item No.";
#pragma warning restore AL0432
        BETFNPurchaseLineMatrix."Vendor Item No. 50" := MatrixLineSize."Vendor Item No. 50";

        BETFNPurchaseLineMatrix."Lot Quantity" := 1;
    end;

    procedure AddUp(MatrixLine_PT: Record "BET FN Purchase Line Matrix")
    var
        EKMatrixLine_LT: Record "BET FN Purchase Line Matrix";
        MatrixLine_LT: Record "BET FN Purchase Line Matrix";
        SumMatrixLine_LT: Record "BET FN Purchase Line Matrix";
        EKMatrixLineRef_LTR: RecordRef;
        SumMatrixLineRef_LTR: RecordRef;
        EKMatrixLineFieldRef_L: FieldRef;
        SumMatrixLineFieldRef_L: FieldRef;
        Amount_L: Decimal;
        FieldSum_L: Decimal;
        LineAmount_L: Decimal;
        LineTotal_L: Decimal;
        Quantity_L: Decimal;
        Total_L: Decimal;
        UnitCost_L: Decimal;
        FieldNo_L: Integer;
        xSizeLine_L: Integer;
    begin
        // Column Sum
        SumMatrixLine_LT.Reset();
        SumMatrixLine_LT.SetRange("Document Class", MatrixLine_PT."Document Class");
        SumMatrixLine_LT.SetRange("Document Type", MatrixLine_PT."Document Type");
        SumMatrixLine_LT.SetRange("Document No.", MatrixLine_PT."Document No.");
        SumMatrixLine_LT.SetRange("Line Type", SumMatrixLine_LT."Line Type"::Total);
        if SumMatrixLine_LT.Find('-') then
            repeat
                SumMatrixLineRef_LTR.GetTable(SumMatrixLine_LT);
                //FN ROP 11.06.18...
                for FieldNo_L := MatrixLine_PT.FieldNo("Field 1") to MatrixLine_PT.FieldNo("Field 40") do begin
                    //statt:for FieldNo_L := 401 to 420 do begin
                    // ...FN ROP 11.06.18
                    SumMatrixLineFieldRef_L := SumMatrixLineRef_LTR.Field(FieldNo_L);
                    SumMatrixLineFieldRef_L.Value('');
                end;
                SumMatrixLineRef_LTR.Modify();
            until SumMatrixLine_LT.Next() = 0;

        // Price Line
        EKMatrixLine_LT.Reset();
        EKMatrixLine_LT.SetRange("Document Class", MatrixLine_PT."Document Class");
        EKMatrixLine_LT.SetRange("Document Type", MatrixLine_PT."Document Type");
        EKMatrixLine_LT.SetRange("Document No.", MatrixLine_PT."Document No.");
        EKMatrixLine_LT.SetRange("Line Type", MatrixLine_LT."Line Type"::"Unit Cost");

        // Calc Sums
        MatrixLine_LT.Reset();
        MatrixLine_LT.SetRange("Document Class", MatrixLine_PT."Document Class");
        MatrixLine_LT.SetRange("Document Type", MatrixLine_PT."Document Type");
        MatrixLine_LT.SetRange("Document No.", MatrixLine_PT."Document No.");
        MatrixLine_LT.SetRange("Line Type", MatrixLine_LT."Line Type"::"Qty.");
        if MatrixLine_LT.Find('-') then
            repeat
                SumMatrixLine_LT.SetRange("Size Line Line No.", MatrixLine_LT."Size Line Line No.");
                SumMatrixLine_LT.Find('-');
                SumMatrixLineRef_LTR.GetTable(SumMatrixLine_LT);

                EKMatrixLine_LT.SetRange("Size Line Line No.", MatrixLine_LT."Size Line Line No.");
                EKMatrixLine_LT.Find('-');
                EKMatrixLineRef_LTR.GetTable(EKMatrixLine_LT);

                MatrixLineRef_GTR.GetTable(MatrixLine_LT);
                if xSizeLine_L <> MatrixLine_LT."Size Line Line No." then begin
                    Clear(Total_L);
                    Clear(Amount_L);
                end;
                Clear(LineTotal_L);
                Clear(LineAmount_L);

                xSizeLine_L := MatrixLine_LT."Size Line Line No.";

                //FN ROP 11.06.18...
                for FieldNo_L := MatrixLine_PT.FieldNo("Field 1") to MatrixLine_PT.FieldNo("Field 40") do begin
                    //statt:for FieldNo_L := 401 to 420 do begin
                    // ...FN ROP 11.06.18
                    SumMatrixLineFieldRef_L := SumMatrixLineRef_LTR.Field(FieldNo_L);
                    MatrixLineFieldRef_G := MatrixLineRef_GTR.Field(FieldNo_L);
                    if not Evaluate(Quantity_L, Format(MatrixLineFieldRef_G.Value())) then
                        Quantity_L := 0;

                    if not Evaluate(FieldSum_L, Format(SumMatrixLineFieldRef_L.Value())) then
                        FieldSum_L := 0;

                    if (FieldSum_L + Quantity_L) <> 0 then
                        SumMatrixLineFieldRef_L.Value(Format(FieldSum_L + Quantity_L))
                    else
                        SumMatrixLineFieldRef_L.Value('');

                    EKMatrixLineFieldRef_L := EKMatrixLineRef_LTR.Field(FieldNo_L);
                    if not Evaluate(UnitCost_L, Format(EKMatrixLineFieldRef_L.Value())) then
                        UnitCost_L := 0;

                    Total_L := Total_L + Quantity_L * MatrixLine_LT."Lot Quantity";
                    Amount_L := Amount_L + (Quantity_L * UnitCost_L * MatrixLine_LT."Lot Quantity");
                    LineTotal_L := LineTotal_L + Quantity_L * MatrixLine_LT."Lot Quantity";
                    LineAmount_L := LineAmount_L + (Quantity_L * UnitCost_L * MatrixLine_LT."Lot Quantity");

                end;

                SumMatrixLineFieldRef_L := SumMatrixLineRef_LTR.Field(SumMatrixLine_LT.FieldNo("Total Qty."));
                SumMatrixLineFieldRef_L.Value(Total_L);
                SumMatrixLineFieldRef_L := SumMatrixLineRef_LTR.Field(SumMatrixLine_LT.FieldNo(Amount));
                SumMatrixLineFieldRef_L.Value(Amount_L);
                SumMatrixLineRef_LTR.Modify();

                MatrixLine_LT."Total Qty." := LineTotal_L;
                MatrixLine_LT.Amount := LineAmount_L;
                MatrixLine_LT.Modify();
            until MatrixLine_LT.Next() = 0;
    end;

    procedure CreateLines(PurchLine_PT: Record "Purchase Line"; Prefacing_P: Boolean)
    var
        MatrixLine_LT: Record "BET FN Purchase Line Matrix";
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        Item_LT: Record Item;
        PurchHeader_LT: Record "Purchase Header";
        PurchLine_LT: Record "Purchase Line";
        Vendor_LT: Record Vendor;
        MatrixMgt_LC: Codeunit "BET FN Matrix Mgt";
        RecordRef_LRR: RecordRef;
        LineNo_L: Integer;
        SizeLineNo_L: Integer;
        NoSizeRunFoundErr: Label 'No Size Run to Item %1 found.', Comment = '%1';
    begin
        PurchLine_PT.TestField(Type, PurchLine_PT.Type::Item);
        PurchLine_PT.TestField("No.");
        Clear(SizeLineNo_L);

        // Fashion beterna SFI 29.06.18 ...
        Prefacing_G := Prefacing_P;
        CurrentColour_G := PurchLine_PT."BET FN Colour";
        // ... Fashion beterna SFI 29.06.18

        PurchHeader_LT.Get(PurchLine_PT."Document Type", PurchLine_PT."Document No.");
        MatrixLine_LT.Reset();
        MatrixLine_LT.SetRange("Document Class", MatrixLine_LT."Document Class"::Purchase);
        MatrixLine_LT.SetRange("Document Type", PurchLine_PT."Document Type");
        MatrixLine_LT.SetRange("Document No.", PurchLine_PT."Document No.");
        MatrixLine_LT.DeleteAll();

        PurchLine_LT.Reset();
        PurchLine_LT.SetRange("Document Type", PurchLine_PT."Document Type");
        PurchLine_LT.SetRange("Document No.", PurchLine_PT."Document No.");
        PurchLine_LT.SetRange(Type, PurchLine_PT.Type::Item);
        if not Prefacing_P then
            PurchLine_LT.SetFilter("No.", '<>%1', '')
        else
            PurchLine_LT.SetRange("No.", PurchLine_PT."No.");
        PurchLine_LT.SetRange("BET FN Lot Code", PurchLine_PT."BET FN Lot Code");
        if PurchLine_LT.Find('-') then
            repeat
                SizeRunsAssigned_LT.Reset();
                SizeRunsAssigned_LT.SetCurrentKey("Item No.");
                SizeRunsAssigned_LT.SetRange("Item No.", PurchLine_LT."No.");

                if PurchLine_LT."BET FN Size Run" <> '' then
                    SizeRunsAssigned_LT.SetRange("Size Run", PurchLine_LT."BET FN Size Run");

                if SizeRunsAssigned_LT.Find('-') then
                    repeat
                        // Size Line
                        MatrixLine_LT.Reset();
                        MatrixLine_LT.SetRange("Document Class", MatrixLine_LT."Document Class"::Purchase);
                        MatrixLine_LT.SetRange("Document Type", PurchLine_PT."Document Type");
                        MatrixLine_LT.SetRange("Document No.", PurchLine_PT."Document No.");
                        MatrixLine_LT.SetRange("Item No.", PurchLine_LT."No.");
                        MatrixLine_LT.SetRange("Size Run", SizeRunsAssigned_LT."Size Run");
                        MatrixLine_LT.SetRange("Line Type", MatrixLine_LT."Line Type"::Size);
                        if PurchLine_LT."BET FN Lot Code" <> '' then
                            MatrixLine_LT.SetRange("Lot Code", PurchLine_LT."BET FN Lot Code");
                        if MatrixLine_LT.IsEmpty() then begin

                            SizeLineNo_L := SizeLineNo_L + 10000;
                            MatrixLine_LT.Init();
                            MatrixLine_LT."Document Class" := MatrixLine_LT."Document Class"::Purchase;
                            MatrixLine_LT."Document Type" := PurchLine_PT."Document Type";
                            MatrixLine_LT."Document No." := PurchLine_PT."Document No.";
                            MatrixLine_LT."Entry No." := SizeLineNo_L;
                            MatrixLine_LT."Item Category Code" := PurchLine_LT."Item Category Code";
                            MatrixLine_LT."Item No." := PurchLine_LT."No.";
                            MatrixLine_LT."Buy-from Vendor No." := PurchLine_LT."Buy-from Vendor No.";
#pragma warning disable AL0432
                            MatrixLine_LT."Vendor Item No." := PurchLine_LT."Vendor Item No.";
#pragma warning restore AL0432
                            MatrixLine_LT."Vendor Item No. 50" := PurchLine_LT."Vendor Item No.";
                            MatrixLine_LT."Assigned Order Line No." := PurchLine_LT."Line No.";
                            MatrixLine_LT."Line Type" := MatrixLine_LT."Line Type"::Size;
                            MatrixLine_LT."Size Run" := SizeRunsAssigned_LT."Size Run";
                            MatrixLine_LT."Size Line Line No." := SizeLineNo_L;
                            MatrixLine_LT."Lot Code" := PurchLine_LT."BET FN Lot Code";
                            MatrixLine_LT.Prefacing := Prefacing_P;
                            MatrixLine_LT.Insert();
                            GetSizes(MatrixLine_LT, SizeRunsAssigned_LT);

                            //FN ROP 27.06.18...
                            Clear(MatrixMgt_LC);
                            if MatrixMgt_LC.GetPurchLineMatrixValueForSizeTranslation(PurchLine_LT, RecordRef_LRR, Item_LT, SizeLineNo_L, Vendor_LT) then begin
                                LineNo_L := SizeLineNo_L;
                                MatrixMgt_LC.SetReferenceSizesPurch(RecordRef_LRR, MatrixLine_LT, Item_LT, LineNo_L, Vendor_LT."Country/Region Code");
                            end;
                            // ...FN ROP 27.06.18

                            if PurchLine_LT."BET FN Lot Code" = '' then
                                CreateColourLines(PurchLine_LT, SizeRunsAssigned_LT, SizeLineNo_L)
                            else
                                CreateColourLinesFromLot(PurchLine_LT, SizeRunsAssigned_LT, SizeLineNo_L);

                            // PreisZeilen
                            MatrixLine_LT.Init();
                            MatrixLine_LT."Document Class" := MatrixLine_LT."Document Class"::Purchase;
                            MatrixLine_LT."Document Type" := PurchLine_PT."Document Type";
                            MatrixLine_LT."Document No." := PurchLine_PT."Document No.";
                            MatrixLine_LT."Entry No." := SizeLineNo_L + 9995;
                            MatrixLine_LT."Item Category Code" := PurchLine_LT."Item Category Code";
                            MatrixLine_LT."Buy-from Vendor No." := PurchLine_LT."Buy-from Vendor No.";
                            MatrixLine_LT."Item No." := PurchLine_LT."No.";
#pragma warning disable AL0432
                            MatrixLine_LT."Vendor Item No." := CopyStr(PurchLine_LT."Vendor Item No.", 1, 35);
#pragma warning restore AL0432
                            MatrixLine_LT."Vendor Item No. 50" := PurchLine_LT."Vendor Item No.";
                            MatrixLine_LT."Assigned Order Line No." := PurchLine_LT."Line No.";
                            MatrixLine_LT."Line Type" := MatrixLine_LT."Line Type"::"Unit Cost";
                            MatrixLine_LT."Size Run" := SizeRunsAssigned_LT."Size Run";
                            MatrixLine_LT."Size Line Line No." := SizeLineNo_L;
                            MatrixLine_LT.Insert();

                            MatrixLine_LT.Init();
                            MatrixLine_LT."Document Class" := MatrixLine_LT."Document Class"::Purchase;
                            MatrixLine_LT."Document Type" := PurchLine_PT."Document Type";
                            MatrixLine_LT."Document No." := PurchLine_PT."Document No.";
                            MatrixLine_LT."Entry No." := SizeLineNo_L + 9996;
                            MatrixLine_LT."Item Category Code" := PurchLine_LT."Item Category Code";
                            MatrixLine_LT."Item No." := PurchLine_LT."No.";
                            MatrixLine_LT."Buy-from Vendor No." := PurchLine_LT."Buy-from Vendor No.";
#pragma warning disable AL0432
                            MatrixLine_LT."Vendor Item No." := CopyStr(PurchLine_LT."Vendor Item No.", 1, 35);
#pragma warning restore AL0432
                            MatrixLine_LT."Vendor Item No. 50" := PurchLine_LT."Vendor Item No.";
                            MatrixLine_LT."Assigned Order Line No." := PurchLine_LT."Line No.";
                            MatrixLine_LT."Line Type" := MatrixLine_LT."Line Type"::"Gross Sales Price";
                            MatrixLine_LT."Size Run" := SizeRunsAssigned_LT."Size Run";
                            MatrixLine_LT."Size Line Line No." := SizeLineNo_L;
                            MatrixLine_LT.Insert();

                            MatrixLine_LT.Init();
                            MatrixLine_LT."Document Class" := MatrixLine_LT."Document Class"::Purchase;
                            MatrixLine_LT."Document Type" := PurchLine_PT."Document Type";
                            MatrixLine_LT."Document No." := PurchLine_PT."Document No.";
                            MatrixLine_LT."Entry No." := SizeLineNo_L + 9997;
                            MatrixLine_LT."Item Category Code" := PurchLine_LT."Item Category Code";
                            MatrixLine_LT."Item No." := PurchLine_LT."No.";
                            MatrixLine_LT."Buy-from Vendor No." := PurchLine_LT."Buy-from Vendor No.";
#pragma warning disable AL0432
                            MatrixLine_LT."Vendor Item No." := CopyStr(PurchLine_LT."Vendor Item No.", 1, 35);
#pragma warning restore AL0432
                            MatrixLine_LT."Vendor Item No. 50" := PurchLine_LT."Vendor Item No.";
                            MatrixLine_LT."Assigned Order Line No." := PurchLine_LT."Line No.";
                            MatrixLine_LT."Line Type" := MatrixLine_LT."Line Type"::"Label Price";
                            MatrixLine_LT."Size Run" := SizeRunsAssigned_LT."Size Run";
                            MatrixLine_LT."Size Line Line No." := SizeLineNo_L;
                            MatrixLine_LT.Insert();

                            MatrixLine_LT.Init();
                            MatrixLine_LT."Document Class" := MatrixLine_LT."Document Class"::Purchase;
                            MatrixLine_LT."Document Type" := PurchLine_PT."Document Type";
                            MatrixLine_LT."Document No." := PurchLine_PT."Document No.";
                            MatrixLine_LT."Entry No." := SizeLineNo_L + 9998;
                            MatrixLine_LT."Item Category Code" := PurchLine_LT."Item Category Code";
                            MatrixLine_LT."Item No." := PurchLine_LT."No.";
                            MatrixLine_LT."Buy-from Vendor No." := PurchLine_LT."Buy-from Vendor No.";
#pragma warning disable AL0432
                            MatrixLine_LT."Vendor Item No." := CopyStr(PurchLine_LT."Vendor Item No.", 1, 35);
#pragma warning restore AL0432
                            MatrixLine_LT."Vendor Item No. 50" := PurchLine_LT."Vendor Item No.";
                            MatrixLine_LT."Assigned Order Line No." := PurchLine_LT."Line No.";
                            MatrixLine_LT."Line Type" := MatrixLine_LT."Line Type"::Total;
                            MatrixLine_LT."Size Run" := SizeRunsAssigned_LT."Size Run";
                            MatrixLine_LT."Size Line Line No." := SizeLineNo_L;
                            MatrixLine_LT.Insert();

                            // USC ???
                            //BEDAV CLI 10.08.15 ..
                            //          MatrixLine_LT.Reset();
                            //          MatrixLine_LT.SetRange("Document Class",MatrixLine_LT."Document Class"::Purchase);
                            //          MatrixLine_LT.SetRange("Document Type",PurchLine_PT."Document Type");
                            //          MatrixLine_LT.SetRange("Document No.",PurchLine_PT."Document No.");
                            //          MatrixLine_LT.SetRange("Item No.",PurchLine_PT."No.");
                            //          MatrixLine_LT.SetRange("Line Type",MatrixLine_LT."Line Type"::"Qty.");
                            //          MatrixLine_LT.SetRange(Colour,PurchLine_PT.Colour);
                            //          MatrixLine_LT.Find('-');
                            //.. BEDAV CLI 10.08.15

                            PickPrice(MatrixLine_LT, PurchLine_PT);
                            AddUp(MatrixLine_LT);

                            MatrixLine_LT.Init();
                            MatrixLine_LT."Document Class" := MatrixLine_LT."Document Class"::Purchase;
                            MatrixLine_LT."Document Type" := PurchLine_PT."Document Type";
                            MatrixLine_LT."Document No." := PurchLine_PT."Document No.";
                            MatrixLine_LT."Entry No." := SizeLineNo_L + 9999;
                            MatrixLine_LT."Assigned Order Line No." := PurchLine_LT."Line No.";
                            MatrixLine_LT."Line Type" := MatrixLine_LT."Line Type"::Space;
                            MatrixLine_LT."Size Line Line No." := SizeLineNo_L;
                            MatrixLine_LT.Insert();
                        end;
                    until SizeRunsAssigned_LT.Next() = 0
                else
                    Error(NoSizeRunFoundErr, PurchLine_LT."No.");
            until PurchLine_LT.Next() = 0;
    end;

    procedure GetSizes(var MatrixLine_PT: Record "BET FN Purchase Line Matrix"; SizeRunsAssigned_PT: Record "BET FN Size Runs Assigned")
    var
        SizesAssigned_LT: Record "BET FN Sizes Assigned";
        FieldNo_L: Integer;
    begin
        SizesAssigned_LT.Reset();
        SizesAssigned_LT.SetCurrentKey("Size Run", Sequence, Size);
        SizesAssigned_LT.SetRange("Size Run", SizeRunsAssigned_PT."Size Run");
        if SizesAssigned_LT.Find('-') then begin
            //FN ROP 11.06.18...
            FieldNo_L := MatrixLine_PT.FieldNo("Field 1");
            //statt:FieldNo_L := 401;
            // ...FN ROP 11.06.18

            MatrixLineRef_GTR.GetTable(MatrixLine_PT);
            repeat
                MatrixLineFieldRef_G := MatrixLineRef_GTR.Field(FieldNo_L);
                MatrixLineFieldRef_G.Value(SizesAssigned_LT.Size);
                FieldNo_L := FieldNo_L + 1;
            until SizesAssigned_LT.Next() = 0;
        end;
        MatrixLineRef_GTR.Modify();
    end;

    procedure CreateColourLinesFromLot(var PurchLine_PT: Record "Purchase Line"; var SizeRunsAssigned_PT: Record "BET FN Size Runs Assigned"; LineNo_P: Integer)
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        LotLines_LT: Record "BET FN Lot Line";
        MatrixLine_LT: Record "BET FN Purchase Line Matrix";
        SizeLineNo_L: Integer;
    begin
        SizeLineNo_L := LineNo_P;

        // Mengen/Farben Line
        LotLines_LT.Reset();
        LotLines_LT.SetRange("Item No.", PurchLine_PT."No.");
        LotLines_LT.SetRange("Lot Code", PurchLine_PT."BET FN Lot Code");
        LotLines_LT.SetRange("Size Run", SizeRunsAssigned_PT."Size Run");
        LotLines_LT.SetRange("Line Type", LotLines_LT."Line Type"::Colour);
        if LotLines_LT.Find('-') then
            repeat
                ColoursAssigned_LT.Get(LotLines_LT."Item No.", LotLines_LT.Colour);

                MatrixLine_LT.Reset();
                MatrixLine_LT.SetRange("Document Class", MatrixLine_LT."Document Class"::Purchase);
                MatrixLine_LT.SetRange("Document Type", PurchLine_PT."Document Type");
                MatrixLine_LT.SetRange("Document No.", PurchLine_PT."Document No.");
                MatrixLine_LT.SetRange("Item No.", PurchLine_PT."No.");
                MatrixLine_LT.SetRange("Size Run", SizeRunsAssigned_PT."Size Run");
                MatrixLine_LT.SetRange("Line Type", MatrixLine_LT."Line Type"::"Qty.");
                MatrixLine_LT.SetRange(Colour, LotLines_LT.Colour);
                if not MatrixLine_LT.Find('-') then begin
                    LineNo_P := LineNo_P + 100;
                    MatrixLine_LT.Init();
                    MatrixLine_LT."Document Class" := MatrixLine_LT."Document Class"::Purchase;
                    MatrixLine_LT."Document Type" := PurchLine_PT."Document Type";
                    MatrixLine_LT."Document No." := PurchLine_PT."Document No.";
                    MatrixLine_LT."Entry No." := LineNo_P;
                    MatrixLine_LT."Item Category Code" := PurchLine_PT."Item Category Code";
                    MatrixLine_LT."Item No." := PurchLine_PT."No.";
                    MatrixLine_LT."Lot Code" := PurchLine_PT."BET FN Lot Code";
                    MatrixLine_LT."Lot Quantity" := PurchLine_PT."BET FN Lot Quantity";
                    MatrixLine_LT."Buy-from Vendor No." := PurchLine_PT."Buy-from Vendor No.";
#pragma warning disable AL0432
                    MatrixLine_LT."Vendor Item No." := CopyStr(PurchLine_PT."Vendor Item No.", 1, 35);
#pragma warning restore AL0432
                    MatrixLine_LT."Vendor Item No. 50" := PurchLine_PT."Vendor Item No.";
                    MatrixLine_LT."Statistic Colour Code" := PurchLine_PT."BET FN Statistic Colour Code";  // BEDAV USC 05.11.15
                    MatrixLine_LT."Colour Description" := PurchLine_PT."BET FN Colour Description";  // BEDAV USC 05.11.15
                    MatrixLine_LT."Vendor Colour Code" := PurchLine_PT."BET FN Vendor Colour Code";  // BEDAV USC 05.11.15
                    MatrixLine_LT."Vendor Colour Description" := PurchLine_PT."BET FN Vendor Colour Desc";  // BEDAV USC 05.11.15
                    MatrixLine_LT."Assigned Order Line No." := PurchLine_PT."Line No.";
                    MatrixLine_LT."Line Type" := MatrixLine_LT."Line Type"::"Qty.";
                    MatrixLine_LT.Colour := LotLines_LT.Colour;
                    MatrixLine_LT."Size Run" := SizeRunsAssigned_PT."Size Run";
                    MatrixLine_LT."Size Line Line No." := SizeLineNo_L;
                    MatrixLine_LT."Field 1" := LotLines_LT."Field 1";
                    MatrixLine_LT."Field 2" := LotLines_LT."Field 2";
                    MatrixLine_LT."Field 3" := LotLines_LT."Field 3";
                    MatrixLine_LT."Field 4" := LotLines_LT."Field 4";
                    MatrixLine_LT."Field 5" := LotLines_LT."Field 5";
                    MatrixLine_LT."Field 6" := LotLines_LT."Field 6";
                    MatrixLine_LT."Field 7" := LotLines_LT."Field 7";
                    MatrixLine_LT."Field 8" := LotLines_LT."Field 8";
                    MatrixLine_LT."Field 9" := LotLines_LT."Field 9";
                    MatrixLine_LT."Field 10" := LotLines_LT."Field 10";
                    MatrixLine_LT."Field 11" := LotLines_LT."Field 11";//FN ROP 11.06.18...LotLines_LT."Field 14";
                    MatrixLine_LT."Field 12" := LotLines_LT."Field 12";//FN ROP 11.06.18...LotLines_LT."Field 15";
                    MatrixLine_LT."Field 13" := LotLines_LT."Field 13";//FN ROP 11.06.18...LotLines_LT."Field 16";
                    MatrixLine_LT."Field 14" := LotLines_LT."Field 14";//FN ROP 11.06.18...LotLines_LT."Field 17";
                    MatrixLine_LT."Field 15" := LotLines_LT."Field 15";//FN ROP 11.06.18...LotLines_LT."Field 18";
                    MatrixLine_LT."Field 16" := LotLines_LT."Field 16";//FN ROP 11.06.18...LotLines_LT."Field 19";
                    MatrixLine_LT."Field 17" := LotLines_LT."Field 17";//FN ROP 11.06.18...LotLines_LT."Field 20";
                    MatrixLine_LT."Field 18" := LotLines_LT."Field 18";
                    MatrixLine_LT."Field 19" := LotLines_LT."Field 19";
                    MatrixLine_LT."Field 20" := LotLines_LT."Field 20";

                    //FN ROP 11.06.18...
                    MatrixLine_LT."Field 21" := LotLines_LT."Field 21";
                    MatrixLine_LT."Field 22" := LotLines_LT."Field 22";
                    MatrixLine_LT."Field 23" := LotLines_LT."Field 23";
                    MatrixLine_LT."Field 24" := LotLines_LT."Field 24";
                    MatrixLine_LT."Field 25" := LotLines_LT."Field 25";
                    MatrixLine_LT."Field 26" := LotLines_LT."Field 26";
                    MatrixLine_LT."Field 27" := LotLines_LT."Field 27";
                    MatrixLine_LT."Field 28" := LotLines_LT."Field 28";
                    MatrixLine_LT."Field 29" := LotLines_LT."Field 29";
                    MatrixLine_LT."Field 30" := LotLines_LT."Field 30";
                    MatrixLine_LT."Field 31" := LotLines_LT."Field 31";
                    MatrixLine_LT."Field 32" := LotLines_LT."Field 32";
                    MatrixLine_LT."Field 33" := LotLines_LT."Field 33";
                    MatrixLine_LT."Field 34" := LotLines_LT."Field 34";
                    MatrixLine_LT."Field 35" := LotLines_LT."Field 35";
                    MatrixLine_LT."Field 36" := LotLines_LT."Field 36";
                    MatrixLine_LT."Field 37" := LotLines_LT."Field 37";
                    MatrixLine_LT."Field 38" := LotLines_LT."Field 38";
                    MatrixLine_LT."Field 39" := LotLines_LT."Field 39";
                    MatrixLine_LT."Field 40" := LotLines_LT."Field 40";
                    // ...FN ROP 11.06.18

                    MatrixLine_LT.Insert();
                    PickQuantity(MatrixLine_LT, PurchLine_PT);
                end;
            until LotLines_LT.Next() = 0;
    end;

    procedure CreateColourLines(var PurchLine_PT: Record "Purchase Line"; var SizeRunsAssigned_PT: Record "BET FN Size Runs Assigned"; LineNo_P: Integer)
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        MatrixLine_LT: Record "BET FN Purchase Line Matrix";
        VendorColoursAssigned_LT: Record "BET FN Vendor Colours Assigned";
        PurchLineColour_LT: Record "Purchase Line";
        ShowLine_L: Boolean;
        SizeLineNo_L: Integer;
    begin
        SizeLineNo_L := LineNo_P;

        // Mengen/Farben Line
        ColoursAssigned_LT.Reset();
        ColoursAssigned_LT.SetRange("Item No.", PurchLine_PT."No.");

        if CurrentColour_G <> '' then
            ColoursAssigned_LT.SetRange("Colour Code", CurrentColour_G);

        if ColoursAssigned_LT.Find('-') then
            repeat
                // kontrolliere, ob Farbe in Einkaufszeile vorkommt, sonst keine Anzeige
                ShowLine_L := true;
                if not Prefacing_G then begin // Fashion beterna SFI 29.06.18
                    PurchLineColour_LT.Reset();
                    PurchLineColour_LT.SetRange("Document Type", PurchLine_PT."Document Type");
                    PurchLineColour_LT.SetRange("Document No.", PurchLine_PT."Document No.");
                    PurchLineColour_LT.SetRange(Type, PurchLine_PT.Type::Item);
                    PurchLineColour_LT.SetRange("No.", PurchLine_PT."No.");
                    PurchLineColour_LT.SetRange("BET FN Colour", ColoursAssigned_LT."Colour Code");
                    if PurchLineColour_LT.IsEmpty() then
                        ShowLine_L := false;
                end;// Fashion beterna SFI 29.06.18

                if ShowLine_L then begin
                    MatrixLine_LT.Reset();
                    MatrixLine_LT.SetRange("Document Class", MatrixLine_LT."Document Class"::Purchase);
                    MatrixLine_LT.SetRange("Document Type", PurchLine_PT."Document Type");
                    MatrixLine_LT.SetRange("Document No.", PurchLine_PT."Document No.");
                    MatrixLine_LT.SetRange("Item No.", PurchLine_PT."No.");
                    MatrixLine_LT.SetRange("Size Run", SizeRunsAssigned_PT."Size Run");
                    MatrixLine_LT.SetRange("Line Type", MatrixLine_LT."Line Type"::"Qty.");
                    MatrixLine_LT.SetRange(Colour, ColoursAssigned_LT."Colour Code");
                    if not MatrixLine_LT.Find('-') then begin
                        LineNo_P := LineNo_P + 99;
                        MatrixLine_LT.Init();
                        MatrixLine_LT."Document Class" := MatrixLine_LT."Document Class"::Purchase;
                        MatrixLine_LT."Document Type" := PurchLine_PT."Document Type";
                        MatrixLine_LT."Document No." := PurchLine_PT."Document No.";
                        MatrixLine_LT."Entry No." := LineNo_P;
                        MatrixLine_LT."Item Category Code" := PurchLine_PT."Item Category Code";
                        MatrixLine_LT."Item No." := PurchLine_PT."No.";
                        MatrixLine_LT."Lot Code" := PurchLine_PT."BET FN Lot Code";
                        MatrixLine_LT."Lot Quantity" := 1;
                        MatrixLine_LT."Buy-from Vendor No." := PurchLine_PT."Buy-from Vendor No.";
#pragma warning disable AL0432
                        MatrixLine_LT."Vendor Item No." := CopyStr(PurchLine_PT."Vendor Item No.", 1, 35);
#pragma warning restore AL0432
                        MatrixLine_LT."Vendor Item No. 50" := PurchLine_PT."Vendor Item No.";
                        MatrixLine_LT."Statistic Colour Code" := ColoursAssigned_LT."Statistic Colour Code";  // BEDAV USC 15.10.15
                        MatrixLine_LT."Colour Description" := ColoursAssigned_LT."Colour Description";
                        MatrixLine_LT."Assigned Order Line No." := PurchLine_PT."Line No.";
                        MatrixLine_LT."Line Type" := MatrixLine_LT."Line Type"::"Source Qty.";
                        MatrixLine_LT.Colour := ColoursAssigned_LT."Colour Code";
                        MatrixLine_LT."Colour Description" := ColoursAssigned_LT."Colour Description";
                        //BEDAV CLI 22.09.15 ..
                        if UseVendorColours_G then begin
                            VendorColoursAssigned_LT.Reset();
                            VendorColoursAssigned_LT.SetRange("Item No.", MatrixLine_LT."Item No.");
                            VendorColoursAssigned_LT.SetRange("Colour Code", MatrixLine_LT.Colour);
                            VendorColoursAssigned_LT.SetRange("Vendor No.", MatrixLine_LT."Buy-from Vendor No.");
                            if VendorColoursAssigned_LT.FindFirst() then begin
                                MatrixLine_LT."Vendor Colour Code" := VendorColoursAssigned_LT."Vendor Colour Code";
                                MatrixLine_LT."Vendor Colour Description" := VendorColoursAssigned_LT."Vendor Colour Description";
                            end else begin
                                MatrixLine_LT."Vendor Colour Code" := '';
                                MatrixLine_LT."Vendor Colour Description" := '';
                            end;
                        end;
                        //.. BEDAV CLI 22.09.15
                        MatrixLine_LT."Size Run" := SizeRunsAssigned_PT."Size Run";
                        MatrixLine_LT."Size Line Line No." := SizeLineNo_L;
                        MatrixLine_LT.Insert();
                        PickQuantity(MatrixLine_LT, PurchLine_PT);

                        LineNo_P := LineNo_P + 100;
                        MatrixLine_LT.Init();
                        MatrixLine_LT."Document Class" := MatrixLine_LT."Document Class"::Purchase;
                        MatrixLine_LT."Document Type" := PurchLine_PT."Document Type";
                        MatrixLine_LT."Document No." := PurchLine_PT."Document No.";
                        MatrixLine_LT."Entry No." := LineNo_P;
                        MatrixLine_LT."Item Category Code" := PurchLine_PT."Item Category Code";
                        MatrixLine_LT."Item No." := PurchLine_PT."No.";
                        MatrixLine_LT."Lot Code" := PurchLine_PT."BET FN Lot Code";
                        MatrixLine_LT."Lot Quantity" := 1;
                        MatrixLine_LT."Buy-from Vendor No." := PurchLine_PT."Buy-from Vendor No.";
                        MatrixLine_LT."Vendor Item No." := PurchLine_PT."Vendor Item No.";
                        MatrixLine_LT."Vendor Item No. 50" := PurchLine_PT."Vendor Item No.";
                        MatrixLine_LT."Statistic Colour Code" := ColoursAssigned_LT."Statistic Colour Code";  // BEDAV USC 15.10.15
                        MatrixLine_LT."Colour Description" := ColoursAssigned_LT."Colour Description";
                        MatrixLine_LT."Assigned Order Line No." := PurchLine_PT."Line No.";
                        MatrixLine_LT."Line Type" := MatrixLine_LT."Line Type"::"Qty.";
                        MatrixLine_LT.Colour := ColoursAssigned_LT."Colour Code";
                        MatrixLine_LT."Colour Description" := ColoursAssigned_LT."Colour Description";
                        //BEDAV CLI 22.09.15 ..
                        if UseVendorColours_G then
                            if VendorColoursAssigned_LT.FindFirst() then begin
                                MatrixLine_LT."Vendor Colour Code" := VendorColoursAssigned_LT."Vendor Colour Code";
                                MatrixLine_LT."Vendor Colour Description" := VendorColoursAssigned_LT."Vendor Colour Description";
                            end else begin
                                MatrixLine_LT."Vendor Colour Code" := '';
                                MatrixLine_LT."Vendor Colour Description" := '';
                            end;
                        //.. BEDAV CLI 22.09.15
                        MatrixLine_LT."Size Run" := SizeRunsAssigned_PT."Size Run";
                        MatrixLine_LT."Size Line Line No." := SizeLineNo_L;
                        MatrixLine_LT.Insert();
                        PickQuantity(MatrixLine_LT, PurchLine_PT);
                    end;
                end;
            until ColoursAssigned_LT.Next() = 0;
    end;

    procedure DisbandMatrixlineOrder(MatrixLine_PT: Record "BET FN Purchase Line Matrix"; AskConfirm: Boolean): Boolean
    var
        MatrixLine_LT: Record "BET FN Purchase Line Matrix";
        MatrixLineSize_LT: Record "BET FN Purchase Line Matrix";
        OrderLine_LT: Record "Purchase Line";
        ConfirmManagement: Codeunit "Confirm Management";
        MatrixLineRefEKPrice_LTR: RecordRef;
        MatrixLineRefLPrice_LTR: RecordRef;
        MatrixLineRefVKPrice_LTR: RecordRef;
        MatrixLineFieldEKRefPrice_L: FieldRef;
        MatrixLineFieldLRefPrice_L: FieldRef;
        MatrixLineFieldVKRefPrice_L: FieldRef;
        DirectCost_L: Decimal;
        LPrice_L: Decimal;
        Quantity_L: Decimal;
        VKPrice_L: Decimal;
        FieldNo_L: Integer;
        DisbandMatrixQst: Label 'Would you like to disband the Matrix?';
    begin
        if AskConfirm then
            if not ConfirmManagement.GetResponse(DisbandMatrixQst, false) then
                exit(false);

        MatrixLine_PT.TestField("Document Class", MatrixLine_PT."Document Class"::Purchase);
        MatrixLine_LT.Reset();
        MatrixLine_LT.SetRange("Document Class", MatrixLine_PT."Document Class");
        MatrixLine_LT.SetRange("Document Type", MatrixLine_PT."Document Type");
        MatrixLine_LT.SetRange("Document No.", MatrixLine_PT."Document No.");
        MatrixLine_LT.SetRange("Line Type", MatrixLine_LT."Line Type"::"Qty.");
        if MatrixLine_LT.Find('-') then
            repeat
                // Die ursprünglichen Orderzeilen müssen zwischengespeichert werden
                if OrderLine_LT.Get(MatrixLine_LT."Document Type", MatrixLine_LT."Document No.", MatrixLine_LT."Assigned Order Line No.")
                then
                    if not TempOldPurchLine_GT.Get(
                    MatrixLine_LT."Document Type", MatrixLine_LT."Document No.", MatrixLine_LT."Assigned Order Line No.") then begin
                        TempOldPurchLine_GT.Init();
                        TempOldPurchLine_GT := OrderLine_LT;
                        TempOldPurchLine_GT.Insert();
                    end;
            until MatrixLine_LT.Next() = 0;
        MatrixLine_LT.Find('-');
        repeat
            MatrixLineSize_LT.SetRange("Document Class", MatrixLine_LT."Document Class");
            MatrixLineSize_LT.SetRange("Document Type", MatrixLine_LT."Document Type");
            MatrixLineSize_LT.SetRange("Document No.", MatrixLine_LT."Document No.");
            MatrixLineSize_LT.SetRange("Entry No.", MatrixLine_LT."Size Line Line No.");
            MatrixLineSize_LT.Find('-');
            MatrixLineRefSize_GTR.GetTable(MatrixLineSize_LT);

            // Unit Cost Line
            MatrixLine_PT.SetRange("Document Class", MatrixLine_LT."Document Class");
            MatrixLine_PT.SetRange("Document Type", MatrixLine_LT."Document Type");
            MatrixLine_PT.SetRange("Document No.", MatrixLine_LT."Document No.");
            MatrixLine_PT.SetRange("Size Line Line No.", MatrixLine_LT."Size Line Line No.");
            MatrixLine_PT.SetRange("Line Type", MatrixLine_LT."Line Type"::"Unit Cost");
            MatrixLine_PT.Find('-');
            MatrixLineRefEKPrice_LTR.GetTable(MatrixLine_PT);

            // Unit Price Line
            MatrixLine_PT.SetRange("Document Class", MatrixLine_LT."Document Class");
            MatrixLine_PT.SetRange("Document Type", MatrixLine_LT."Document Type");
            MatrixLine_PT.SetRange("Document No.", MatrixLine_LT."Document No.");
            MatrixLine_PT.SetRange("Size Line Line No.", MatrixLine_LT."Size Line Line No.");
            MatrixLine_PT.SetRange("Line Type", MatrixLine_LT."Line Type"::"Gross Sales Price");
            MatrixLine_PT.Find('-');
            MatrixLineRefVKPrice_LTR.GetTable(MatrixLine_PT);

            // LabelPrice Line
            MatrixLine_PT.SetRange("Document Class", MatrixLine_LT."Document Class");
            MatrixLine_PT.SetRange("Document Type", MatrixLine_LT."Document Type");
            MatrixLine_PT.SetRange("Document No.", MatrixLine_LT."Document No.");
            MatrixLine_PT.SetRange("Size Line Line No.", MatrixLine_LT."Size Line Line No.");
            MatrixLine_PT.SetRange("Line Type", MatrixLine_LT."Line Type"::"Label Price");
            MatrixLine_PT.Find('-');
            MatrixLineRefLPrice_LTR.GetTable(MatrixLine_PT);

            MatrixLineRef_GTR.GetTable(MatrixLine_LT);

            //FN ROP 11.06.18...
            for FieldNo_L := MatrixLine_PT.FieldNo("Field 1") to MatrixLine_PT.FieldNo("Field 40") do begin
                //statt:for FieldNo_L := 401 to 420 do begin
                // ...FN ROP 11.06.18
                MatrixLineFieldRefSize_G := MatrixLineRef_GTR.Field(FieldNo_L);
                Clear(Quantity_L);

                if not Evaluate(Quantity_L, Format(MatrixLineFieldRefSize_G.Value())) then
                    Quantity_L := 0;
                if Quantity_L >= 0 then begin
                    MatrixLineFieldRefSize_G := MatrixLineRefSize_GTR.Field(FieldNo_L);
                    MatrixLineFieldEKRefPrice_L := MatrixLineRefEKPrice_LTR.Field(FieldNo_L);
                    MatrixLineFieldVKRefPrice_L := MatrixLineRefVKPrice_LTR.Field(FieldNo_L);
                    MatrixLineFieldLRefPrice_L := MatrixLineRefLPrice_LTR.Field(FieldNo_L);

                    if not Evaluate(DirectCost_L, Format(MatrixLineFieldEKRefPrice_L.Value())) then
                        Clear(DirectCost_L);
                    if not Evaluate(VKPrice_L, Format(MatrixLineFieldVKRefPrice_L.Value())) then
                        Clear(VKPrice_L);
                    if not Evaluate(LPrice_L, Format(MatrixLineFieldLRefPrice_L.Value())) then
                        Clear(LPrice_L);

                    WriteOrderline(MatrixLine_LT, MatrixLineSize_LT, Quantity_L, Format(MatrixLineFieldRefSize_G.Value()),
                        DirectCost_L, VKPrice_L, LPrice_L, true);
                end;
            end;
            // delete Assigned OrderLine
            if OrderLine_LT.Get(MatrixLineSize_LT."Document Type",
                                MatrixLineSize_LT."Document No.",
                                MatrixLineSize_LT."Assigned Order Line No.") and
              ((OrderLine_LT."BET FN Colour" = '') or
              (OrderLine_LT."BET FN Size Run" = '') or
              (OrderLine_LT."BET FN Size" = ''))
            then
                OrderLine_LT.Delete();
        until MatrixLine_LT.Next() = 0;

        MatrixLine_LT.Reset();
        MatrixLine_LT.SetRange("Document Class", MatrixLine_PT."Document Class");
        MatrixLine_LT.SetRange("Document Type", MatrixLine_PT."Document Type");
        MatrixLine_LT.SetRange("Document No.", MatrixLine_PT."Document No.");
        if not MatrixLine_LT.IsEmpty() then  // USC
            MatrixLine_LT.DeleteAll();

        exit(true);
    end;

    procedure FormatCell(MatrixLine_PT: Record "BET FN Purchase Line Matrix"; FieldNo_P: Integer): Text[30]
    var
        MatrixLineRef_LTR: RecordRef;
        MatrixLineFieldRef_L: FieldRef;
        Number_L: Decimal;
    begin
        MatrixLineRef_LTR.GetTable(MatrixLine_PT);
        MatrixLineFieldRef_L := MatrixLineRef_LTR.Field(FieldNo_P);

        if not Evaluate(Number_L, Format(MatrixLineFieldRef_L.Value())) then
            exit(Format(MatrixLineFieldRef_L.Value()))
        else
            if MatrixLine_PT."Line Type" in [MatrixLine_PT."Line Type"::"Unit Cost",
                                             MatrixLine_PT."Line Type"::"Gross Sales Price",
                                             MatrixLine_PT."Line Type"::"Label Price"]
            then
                exit(Format(Number_L, 10, '<precision,2:5><Sign><Integer><Decimals>'))
            else
                if MatrixLine_PT."Line Type" <> MatrixLine_PT."Line Type"::"Qty." then
                    exit(Format(Number_L, 10, '<precision,2:2><Sign><Integer><Decimals>'))
                else
                    exit(Format(Number_L));

    end;

    procedure PickPrice(var MatrixLine_PT: Record "BET FN Purchase Line Matrix"; PurchLine_PT: Record "Purchase Line")
    var
        MatrixLine_LT: Record "BET FN Purchase Line Matrix";
        MatrixLineSize_LT: Record "BET FN Purchase Line Matrix";
        PurchLine_LT: Record "Purchase Line";
        TempPurchLine2_LT: Record "Purchase Line" temporary;
        PurchaseLineFunctions_LC: Codeunit "BET FN Purchase Line Functions";
        MatrixLineRefEKPrice_LTR: RecordRef;
        MatrixLineRefLPrice_LTR: RecordRef;
        MatrixLineRefVKPrice_LTR: RecordRef;
        MatrixLineFieldEKRefPrice_L: FieldRef;
        MatrixLineFieldLRefPrice_L: FieldRef;
        MatrixLineFieldVKRefPrice_L: FieldRef;
        FieldNo_L: Integer;
    begin
        PurchLine_LT.Reset();
        PurchLine_LT.SetCurrentKey("Document Type", "Document No.", Type, "No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
        PurchLine_LT.SetRange("Document Type", PurchLine_PT."Document Type");
        PurchLine_LT.SetRange("Document No.", PurchLine_PT."Document No.");
        PurchLine_LT.SetRange(Type, PurchLine_LT.Type::Item);
        PurchLine_LT.SetRange("No.", MatrixLine_PT."Item No.");
        PurchLine_LT.SetRange("BET FN Size Run", MatrixLine_PT."Size Run");
        PurchLine_LT.SetRange("BET FN Colour", MatrixLine_PT.Colour);

        MatrixLineSize_LT.SetRange("Document Class", MatrixLine_PT."Document Class");
        MatrixLineSize_LT.SetRange("Document Type", MatrixLine_PT."Document Type");
        MatrixLineSize_LT.SetRange("Document No.", MatrixLine_PT."Document No.");
        MatrixLineSize_LT.SetRange("Entry No.", MatrixLine_PT."Size Line Line No.");
        MatrixLineSize_LT.Find('-');
        MatrixLineRefSize_GTR.GetTable(MatrixLineSize_LT);

        // EK-Zeile
        MatrixLine_LT.SetRange("Document Class", MatrixLine_PT."Document Class");
        MatrixLine_LT.SetRange("Document Type", MatrixLine_PT."Document Type");
        MatrixLine_LT.SetRange("Document No.", MatrixLine_PT."Document No.");
        MatrixLine_LT.SetRange("Size Line Line No.", MatrixLine_PT."Size Line Line No.");
        MatrixLine_LT.SetRange("Line Type", MatrixLine_LT."Line Type"::"Unit Cost");
        MatrixLine_LT.Find('-');
        MatrixLineRefEKPrice_LTR.GetTable(MatrixLine_LT);

        // VK-Zeile
        MatrixLine_LT.SetRange("Document Class", MatrixLine_PT."Document Class");
        MatrixLine_LT.SetRange("Document Type", MatrixLine_PT."Document Type");
        MatrixLine_LT.SetRange("Document No.", MatrixLine_PT."Document No.");
        MatrixLine_LT.SetRange("Size Line Line No.", MatrixLine_PT."Size Line Line No.");
        MatrixLine_LT.SetRange("Line Type", MatrixLine_LT."Line Type"::"Gross Sales Price");
        MatrixLine_LT.Find('-');
        MatrixLineRefVKPrice_LTR.GetTable(MatrixLine_LT);

        // LabelPrice-Zeile
        MatrixLine_LT.SetRange("Document Class", MatrixLine_PT."Document Class");
        MatrixLine_LT.SetRange("Document Type", MatrixLine_PT."Document Type");
        MatrixLine_LT.SetRange("Document No.", MatrixLine_PT."Document No.");
        MatrixLine_LT.SetRange("Size Line Line No.", MatrixLine_PT."Size Line Line No.");
        MatrixLine_LT.SetRange("Line Type", MatrixLine_LT."Line Type"::"Label Price");
        MatrixLine_LT.Find('-');
        MatrixLineRefLPrice_LTR.GetTable(MatrixLine_LT);

        MatrixLineRef_GTR.GetTable(MatrixLine_PT);

        //FN ROP 11.06.18...
        for FieldNo_L := MatrixLine_LT.FieldNo("Field 1") to MatrixLine_LT.FieldNo("Field 40") do begin
            //statt:for FieldNo_L := 401 to 420 do begin
            // ...FN ROP 11.06.18
            MatrixLineFieldRefSize_G := MatrixLineRefSize_GTR.Field(FieldNo_L);
            if Format(MatrixLineFieldRefSize_G.Value()) <> '' then begin
                PurchLine_LT.SetRange("BET FN Size", Format(MatrixLineFieldRefSize_G.Value()));
                if PurchLine_LT.Find('-') then begin
                    MatrixLineFieldEKRefPrice_L := MatrixLineRefEKPrice_LTR.Field(FieldNo_L);
                    MatrixLineFieldEKRefPrice_L.Value(Format(PurchLine_LT."Direct Unit Cost", 10, '<precision,2:2><Sign><Integer><Decimals>'));

                    MatrixLineFieldVKRefPrice_L := MatrixLineRefVKPrice_LTR.Field(FieldNo_L);
                    MatrixLineFieldVKRefPrice_L.Value(Format(PurchLine_LT."BET FN Gross Sales Price LCY", 10,
                                                           '<precision,2:2><Sign><Integer><Decimals>'));

                    MatrixLineFieldLRefPrice_L := MatrixLineRefLPrice_LTR.Field(FieldNo_L);
                    MatrixLineFieldLRefPrice_L.Value(Format(PurchLine_LT."BET FN Label Price LCY", 10, '<precision,2:2><Sign><Integer><Decimals>'));

                end else begin  // Pick new Price
                    TempPurchLine2_LT.Reset();
                    TempPurchLine2_LT.Init();
                    TempPurchLine2_LT.SuspendStatusCheck(true);
                    TempPurchLine2_LT := PurchLine_PT;
                    TempPurchLine2_LT."Line No." := 0;
                    // set all Quantities 0
                    TempPurchLine2_LT.Quantity := 0;
                    TempPurchLine2_LT."Outstanding Quantity" := 0;
                    TempPurchLine2_LT."Qty. to Invoice" := 0;
                    TempPurchLine2_LT."Qty. to Receive" := 0;
                    TempPurchLine2_LT."Qty. Rcd. Not Invoiced" := 0;
                    TempPurchLine2_LT."Quantity Received" := 0;
                    TempPurchLine2_LT."Quantity Invoiced" := 0;
                    TempPurchLine2_LT."Quantity (Base)" := 0;
                    TempPurchLine2_LT."Outstanding Qty. (Base)" := 0;
                    TempPurchLine2_LT."Qty. to Invoice (Base)" := 0;
                    TempPurchLine2_LT."Qty. to Receive (Base)" := 0;
                    TempPurchLine2_LT."Qty. Rcd. Not Invoiced (Base)" := 0;
                    TempPurchLine2_LT."Qty. Received (Base)" := 0;
                    TempPurchLine2_LT."Qty. Invoiced (Base)" := 0;
                    TempPurchLine2_LT."Return Qty. to Ship" := 0;
                    TempPurchLine2_LT."Return Qty. to Ship (Base)" := 0;
                    TempPurchLine2_LT."Return Qty. Shipped Not Invd." := 0;
                    TempPurchLine2_LT."Ret. Qty. Shpd Not Invd.(Base)" := 0;
                    TempPurchLine2_LT."Return Qty. Shipped" := 0;
                    TempPurchLine2_LT."Return Qty. Shipped (Base)" := 0;
                    TempPurchLine2_LT."Reserved Quantity" := 0;
                    TempPurchLine2_LT."Reserved Qty. (Base)" := 0;
                    TempPurchLine2_LT."Whse. Outstanding Qty. (Base)" := 0;
                    TempPurchLine2_LT."Qty. to Assign" := 0;
                    TempPurchLine2_LT."Qty. Assigned" := 0;

                    TempPurchLine2_LT."Variant Code" := '';
                    TempPurchLine2_LT.Validate("No.", MatrixLine_PT."Item No.");
                    TempPurchLine2_LT."BET FN Size Run" := MatrixLine_PT."Size Run";
                    TempPurchLine2_LT."BET FN Colour" := MatrixLine_PT.Colour;
                    TempPurchLine2_LT."BET FN Size" := Format(MatrixLineFieldRefSize_G.Value());

                    //BEDAV CLI 13.08.15 ..
                    //TempPurchLine2_LT.Validate(Size);
                    //.. BEDAV CLI 13.08.15

                    // !!! Funktion gibt es nicht mehr: TempPurchLine2_LT.UpdateDirectUnitCost(TempPurchLine2_LT.FieldNo(Size));   // wg. EK-Übergrößen

                    //BEDAV HW 10.11.15...
                    //      TempPurchLine2_LT.Validate(Size);
                    //      TempPurchLine2_LT."Gross Sales Price (LCY)" := SalesPriceCalcMgt_LC.GetGrossSalesPriceForLocation_FN(
                    //                                                                              TempPurchLine2_LT.Type,
                    //                                                                              TempPurchLine2_LT."No.",
                    //                                                                              TempPurchLine2_LT."Variant Code",
                    //                                                                              TempPurchLine2_LT."Location Code",
                    //                                                                              TempPurchLine2_LT."Expected Receipt Date");
                    //      if TempPurchLine2_LT."Gross Sales Price (LCY)" > 0 then
                    //        TempPurchLine2_LT.Validate("Gross Sales Price (LCY)");
                    //...HB HW 10.11.15
                    // beterna CLI 06.08.19...
                    // TempPurchLine2_LT.CalcGrossSalesPrice_FN();                       // wg. VK-Übergrößen
                    PurchaseLineFunctions_LC.CalcGrossSalesPrice_FN(TempPurchLine2_LT);  // wg. VK-Übergrößen
                                                                                         // ...beterna CLI 06.08.19

                    MatrixLineFieldEKRefPrice_L := MatrixLineRefEKPrice_LTR.Field(FieldNo_L);
                    MatrixLineFieldEKRefPrice_L.Value(Format(TempPurchLine2_LT."Direct Unit Cost", 10,
                                                           '<precision,2:2><Sign><Integer><Decimals>'));

                    MatrixLineFieldVKRefPrice_L := MatrixLineRefVKPrice_LTR.Field(FieldNo_L);
                    MatrixLineFieldVKRefPrice_L.Value(Format(TempPurchLine2_LT."BET FN Gross Sales Price LCY", 10,
                                                             '<precision,2:2><Sign><Integer><Decimals>'));

                    MatrixLineFieldLRefPrice_L := MatrixLineRefLPrice_LTR.Field(FieldNo_L);
                    MatrixLineFieldLRefPrice_L.Value(Format(TempPurchLine2_LT."BET FN Label Price LCY", 10, '<precision,2:2><Sign><Integer><Decimals>')
              );

                end;
            end;
        end;

        MatrixLineRefEKPrice_LTR.Modify();
        MatrixLineRefVKPrice_LTR.Modify();
        MatrixLineRefLPrice_LTR.Modify();
    end;

    procedure PickQuantity(var MatrixLine_PT: Record "BET FN Purchase Line Matrix"; PurchLine_PT: Record "Purchase Line")
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        MatrixLineSize_LT: Record "BET FN Purchase Line Matrix";
        ItemVariant_LT: Record "Item Variant";
        PurchLine_LT: Record "Purchase Line";
        Vendor_LT: Record Vendor;
        LotConsistency_L: Boolean;
        SizeCode_L: Code[10];
        TempLotQty_L: Decimal;
        TempTotalQty_L: Decimal;
        FieldNo_L: Integer;
        LineNotFoundErr: Label 'Line not found with Lot Code %1 Colour %2 Size%3.', Comment = '%1 %2 %3';
        QuantityNotLotQuantityErr: Label 'Quantity <> Lot Quantity (Base) * Lot Quantity.';
    begin
        PurchLine_LT.Reset();
        PurchLine_LT.SetCurrentKey("Document Type", "Document No.", Type, "No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
        PurchLine_LT.SetRange("Document Type", PurchLine_PT."Document Type");
        PurchLine_LT.SetRange("Document No.", PurchLine_PT."Document No.");
        PurchLine_LT.SetRange(Type, PurchLine_LT.Type::Item);
        PurchLine_LT.SetRange("No.", MatrixLine_PT."Item No.");
        PurchLine_LT.SetRange("BET FN Size Run", MatrixLine_PT."Size Run");
        PurchLine_LT.SetRange("BET FN Colour", MatrixLine_PT.Colour);
        PurchLine_LT.SetRange("BET FN Lot Code", MatrixLine_PT."Lot Code");
        MatrixLineSize_LT.SetRange("Document Class", MatrixLine_PT."Document Class");
        MatrixLineSize_LT.SetRange("Document Type", MatrixLine_PT."Document Type");
        MatrixLineSize_LT.SetRange("Document No.", MatrixLine_PT."Document No.");
        MatrixLineSize_LT.SetRange("Entry No.", MatrixLine_PT."Size Line Line No.");
        MatrixLineSize_LT.SetRange("Line Type", MatrixLine_PT."Line Type"::Size);
        MatrixLineSize_LT.Find('-');
        MatrixLineRefSize_GTR.GetTable(MatrixLineSize_LT);

        MatrixLineRef_GTR.GetTable(MatrixLine_PT);

        //BEDAV CLI 07.08.15 ..
        FashionSetup_LT.Get();
        ItemVariant_LT.Reset();
        ItemVariant_LT.SetRange("Item No.", MatrixLine_PT."Item No.");
        ItemVariant_LT.SetRange("BET FN Size Run", MatrixLine_PT."Size Run");
        ItemVariant_LT.SetRange("BET FN Colour", MatrixLine_PT.Colour);
        //.. BEDAV CLI 07.08.15

        //FN ROP 11.06.18...
        for FieldNo_L := MatrixLine_PT.FieldNo("Field 1") to MatrixLine_PT.FieldNo("Field 40") do begin
            //statt:for FieldNo_L := MatrixLine_PT.FieldNo("Field 1") to MatrixLine_PT.FieldNo("Field 20") do begin
            // ...FN ROP 11.06.18
            SizeCode_L := '';
            MatrixLineFieldRefSize_G := MatrixLineRefSize_GTR.Field(FieldNo_L);
            SizeCode_L := Format(MatrixLineFieldRefSize_G.Value());
            if SizeCode_L <> '' then begin
                PurchLine_LT.SetRange("BET FN Size", SizeCode_L);

                //BEDAV CLI 07.08.15 ..
                ItemVariant_LT.SetRange("BET FN Size", SizeCode_L);
                Vendor_LT.Get(PurchLine_PT."Buy-from Vendor No.");   // BEDAV USC 08.11.15
                if (ItemVariant_LT.IsEmpty()) and (Vendor_LT."BET FN Purch Only Allowd Vrnts") then begin
                    MatrixLineFieldRef_G := MatrixLineRef_GTR.Field(FieldNo_L);
                    MatrixLineFieldRef_G.Value(Format(FashionSetup_LT."Symb. Invalid Variants Matrix"));
                end else begin
                    //.. BEDAV CLI 07.08.15

                    LotConsistency_L := CheckLotIncludesVariant(MatrixLine_PT, SizeCode_L);
                    if LotConsistency_L then
                        if not PurchLine_LT.Find('-') then
                            Error(LineNotFoundErr, MatrixLine_PT."Lot Code", MatrixLine_PT.Colour, SizeCode_L);

                    TempLotQty_L := PurchLine_LT."BET FN Lot Quantity";
                    if TempLotQty_L = 0 then
                        TempLotQty_L := 1;

                    if MatrixLineSize_LT.Prefacing then begin
                        PurchLine_LT.CalcSums(Quantity);
                        TempTotalQty_L := PurchLine_LT.Quantity;
                        MatrixLineFieldRef_G := MatrixLineRef_GTR.Field(FieldNo_L);
                        if PurchLine_LT.Quantity <> 0 then
                            MatrixLineFieldRef_G.Value(Format(PurchLine_LT.Quantity / TempLotQty_L));
                    end else
                        if MatrixLine_PT."Line Type" = MatrixLine_PT."Line Type"::"Source Qty." then begin
                            PurchLine_LT.CalcSums("Outstanding Quantity");
                            TempTotalQty_L := PurchLine_LT."Outstanding Quantity";
                            MatrixLineFieldRef_G := MatrixLineRef_GTR.Field(FieldNo_L);
                            if PurchLine_LT."Outstanding Quantity" <> 0 then
                                MatrixLineFieldRef_G.Value(Format(PurchLine_LT."Outstanding Quantity" / TempLotQty_L));
                        end else begin
                            PurchLine_LT.CalcSums("Qty. to Receive");
                            TempTotalQty_L := PurchLine_LT."Qty. to Receive";
                            MatrixLineFieldRef_G := MatrixLineRef_GTR.Field(FieldNo_L);
                            if PurchLine_LT."Qty. to Receive" <> 0 then
                                MatrixLineFieldRef_G.Value(Format(PurchLine_LT."Qty. to Receive" / TempLotQty_L));
                        end;

                    if LotConsistency_L then
                        if TempTotalQty_L / TempLotQty_L <> PurchLine_LT."BET FN Lot Quantity Base" then
                            Error(QuantityNotLotQuantityErr);
                end;
            end;
        end;
        MatrixLineRef_GTR.Modify();
    end;

    procedure TestCell(MatrixLine_PT: Record "BET FN Purchase Line Matrix"; FieldNo_P: Integer)
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        MatrixLineSize_LT: Record "BET FN Purchase Line Matrix";
        VendorColours_LT: Record "BET FN Vendor Colour";
        MatrixLineRef_LTR: RecordRef;
        MatrixLineFieldRef_L: FieldRef;
        Number_L: Decimal;
        InputMustBeNumericErr: Label 'The Input must be numeric.';
        SizeMustNotBeEmptyErr: Label 'Size must not be empty.';
    begin
        MatrixLineSize_LT.SetRange("Document Class", MatrixLine_PT."Document Class");
        MatrixLineSize_LT.SetRange("Document Type", MatrixLine_PT."Document Type");
        MatrixLineSize_LT.SetRange("Document No.", MatrixLine_PT."Document No.");
        MatrixLineSize_LT.SetRange("Entry No.", MatrixLine_PT."Size Line Line No.");
        MatrixLineSize_LT.Find('-');
        MatrixLineRefSize_GTR.GetTable(MatrixLineSize_LT);
        MatrixLineFieldRefSize_G := MatrixLineRefSize_GTR.Field(FieldNo_P);

        if Format(MatrixLineFieldRefSize_G.Value()) = '' then
            Error(SizeMustNotBeEmptyErr);

        MatrixLineRef_LTR.GetTable(MatrixLine_PT);
        MatrixLineFieldRef_L := MatrixLineRef_LTR.Field(FieldNo_P);

        if not Evaluate(Number_L, Format(MatrixLineFieldRef_L.Value())) and (Format(MatrixLineFieldRef_L.Value()) <> '') then
            Error(InputMustBeNumericErr);

        if MatrixLine_PT."Line Type" = MatrixLine_PT."Line Type"::"Qty." then begin
            MatrixLine_PT.TestField(Colour);
            if UseVendorColours_G then
                // BEDAV USC 15.10.15...
                if not VendorColours_LT.Get(MatrixLine_PT."Buy-from Vendor No.", MatrixLine_PT."Vendor Colour Code") then begin
                    VendorColours_LT."Vendor No." := MatrixLine_PT."Buy-from Vendor No.";
                    VendorColours_LT."Vendor Colour Code" := MatrixLine_PT."Vendor Colour Code";
                    VendorColours_LT."Vendor Colour Description 2" := MatrixLine_PT."Vendor Colour Description";
                    VendorColours_LT."Colour Code" := MatrixLine_PT.Colour;
                    VendorColours_LT."Statistic Colour Code" := MatrixLine_PT."Statistic Colour Code";
                    VendorColours_LT.Insert();
                end;
            // ...BEDAV USC 15.10.15
            if not ColoursAssigned_LT.Get(MatrixLine_PT."Item No.", MatrixLine_PT.Colour) then begin
                ColoursAssigned_LT.Init();
                ColoursAssigned_LT."Item No." := MatrixLine_PT."Item No.";
                ColoursAssigned_LT."Colour Code" := MatrixLine_PT.Colour;
                ColoursAssigned_LT."Colour Description" := MatrixLine_PT."Colour Description";
                ColoursAssigned_LT."Statistic Colour Code" := MatrixLine_PT."Statistic Colour Code";  // BEDAV USC 15.10.15
                ColoursAssigned_LT.Insert();
            end;
        end;
        OnAfterTestCell(MatrixLine_PT, MatrixLineSize_LT, Format(MatrixLineFieldRefSize_G.Value()), Number_L);
    end;

    procedure WriteOrderline(MatrixLine_PT: Record "BET FN Purchase Line Matrix"; SizeLine_PT: Record "BET FN Purchase Line Matrix"; Quant_P: Decimal; Size_P: Code[10]; DirectCost_P: Decimal; VKPrice_P: Decimal; LPrice_P: Decimal; DisbandAtCurrPos_P: Boolean)
    var
        ItemIdentifier_LT: Record "BET FN EAN";
        NewPurchLine_LT: Record "Purchase Line";
        PurchLine_LT: Record "Purchase Line";
        PurchaseLineFlags_LC: Codeunit "BET FN Purchase Line Flags";
        QuantBase_L: Decimal;
    begin
        MatrixLine_PT.Find();
        TempOldPurchLine_GT.Get(MatrixLine_PT."Document Type", MatrixLine_PT."Document No.", MatrixLine_PT."Assigned Order Line No.");

        if not DisbandAtCurrPos_P then begin
            PurchLine_LT.Reset();
            PurchLine_LT.SetRange("Document Type", MatrixLine_PT."Document Type");
            PurchLine_LT.SetRange("Document No.", MatrixLine_PT."Document No.");
            if PurchLine_LT.Find('+') then
                NewOrderLineNo_G := PurchLine_LT."Line No."
            else
                Clear(NewOrderLineNo_G);
        end else
            if NewOrderLineNo_G = 0 then
                NewOrderLineNo_G := SizeLine_PT."Assigned Order Line No.";

        QuantBase_L := Quant_P;
        Quant_P := Quant_P * MatrixLine_PT."Lot Quantity";

        PurchLine_LT.Reset();
        PurchLine_LT.SetCurrentKey("Document Type", "Document No.", Type, "No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
        PurchLine_LT.SetRange("Document Type", MatrixLine_PT."Document Type");
        PurchLine_LT.SetRange("Document No.", MatrixLine_PT."Document No.");
        PurchLine_LT.SetRange(Type, PurchLine_LT.Type::Item);
        PurchLine_LT.SetRange("No.", SizeLine_PT."Item No.");
        PurchLine_LT.SetRange("BET FN Size Run", SizeLine_PT."Size Run");
        PurchLine_LT.SetRange("BET FN Size", Size_P);
        PurchLine_LT.SetRange("BET FN Colour", MatrixLine_PT.Colour);
        PurchLine_LT.SetRange("BET FN Lot Code", MatrixLine_PT."Lot Code");
        if PurchLine_LT.Find('-') then begin    // Lot there -> change Values

            // BEDAV MTH 25.04.13
            //BEDAV CLI 12.08.15 ..
            //statt: if SizeLine_PT.Prefacing then
            //statt: PurchLine_LT.Validate(Quantity,Quant_P)
            //statt:   else begin
            if SizeLine_PT.Prefacing then begin
                PurchLine_LT.Validate(Quantity, Quant_P);
                PurchLine_LT.Validate("BET FN Colour", MatrixLine_PT.Colour);
                PurchLine_LT.Validate("BET FN Vendor Colour Code", MatrixLine_PT."Vendor Colour Code");
            end else begin
                //.. BEDAV CLI 12.08.15
                if Abs(Quant_P) > Abs(PurchLine_LT."Outstanding Quantity") then begin
                    // beterna CLI 08.08.19...
                    // PurchLine_LT.NonPriceActualization_FN(true);
                    // PurchLine_LT.WareHouseAllowOvership_FN(true);
                    //PurchLine_LT.WareHouseAllowChangeQty_FN(true);
                    //PurchaseHeader_LT.Get(PurchLine_LT."Document Type", "Document No.");
                    //PurchaseHeader_LT."No Price Actualization" := true;
                    //PurchaseHeader_LT."Whse. Allow Overship" := true;
                    //PurchaseHeader_LT."Whse. Allow Change Qty." := true;
                    //PurchaseHeader_LT.Modify();
                    PurchaseLineFlags_LC.SetFashNoPriceActualizing(true);
                    PurchaseLineFlags_LC.SetWhseAllowOvership(true);
                    PurchaseLineFlags_LC.SetFashionWHAllowChangeQty(true);
                    // ...beterna CLI 08.08.19
                end;
                PurchLine_LT.Validate("Qty. to Receive", Quant_P);
            end;
            PurchLine_LT."BET FN Lot Code" := MatrixLine_PT."Lot Code";

            if SizeLine_PT.Prefacing then
                PurchLine_LT."BET FN Lot Quantity" := MatrixLine_PT."Lot Quantity";

            //BEDAV CLI 12.08.15 ..
            //statt: PurchLine_LT."Lot Quantity (Base)" := QuantBase_L;
            //statt: PurchLine_LT.Validate("Direct Unit Cost",DirectCost_P);
            //statt: PurchLine_LT.Validate("Gross Sales Price (LCY)",VKPrice_P);
            //statt: PurchLine_LT.Validate("Label Price (LCY)",LPrice_P);
            //statt: PurchLine_LT.Modify();
            if Quant_P = 0 then
                PurchLine_LT.Delete()
            else begin
                PurchLine_LT."BET FN Lot Quantity Base" := QuantBase_L;
                // PurchLine_LT.Validate("Direct Unit Cost", DirectCost_P);
                // PurchLine_LT.Validate("BET FN Gross Sales Price LCY", VKPrice_P);
                // PurchLine_LT.Validate("BET FN Label Price LCY", LPrice_P);

                OnBeforeModifyPurchLineAtDisband(PurchLine_LT);

                PurchLine_LT.Modify();
            end;
            //.. BEDAV CLI 12.08.15

            PurchaseLineFlags_LC.SetFashNoPriceActualizing(false);
            PurchaseLineFlags_LC.SetWhseAllowOvership(false);
            PurchaseLineFlags_LC.SetFashionWHAllowChangeQty(false);
        end else    // new Line
            if Quant_P > 0 then begin
                if not DisbandAtCurrPos_P then
                    NewOrderLineNo_G := NewOrderLineNo_G + 10000
                else
                    NewOrderLineNo_G := NewOrderLineNo_G + 10;

                NewPurchLine_LT.Init();
                NewPurchLine_LT."Document Type" := MatrixLine_PT."Document Type";
                NewPurchLine_LT."Document No." := MatrixLine_PT."Document No.";
                NewPurchLine_LT."Line No." := NewOrderLineNo_G;

                if not NewPurchLine_LT.Insert(true) then
                    repeat
                        NewOrderLineNo_G := NewOrderLineNo_G + 10;
                        NewPurchLine_LT."Line No." := NewOrderLineNo_G;
                    until NewPurchLine_LT.Insert(true);

                NewPurchLine_LT.Validate(Type, NewPurchLine_LT.Type::Item);
                NewPurchLine_LT.Validate("No.", SizeLine_PT."Item No.");
                NewPurchLine_LT.Validate("BET FN Colour", MatrixLine_PT.Colour);
                NewPurchLine_LT.Validate("BET FN Size Run", MatrixLine_PT."Size Run");
                NewPurchLine_LT.Validate("BET FN Size", Size_P);
                NewPurchLine_LT."BET FN Lot Code" := MatrixLine_PT."Lot Code";
                NewPurchLine_LT."BET FN Lot Quantity" := MatrixLine_PT."Lot Quantity";
                NewPurchLine_LT."BET FN Lot Quantity Base" := QuantBase_L;
                NewPurchLine_LT.Validate(Quantity, Quant_P);
                NewPurchLine_LT."BET FN Statistic Colour Code" := MatrixLine_PT."Statistic Colour Code";  // BEDAV USC 15.10.15
                NewPurchLine_LT."BET FN Colour Description" := MatrixLine_PT."Colour Description";
                NewPurchLine_LT."BET FN Vendor Colour Code" := MatrixLine_PT."Vendor Colour Code";  // BEDAV USC 15.10.15
                NewPurchLine_LT."BET FN Vendor Colour Desc" := MatrixLine_PT."Vendor Colour Description";  // BEDAV USC 15.10.15

                // NewPurchLine_LT.Validate("Direct Unit Cost", DirectCost_P);
                // NewPurchLine_LT.Validate("BET FN Gross Sales Price LCY", VKPrice_P);
                // NewPurchLine_LT.Validate("BET FN Label Price LCY", LPrice_P);

                NewPurchLine_LT."BET FN Brand" := TempOldPurchLine_GT."BET FN Brand";
                NewPurchLine_LT."BET FN Division" := TempOldPurchLine_GT."BET FN Division";
                NewPurchLine_LT."BET FN Main Waregroup" := TempOldPurchLine_GT."BET FN Main Waregroup";
                NewPurchLine_LT."BET FN Campaign No" := TempOldPurchLine_GT."BET FN Campaign No";
                NewPurchLine_LT."BET FN Order Season" := TempOldPurchLine_GT."BET FN Order Season";
                if NewPurchLine_LT."BET FN Identification Nos Type" = NewPurchLine_LT."BET FN Identification Nos Type"::EAN then begin
                    ItemIdentifier_LT.Reset();
                    ItemIdentifier_LT.SetCurrentKey("Item No.", "Vendor Colour", "Size Run", Size);
                    ItemIdentifier_LT.SetRange("Item No.", SizeLine_PT."Item No.");
                    ItemIdentifier_LT.SetRange("Colour Code", MatrixLine_PT.Colour);  // BEDAV USC 15.10.15
                    ItemIdentifier_LT.SetRange("Size Run", MatrixLine_PT."Size Run");
                    ItemIdentifier_LT.SetRange(Size, Size_P);
                    if ItemIdentifier_LT.FindFirst() then  // BEDAV USC 15.10.15
                        NewPurchLine_LT."BET FN EAN Code" := ItemIdentifier_LT.Code;
                end;

                OnBeforeModifyPurchLineAtDisband(NewPurchLine_LT);

                NewPurchLine_LT.Modify();
            end;
    end;

    procedure CheckLotIncludesVariant(MatrixLine_PT: Record "BET FN Purchase Line Matrix"; ToCheckSizeCode_P: Code[10]) CheckThisSize: Boolean
    var
        LotHead_LT: Record "BET FN Lot Header";
        LotColourLine_LT: Record "BET FN Lot Line";
        LotSizeLine_LT: Record "BET FN Lot Line";
        LotColourLineRef_LTR: RecordRef;
        LotSizeLineRef_LTR: RecordRef;
        LotColourFieldRef_L: FieldRef;
        LotSizeFieldRef_L: FieldRef;
        SizeCode_L: Code[10];
        SizeQty_L: Decimal;
        i_L: Integer;
    begin
        CheckThisSize := false;
        if (MatrixLine_PT."Lot Code" <> '') and (ToCheckSizeCode_P <> '') then begin
            LotHead_LT.Get(MatrixLine_PT."Item No.", MatrixLine_PT."Lot Code");
            LotSizeLine_LT.Reset();
            LotSizeLine_LT.SetRange("Item No.", LotHead_LT."Item No.");
            LotSizeLine_LT.SetRange("Lot Code", LotHead_LT."Lot Code");
            LotSizeLine_LT.SetRange("Size Run", MatrixLine_PT."Size Run");
            LotSizeLine_LT.SetRange("Line Type", LotSizeLine_LT."Line Type"::Size);
            LotSizeLine_LT.Find('-');
            LotSizeLineRef_LTR.GetTable(LotSizeLine_LT);
            //FN ROP 11.06.18...
            for i_L := LotSizeLine_LT.FieldNo(LotSizeLine_LT."Field 1") to LotSizeLine_LT.FieldNo(LotSizeLine_LT."Field 40") do begin
                //statt:for i_L := LotSizeLine_LT.FieldNo(LotSizeLine_LT."Field 1") to  LotSizeLine_LT.FieldNo(LotSizeLine_LT."Field 20") do begin
                // ...FN ROP 11.06.18
                SizeCode_L := '';
                SizeQty_L := 0;
                LotSizeFieldRef_L := LotSizeLineRef_LTR.Field(i_L);
                SizeCode_L := Format(LotSizeFieldRef_L.Value());
                if SizeCode_L = ToCheckSizeCode_P then begin
                    LotColourLine_LT.Reset();
                    LotColourLine_LT.SetRange("Item No.", LotHead_LT."Item No.");
                    LotColourLine_LT.SetRange("Lot Code", LotHead_LT."Lot Code");
                    LotColourLine_LT.SetRange("Line Type", LotColourLine_LT."Line Type"::Colour);
                    LotColourLine_LT.SetRange(Colour, MatrixLine_PT.Colour);
                    LotColourLine_LT.SetRange("Size Run", MatrixLine_PT."Size Run");
                    if LotColourLine_LT.Find('-') then begin
                        LotColourLineRef_LTR.GetTable(LotColourLine_LT);
                        LotColourFieldRef_L := LotColourLineRef_LTR.Field(i_L);
                        if not Evaluate(SizeQty_L, Format(LotColourFieldRef_L.Value())) then
                            SizeQty_L := 0;
                        if SizeQty_L <> 0 then begin
                            CheckThisSize := true;
                            i_L := LotSizeLine_LT.FieldNo(LotSizeLine_LT."Field 20") + 1;
                        end;
                    end;
                end;
            end;
        end;
    end;

    procedure PriceToRightSide(var MatrixLine_LT: Record "BET FN Purchase Line Matrix"; FieldNr_P: Integer)
    var
        SizeMxLine_LT: Record "BET FN Purchase Line Matrix";
        MatrixLine_LRR: RecordRef;
        SizeMxLine_LRR: RecordRef;
        MatrixLine_LFR: FieldRef;
        SizeMxLine_LFR: FieldRef;
        FieldVal_L: Code[10];
        Size_L: Code[10];
        k: Integer;
    begin
        if MatrixLine_LT."Line Type" in [3, 4, 5, 6] then begin
            SizeMxLine_LT.Reset();
            SizeMxLine_LT.SetRange("Document Class", MatrixLine_LT."Document Class");
            SizeMxLine_LT.SetRange("Document Type", MatrixLine_LT."Document Type");
            SizeMxLine_LT.SetRange("Document No.", MatrixLine_LT."Document No.");
            SizeMxLine_LT.SetRange("Entry No.", MatrixLine_LT."Size Line Line No.");
            SizeMxLine_LT.SetRange("Item No.", MatrixLine_LT."Item No.");
            SizeMxLine_LT.SetRange("Lot Code", MatrixLine_LT."Lot Code");
            SizeMxLine_LT.SetRange("Line Type", SizeMxLine_LT."Line Type"::Size);
            SizeMxLine_LT.SetRange(Colour, MatrixLine_LT.Colour);
            SizeMxLine_LT.SetRange("Size Run", MatrixLine_LT."Size Run");
            SizeMxLine_LT.FindFirst();
            SizeMxLine_LRR.GetTable(SizeMxLine_LT);

            MatrixLine_LRR.GetTable(MatrixLine_LT);
            MatrixLine_LFR := MatrixLine_LRR.Field(FieldNr_P);
            FieldVal_L := MatrixLine_LFR.Value();
            //FN ROP 11.06.18...
            for k := FieldNr_P to MatrixLine_LT.FieldNo("Field 40") do begin
                //statt:for k := FieldNr_P to FieldNo("Field 20") do begin
                // ...FN ROP 11.06.18

                Size_L := '';
                SizeMxLine_LFR := SizeMxLine_LRR.Field(k);
                Size_L := Format(SizeMxLine_LFR.Value());
                if Size_L <> '' then begin
                    MatrixLine_LFR := MatrixLine_LRR.Field(k);
                    MatrixLine_LFR.Value := FieldVal_L;
                end;
            end;
            MatrixLine_LRR.Modify();
        end;
    end;

    procedure CheckItemVariant(var PurchLineMatrix_PT: Record "BET FN Purchase Line Matrix")
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        PurchMatrixSizeLine_LT: Record "BET FN Purchase Line Matrix";
        ItemVariant_LT: Record "Item Variant";
        RecRefSize_LRR: RecordRef;
        RecRefSizeLine_LRR: RecordRef;
        FieldRefSize_LFR: FieldRef;
        FieldRefSizeLine_LFR: FieldRef;
        HasChanged_L: Boolean;
        Size_L: Code[10];
        Index_L: Integer;
    begin
        // BEDAV CLI 14.08.15 ..
        FashionSetup_LT.Get();
        PurchMatrixSizeLine_LT.Reset();
        PurchMatrixSizeLine_LT.SetRange("Document Class", PurchLineMatrix_PT."Document Class");
        PurchMatrixSizeLine_LT.SetRange("Document Type", PurchLineMatrix_PT."Document Type");
        PurchMatrixSizeLine_LT.SetRange("Document No.", PurchLineMatrix_PT."Document No.");
        PurchMatrixSizeLine_LT.SetRange("Item No.", PurchLineMatrix_PT."Item No.");
        PurchMatrixSizeLine_LT.SetRange("Line Type", PurchMatrixSizeLine_LT."Line Type"::Size);
        PurchMatrixSizeLine_LT.FindFirst();

        RecRefSizeLine_LRR.GetTable(PurchMatrixSizeLine_LT);
        RecRefSize_LRR.GetTable(PurchLineMatrix_PT);

        //FN ROP 11.06.18...
        for Index_L := PurchMatrixSizeLine_LT.FieldNo("Field 1") to PurchMatrixSizeLine_LT.FieldNo("Field 40") do begin
            //statt:for Index_L := PurchMatrixSizeLine_LT.FieldNo("Field 1") to PurchMatrixSizeLine_LT.FieldNo("Field 20") do begin
            // ...FN ROP 11.06.18
            Clear(Size_L);
            FieldRefSizeLine_LFR := RecRefSizeLine_LRR.Field(Index_L);
            FieldRefSize_LFR := RecRefSize_LRR.Field(Index_L);

            Size_L := FieldRefSizeLine_LFR.Value();

            ItemVariant_LT.Reset();
            ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Colour");
            ItemVariant_LT.SetRange("Item No.", PurchLineMatrix_PT."Item No.");
            ItemVariant_LT.SetRange("BET FN Colour", PurchLineMatrix_PT.Colour);
            ItemVariant_LT.SetRange("BET FN Size Run", PurchLineMatrix_PT."Size Run");
            ItemVariant_LT.SetRange("BET FN Size", Size_L);
            if ItemVariant_LT.IsEmpty() then begin
                FieldRefSize_LFR.Value(FashionSetup_LT."Symb. Invalid Variants Matrix");
                HasChanged_L := true;
            end;
        end;
        if HasChanged_L then
            RecRefSize_LRR.Modify();
        //.. BEDAV CLI 14.08.15
    end;

    procedure SetVendorColours(UseVendorColours: Boolean)
    begin
        UseVendorColours_G := UseVendorColours;
    end;

    procedure AddNewColourLine(xBETFNPurchaseLineMatrix: Record "BET FN Purchase Line Matrix")
    var
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        BETFNPurchaseLineMatrix: Record "BET FN Purchase Line Matrix";
        BETFNPurchaseLineMatrixSize: Record "BET FN Purchase Line Matrix";
        Vendor: Record Vendor;
        StatisticColour: Code[10];
        ColourCode: Code[35];
        VendorColourCode: Code[35];
        LineNo: Integer;
        ColourExistsErr: Label 'Colour %1 %2 is already existing in table %3', Comment = '%1 %2 %3';
        ColourDescription: Text[50];
        VendorColourDescription: Text[50];
    begin
        // BEDAV USC 06.11.15 ..
        BETFNPurchaseLineMatrixSize.Reset();
        BETFNPurchaseLineMatrixSize.SetRange("Document Class", xBETFNPurchaseLineMatrix."Document Class");
        BETFNPurchaseLineMatrixSize.SetRange("Document Type", xBETFNPurchaseLineMatrix."Document Type");
        BETFNPurchaseLineMatrixSize.SetRange("Document No.", xBETFNPurchaseLineMatrix."Document No.");
        BETFNPurchaseLineMatrixSize.SetRange("Line Type", BETFNPurchaseLineMatrixSize."Line Type"::Size);
        BETFNPurchaseLineMatrixSize.SetRange("Entry No.", xBETFNPurchaseLineMatrix."Size Line Line No.");
        BETFNPurchaseLineMatrixSize.Find('-');

        BETFNPurchaseLineMatrix.Reset();
        BETFNPurchaseLineMatrix.SetRange("Document Class", BETFNPurchaseLineMatrix."Document Class"::Purchase);
        BETFNPurchaseLineMatrix.SetRange("Document Type", BETFNPurchaseLineMatrixSize."Document Type");
        BETFNPurchaseLineMatrix.SetRange("Document No.", BETFNPurchaseLineMatrixSize."Document No.");
        BETFNPurchaseLineMatrix.SetRange("Item No.", BETFNPurchaseLineMatrixSize."Item No.");
        BETFNPurchaseLineMatrix.SetRange("Size Run", BETFNPurchaseLineMatrixSize."Size Run");
        BETFNPurchaseLineMatrix.SetRange("Line Type", BETFNPurchaseLineMatrix."Line Type"::"Qty.");
        if BETFNPurchaseLineMatrix.FindLast() then
            LineNo := BETFNPurchaseLineMatrix."Entry No." + 100
        else
            LineNo := BETFNPurchaseLineMatrixSize."Entry No." + 100;

        BETFNPurchaseLineMatrix.SetRange(Colour, BETFNColoursAssigned."Colour Code");
        if BETFNPurchaseLineMatrix.FindSet() then
            Error(ColourExistsErr, BETFNColoursAssigned."Colour Code", BETFNColoursAssigned."Colour Description", BETFNPurchaseLineMatrix.TableCaption())
        else begin
            BETFNPurchaseLineMatrix.Init();
            BETFNPurchaseLineMatrix."Document Class" := BETFNPurchaseLineMatrix."Document Class"::Purchase;
            BETFNPurchaseLineMatrix."Document Type" := BETFNPurchaseLineMatrixSize."Document Type";
            BETFNPurchaseLineMatrix."Document No." := BETFNPurchaseLineMatrixSize."Document No.";
            BETFNPurchaseLineMatrix."Entry No." := LineNo;
            BETFNPurchaseLineMatrix."Item Category Code" := BETFNPurchaseLineMatrixSize."Item Category Code";
            BETFNPurchaseLineMatrix."Item No." := BETFNPurchaseLineMatrixSize."Item No.";
            BETFNPurchaseLineMatrix."Assigned Order Line No." := BETFNPurchaseLineMatrixSize."Assigned Order Line No.";
            BETFNPurchaseLineMatrix."Line Type" := BETFNPurchaseLineMatrix."Line Type"::"Qty.";
            BETFNPurchaseLineMatrix."Size Run" := BETFNPurchaseLineMatrixSize."Size Run";
            BETFNPurchaseLineMatrix."Size Line Line No." := BETFNPurchaseLineMatrixSize."Size Line Line No.";
            BETFNPurchaseLineMatrix."Buy-from Vendor No." := BETFNPurchaseLineMatrixSize."Buy-from Vendor No.";
            BETFNPurchaseLineMatrix."Vendor Item No." := BETFNPurchaseLineMatrixSize."Vendor Item No.";
            BETFNPurchaseLineMatrix."Vendor Item No. 50" := BETFNPurchaseLineMatrixSize."Vendor Item No. 50";
            BETFNPurchaseLineMatrix.Colour := ColourCode;
            BETFNPurchaseLineMatrix."Colour Description" := ColourDescription;
            BETFNPurchaseLineMatrix."Statistic Colour Code" := StatisticColour;
            BETFNPurchaseLineMatrix."Vendor Colour Code" := VendorColourCode;
            BETFNPurchaseLineMatrix."Vendor Colour Description" := VendorColourDescription;
            BETFNPurchaseLineMatrix."Lot Quantity" := 1;
            BETFNPurchaseLineMatrix.Insert();
        end;

        Vendor.Get(BETFNPurchaseLineMatrix."Buy-from Vendor No.");
        if Vendor."BET FN Purch Only Allowd Vrnts" then
            CheckItemVariant(BETFNPurchaseLineMatrix);
        //..BEDAV USC 06.11.15
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeMatrixOpenPrefacing(var PurchaseLine: Record "Purchase Line"; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeModifyPurchLineAtDisband(var PurchaseLine: Record "Purchase Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterTestCell(BETFNPurchaseLineMatrix: Record "BET FN Purchase Line Matrix"; BETFNPurchaseLineMatrix_Size: Record "BET FN Purchase Line Matrix"; Size: Code[10]; Quantity: Decimal)
    begin
    end;
}
