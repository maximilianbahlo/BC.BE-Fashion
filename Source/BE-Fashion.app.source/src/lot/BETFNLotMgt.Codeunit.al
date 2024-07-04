/// <summary>
/// [lot]
/// Modules: 
/// </summary>
codeunit 5079210 "BET FN Lot Mgt"
{


    procedure DisbandLotLine(var LotLine_PT: Record "BET FN Lot Line"; var LotSizeLine_PT: Record "BET FN Lot Line"; FieldNo_P: Integer)
    var
        RecRefColour_LTR: RecordRef;
        RecRefSize_LTR: RecordRef;
        ItemVariantCode_L: Code[10];
        DecBuffer_L: Decimal;
    begin
        RecRefSize_LTR.GetTable(LotSizeLine_PT);
        RecRefColour_LTR.GetTable(LotLine_PT);
        ItemVariantCode_L := GetItemVariant(LotLine_PT."Item No.", LotLine_PT.Colour, LotLine_PT."Size Run", Format(RecRefSize_LTR.Field(FieldNo_P)));
        if not Evaluate(DecBuffer_L, Format(RecRefColour_LTR.Field(FieldNo_P))) then
            DecBuffer_L := 0;
        CreateLotDetailLine(LotLine_PT."Item No.", LotLine_PT."Lot Code", ItemVariantCode_L, DecBuffer_L);
        RecRefColour_LTR.SetTable(LotLine_PT);
        LotLine_PT."Total Quantity (Colour,Base)" := GetTotalsLotColourLine(LotLine_PT."Item No.", LotLine_PT."Lot Code", LotLine_PT.Colour, LotLine_PT."Size Run");
    end;

    procedure CreateLotDetailLine(ItemNo_P: Code[20]; LotCode_P: Code[10]; ItemVariantCode_P: Code[10]; Quantity_P: Decimal)
    var
        LotDetailLine_LT: Record "BET FN Lot Detail Line";
        LotHeader_LT: Record "BET FN Lot Header";
    begin
        if Quantity_P = 0 then
            DeleteLotDetailLine(ItemNo_P, LotCode_P, ItemVariantCode_P);

        LotHeader_LT.Get(ItemNo_P, LotCode_P);
        if Quantity_P > 0 then
            if LotDetailLine_LT.Get(ItemNo_P, LotCode_P, ItemVariantCode_P) then
                ModifyLotDetailLine(ItemNo_P, LotCode_P, ItemVariantCode_P, Quantity_P)
            else
                InsertLotDetailLine(ItemNo_P, LotCode_P, ItemVariantCode_P, Quantity_P, '');
        UpdateLotHeader(LotHeader_LT);
    end;

    procedure InsertLotDetailLine(ItemNo_P: Code[20]; LotCode_P: Code[10]; ItemVariantCode_P: Code[10]; Quantity_P: Decimal; LotVariantCode_P: Code[10])
    var
        LotDetailLine2_LT: Record "BET FN Lot Detail Line";
        LotDetailLine_LT: Record "BET FN Lot Detail Line";
    begin
        LotDetailLine_LT.Init();
        LotDetailLine_LT."Item No." := ItemNo_P;
        LotDetailLine_LT."Lot Code" := LotCode_P;
        LotDetailLine_LT.Validate("Variant Code", ItemVariantCode_P);

        LotDetailLine2_LT.Reset();
        LotDetailLine2_LT.SetRange("Item No.", ItemNo_P);
        LotDetailLine2_LT.SetRange("Lot Code", LotCode_P);
        LotDetailLine2_LT.SetRange(Colour, LotDetailLine_LT.Colour);
        if LotDetailLine2_LT.IsEmpty() then
            LotDetailLine_LT."Colour Counter" := 1;

        LotDetailLine_LT."Lot Variant Code" := LotVariantCode_P;

        LotDetailLine_LT.Quantity := Quantity_P;
        LotDetailLine_LT.Insert(true);
    end;

    procedure ModifyLotDetailLine(ItemNo_P: Code[20]; LotCode_P: Code[10]; VariantCode_P: Code[10]; Quantity_P: Decimal)
    var
        LotDetailLine_LT: Record "BET FN Lot Detail Line";
    begin
        if LotDetailLine_LT.Get(ItemNo_P, LotCode_P, VariantCode_P) then begin
            LotDetailLine_LT."Prev. Quantity" := LotDetailLine_LT.Quantity;
            LotDetailLine_LT.Quantity := Quantity_P;
            LotDetailLine_LT.Modify(true);
        end;
    end;

    procedure DeleteLotDetailLine(ItemNo_P: Code[20]; LotCode_P: Code[10]; VariantCode_P: Code[10])
    var
        LotDetailLine_LT: Record "BET FN Lot Detail Line";
    begin
        if LotDetailLine_LT.Get(ItemNo_P, LotCode_P, VariantCode_P) then
            LotDetailLine_LT.Delete(true);
    end;

    procedure GetItemVariant(ItemNo_P: Code[20]; Colour_P: Code[35]; SizeRun_P: Code[10]; Size_P: Code[10]): Code[10]
    var
        ItemVar_LT: Record "Item Variant";
    begin
        ItemVar_LT.Reset();
        ItemVar_LT.SetRange("Item No.", ItemNo_P);
        ItemVar_LT.SetRange("BET FN Colour", Colour_P);
        ItemVar_LT.SetRange("BET FN Size Run", SizeRun_P);
        ItemVar_LT.SetRange("BET FN Size", Size_P);
        if ItemVar_LT.FindFirst() then
            exit(ItemVar_LT.Code)
        else
            exit('');
    end;

    procedure CreateTempLotLines(ItemNo_P: Code[20]; LotCode_P: Code[10]; var LotLine_PT: Record "BET FN Lot Line"; SizeRun_P: Code[10]; var LotSizeLine_PT: Record "BET FN Lot Line"; AllColours_P: Boolean)
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        LotDetailLine_LT: Record "BET FN Lot Detail Line";
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        RecRefSize_LTR: RecordRef;
        NextLineNo_L: Integer;
        SizeLineNo_L: Integer;
    begin
        LotLine_PT.Reset();
        LotLine_PT.DeleteAll();
        NextLineNo_L := 0;

        // Größenzeile
        CreateLotSizeLine(ItemNo_P, LotCode_P, LotLine_PT, SizeRun_P, NextLineNo_L, SizeLineNo_L);
        LotSizeLine_PT := LotLine_PT;
        RecRefSize_LTR.GetTable(LotLine_PT);

        LotDetailLine_LT.Reset();
        LotDetailLine_LT.SetCurrentKey("Item No.", Colour, "Size Run", "Size Sequence");
        LotDetailLine_LT.SetRange("Item No.", ItemNo_P);
        LotDetailLine_LT.SetRange("Lot Code", LotCode_P);
        if LotDetailLine_LT.FindSet() then begin
            //BEDAV DAN 21.10.16..
            if AllColours_P then begin
                ColoursAssigned_LT.Reset();
                ColoursAssigned_LT.SetRange("Item No.", ItemNo_P);
                SizeRunsAssigned_LT.Reset();
                SizeRunsAssigned_LT.SetCurrentKey("Item No.", "Size Run Group Sequence");
                SizeRunsAssigned_LT.SetRange("Item No.", ItemNo_P);
                if ColoursAssigned_LT.FindSet() then
                    repeat
                        if SizeRunsAssigned_LT.FindSet() then
                            repeat
                                // Farbzeile
                                CreateLotColourLine(ItemNo_P, LotCode_P, LotLine_PT, NextLineNo_L, SizeLineNo_L, RecRefSize_LTR, ColoursAssigned_LT."Colour Code",
                                                    SizeRunsAssigned_LT."Size Run", '', 0);
                            until SizeRunsAssigned_LT.Next() = 0;
                    until ColoursAssigned_LT.Next() = 0;
            end;
            //..BEDAV DAN 21.10.16
            repeat
                CreateLotColourLine(ItemNo_P, LotCode_P, LotLine_PT, NextLineNo_L, SizeLineNo_L, RecRefSize_LTR, LotDetailLine_LT.Colour,
                                    LotDetailLine_LT."Size Run", LotDetailLine_LT.Size, LotDetailLine_LT.Quantity);
            until LotDetailLine_LT.Next() = 0;
        end else begin
            ColoursAssigned_LT.Reset();
            ColoursAssigned_LT.SetRange("Item No.", ItemNo_P);
            SizeRunsAssigned_LT.Reset();
            SizeRunsAssigned_LT.SetCurrentKey("Item No.", "Size Run Group Sequence");
            SizeRunsAssigned_LT.SetRange("Item No.", ItemNo_P);
            if ColoursAssigned_LT.FindSet() then
                repeat
                    if SizeRunsAssigned_LT.FindSet() then
                        repeat
                            // Farbzeile
                            CreateLotColourLine(ItemNo_P, LotCode_P, LotLine_PT, NextLineNo_L, SizeLineNo_L, RecRefSize_LTR, ColoursAssigned_LT."Colour Code",
                                                SizeRunsAssigned_LT."Size Run", '', 0);
                        until SizeRunsAssigned_LT.Next() = 0;
                until ColoursAssigned_LT.Next() = 0;
        end;
    end;

    procedure CreateLotSizeLine(ItemNo_P: Code[20]; LotCode_P: Code[10]; var LotLine_PT: Record "BET FN Lot Line"; SizeRun_P: Code[10]; var NextLineNo_P: Integer; var SizeLineNo_P: Integer)
    var
        SizesAssigned_LT: Record "BET FN Sizes Assigned";
        RecRef_LTR: RecordRef;
        FieldRef_LFR: FieldRef;
        FieldIndex_L: Integer;
    begin
        SizesAssigned_LT.Reset();
        SizesAssigned_LT.SetCurrentKey("Size Run", Sequence, Size);
        SizesAssigned_LT.SetRange("Size Run", SizeRun_P);
        if SizesAssigned_LT.FindSet() then begin
            LotLine_PT.Init();
            LotLine_PT."Item No." := ItemNo_P;
            LotLine_PT."Lot Code" := LotCode_P;
            NextLineNo_P += 100;
            LotLine_PT."Line No." := NextLineNo_P;
            LotLine_PT."Line Type" := LotLine_PT."Line Type"::Size;
            LotLine_PT."Size Run" := SizeRun_P;
            LotLine_PT."Size Line No." := LotLine_PT."Line No.";
            SizeLineNo_P := LotLine_PT."Size Line No.";
            LotLine_PT.Insert();

            RecRef_LTR.GetTable(LotLine_PT);
            FieldIndex_L := LotLine_PT.FieldNo("Field 1");
            repeat
                FieldRef_LFR := RecRef_LTR.Field(FieldIndex_L);
                FieldRef_LFR.Value(SizesAssigned_LT.Size);
                FieldIndex_L += 1;
            until (SizesAssigned_LT.Next() = 0) or (FieldIndex_L = LotLine_PT.FieldNo("Field 20"));
            RecRef_LTR.SetTable(LotLine_PT);
            LotLine_PT.Modify();
        end;
    end;

    local procedure CreateLotColourLine(ItemNo_P: Code[20]; LotCode_P: Code[10]; var LotLine_PT: Record "BET FN Lot Line"; var NextLineNo_P: Integer; SizeLineNo_P: Integer; var RecRefSize_PTR: RecordRef; Colour_P: Code[35]; SizeRun_P: Code[10]; Size_P: Code[10]; Quantity_P: Decimal)
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        RecRefColour_LTR: RecordRef;
        FieldRef_LFR: FieldRef;
        FieldIndex_L: Integer;
    begin
        LotLine_PT.Reset();
        LotLine_PT.SetRange("Item No.", ItemNo_P);
        LotLine_PT.SetRange("Lot Code", LotCode_P);
        LotLine_PT.SetRange("Line Type", LotLine_PT."Line Type"::Colour);
        LotLine_PT.SetRange(Colour, Colour_P);
        LotLine_PT.SetRange("Size Run", SizeRun_P);
        if not LotLine_PT.FindSet(true) then begin
            LotLine_PT.Reset();
            LotLine_PT.Init();
            LotLine_PT."Item No." := ItemNo_P;
            LotLine_PT."Lot Code" := LotCode_P;
            NextLineNo_P += 100;
            LotLine_PT."Line No." := NextLineNo_P;
            LotLine_PT."Line Type" := LotLine_PT."Line Type"::Colour;
            LotLine_PT.Colour := Colour_P;
            ColoursAssigned_LT.Get(ItemNo_P, Colour_P);
            LotLine_PT.Text := CopyStr(ColoursAssigned_LT."Colour Description", 1, 50);
            LotLine_PT."Size Run" := SizeRun_P;
            LotLine_PT."Size Line No." := SizeLineNo_P;
            LotLine_PT.Insert();
        end;

        if (Size_P <> '') and (Quantity_P <> 0) then begin
            RecRefColour_LTR.GetTable(LotLine_PT);
            for FieldIndex_L := LotLine_PT.FieldNo("Field 1") to LotLine_PT.FieldNo("Field 20") do
                if Format(RecRefSize_PTR.Field(FieldIndex_L)) <> '' then
                    if Format(RecRefSize_PTR.Field(FieldIndex_L)) = Size_P then begin
                        FieldRef_LFR := RecRefColour_LTR.Field(FieldIndex_L);
                        FieldRef_LFR.Value(Quantity_P);
                    end;
            RecRefColour_LTR.SetTable(LotLine_PT);
            LotLine_PT."Total Quantity (Colour,Base)" += Quantity_P;
            LotLine_PT.Modify();
        end;
    end;

    procedure CreateLot(Item_PT: Record Item)
    var
        LotHeader_LT: Record "BET FN Lot Header";
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        ConfirmManagement: Codeunit "Confirm Management";
        CreateNewLotForItemQst: Label 'Do you really want to create a new lot for item %1?', Comment = '%1';
        OneSizeRunMustBeAssignedErr: Label 'At least one size run must be assigned to item.';
    begin
        if not ConfirmManagement.GetResponse(StrSubstNo(CreateNewLotForItemQst, Item_PT."No."), false) then
            exit;

        SizeRunsAssigned_LT.Reset();
        SizeRunsAssigned_LT.SetRange("Item No.", Item_PT."No.");
        if not SizeRunsAssigned_LT.FindFirst() then
            Error(OneSizeRunMustBeAssignedErr);

        LotHeader_LT.Reset();
        CreateLotHeader(LotHeader_LT, Item_PT."No.", '', SizeRunsAssigned_LT."Size Run Group", SizeRunsAssigned_LT."Size Run");
        LotHeader_LT.SetRecFilter();
        Page.Run(Page::"BET FN Lot Card", LotHeader_LT);
    end;

    procedure CreateLotHeader(var LotHeader_PT: Record "BET FN Lot Header"; ItemNo_P: Code[20]; LotCode_P: Code[10]; SizeRunGroup_P: Code[10]; SizeRun_P: Code[10])
    begin
        LotHeader_PT.Init();
        LotHeader_PT."Item No." := ItemNo_P;
        LotHeader_PT."Lot Code" := LotCode_P;
        LotHeader_PT.Insert(true);

        if SizeRunGroup_P <> '' then
            LotHeader_PT."Size Run Group" := SizeRunGroup_P
        else
            LotHeader_PT."Size Run" := SizeRun_P;
        LotHeader_PT.Modify();
    end;

    procedure GetLotColoutText(ItemNo_P: Code[20]; LotCode_P: Code[10]) ColourText_R: Text
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        LotDetailLine_LT: Record "BET FN Lot Detail Line";
    begin
        Clear(ColourText_R);
        LotDetailLine_LT.Reset();
        LotDetailLine_LT.SetRange("Item No.", ItemNo_P);
        LotDetailLine_LT.SetRange("Lot Code", LotCode_P);
        LotDetailLine_LT.SetRange("Colour Counter", 1);
        if LotDetailLine_LT.FindSet() then begin
            repeat
                if ColoursAssigned_LT.Get(ItemNo_P, LotDetailLine_LT.Colour) then
                    ColourText_R += ColoursAssigned_LT."Colour Description" + '/';
            until LotDetailLine_LT.Next() = 0;
            if StrLen(ColourText_R) > 0 then
                ColourText_R := DelStr(ColourText_R, StrLen(ColourText_R), 1);
        end;
    end;

    local procedure UpdateLotHeader(var LotHeader_PT: Record "BET FN Lot Header")
    var
        LotDetailLine_LT: Record "BET FN Lot Detail Line";
    begin
        LotHeader_PT."Lot Description" := CopyStr(GetLotColoutText(LotHeader_PT."Item No.", LotHeader_PT."Lot Code"), 1, 50);

        LotDetailLine_LT.Reset();
        LotDetailLine_LT.SetRange("Item No.", LotHeader_PT."Item No.");
        LotDetailLine_LT.SetRange("Lot Code", LotHeader_PT."Lot Code");
        LotDetailLine_LT.SetRange("Colour Counter", 1);
        if LotDetailLine_LT.Count() <= 1 then
            LotHeader_PT."Lot Type" := LotHeader_PT."Lot Type"::"Single Colour"
        else
            LotHeader_PT."Lot Type" := LotHeader_PT."Lot Type"::"Multi Colour";

        LotHeader_PT.Modify();
        OnAfterUpdateLotHeader(LotHeader_PT);
    end;

    local procedure GetTotalsLotColourLine(ItemNo_P: Code[20]; LotCode_P: Code[10]; Colour_P: Code[35]; SizeRun_P: Code[10]): Decimal
    var
        LotDetailLine_LT: Record "BET FN Lot Detail Line";
    begin
        LotDetailLine_LT.Reset();
        LotDetailLine_LT.SetRange("Item No.", ItemNo_P);
        LotDetailLine_LT.SetRange("Lot Code", LotCode_P);
        LotDetailLine_LT.SetRange(Colour, Colour_P);
        LotDetailLine_LT.SetRange("Size Run", SizeRun_P);
        if not LotDetailLine_LT.IsEmpty() then
            LotDetailLine_LT.CalcSums(Quantity);
        exit(LotDetailLine_LT.Quantity);
    end;

    procedure DeleteLotFromSalesLine_FN(SalesLine_PT: Record "Sales Line")
    var
        SalesLine2_LT: Record "Sales Line";
        SalesLine_LT: Record "Sales Line";
        ConfirmManagement: Codeunit "Confirm Management";
        LotCodeToDelete_L: Code[10];
        DeleteAllSalesLinesQst: Label 'The Sales line contains a %1 ''%2''. Should all Sales Lines be deleted?', Comment = '%1 %2';
    begin
        // beterna SKe 10.09.2019
        // delete all sales lines with same lot code (ticket #470)
        if SalesLine_PT."BET FN Lot Code" = '' then
            exit;

        //if not HideValidationDialog then
        if not ConfirmManagement.GetResponse(StrSubstNo(DeleteAllSalesLinesQst, SalesLine_PT.FieldCaption("BET FN Lot Code"), SalesLine_PT."BET FN Lot Code"), false) then
            exit;

        LotCodeToDelete_L := SalesLine_PT."BET FN Lot Code";

        SalesLine_LT.Reset();
        SalesLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
        SalesLine_LT.SetRange("Document No.", SalesLine_PT."Document No.");
        SalesLine_LT.SetRange("Document Type", SalesLine_PT."Document Type");
        SalesLine_LT.SetRange(Type, SalesLine_PT.Type);
        SalesLine_LT.SetRange("No.", SalesLine_PT."No.");
        SalesLine_LT.SetRange("Location Code", SalesLine_PT."Location Code");
        SalesLine_LT.SetRange("BET FN Lot Code", LotCodeToDelete_L);
        if SalesLine_LT.FindSet(true) then
            repeat
                SalesLine2_LT.Get(SalesLine_LT."Document Type", SalesLine_LT."Document No.", SalesLine_LT."Line No.");
                SalesLine2_LT."BET FN Lot Code" := '';
                SalesLine2_LT.Delete(true);
            until SalesLine_LT.Next() = 0;
    end;

    procedure DeleteLotFromPurchaseLine_FN(PurchaseLine_PT: Record "Purchase Line")
    var
        PurchaseLine2_LT: Record "Purchase Line";
        PurchaseLine_LT: Record "Purchase Line";
        ConfirmManagement: Codeunit "Confirm Management";
        LotCodeToDelete_L: Code[10];
        DeleteAllPurchaseLinesQst: Label 'The Purchase line contains a %1 ''%2''. Should all Purchase Lines be deleted?', Comment = '%1 %2';
    begin
        // beterna SKe 20.01.2020
        // delete all purchase lines with same lot code (ticket #470)
        if PurchaseLine_PT."BET FN Lot Code" = '' then
            exit;

        //if not HideValidationDialog then
        if not ConfirmManagement.GetResponse(StrSubstNo(DeleteAllPurchaseLinesQst, PurchaseLine_PT.FieldCaption("BET FN Lot Code"), PurchaseLine_PT."BET FN Lot Code"), false) then
            exit;

        LotCodeToDelete_L := PurchaseLine_PT."BET FN Lot Code";

        PurchaseLine_LT.Reset();
        PurchaseLine_LT.SetCurrentKey("Document No.", "Line No.", "Document Type");
        PurchaseLine_LT.SetRange("Document No.", PurchaseLine_PT."Document No.");
        PurchaseLine_LT.SetRange("Document Type", PurchaseLine_PT."Document Type");
        PurchaseLine_LT.SetRange(Type, PurchaseLine_PT.Type);
        PurchaseLine_LT.SetRange("No.", PurchaseLine_PT."No.");
        PurchaseLine_LT.SetRange("Location Code", PurchaseLine_PT."Location Code");
        PurchaseLine_LT.SetRange("BET FN Lot Code", LotCodeToDelete_L);
        if PurchaseLine_LT.FindSet(true) then
            repeat
                PurchaseLine2_LT.Get(PurchaseLine_LT."Document Type", PurchaseLine_LT."Document No.", PurchaseLine_LT."Line No.");
                PurchaseLine2_LT."BET FN Lot Code" := '';
                PurchaseLine2_LT.Delete(true);
            until PurchaseLine_LT.Next() = 0;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterUpdateLotHeader(BETFNLotHeader: Record "BET FN Lot Header")
    begin
    end;

}

