namespace BeTerna.Fashion.Inventory.Lot;

using BeTerna.Fashion.Inventory.Lot;
using BeTerna.Fashion.Inventory.Lot.Document;
using Microsoft.Inventory.Item;
using Microsoft.Purchases.Document;
using Microsoft.Sales.Document;
using System.Utilities;

codeunit 5079210 "BET FN Lot Mgt"
{
    Access = Public;
    Permissions = tabledata "BET FN Colours Assigned" = r,
                      tabledata "BET FN Lot Detail Line" = rmid,
                      tabledata "BET FN Lot Header" = rim,
                      tabledata "BET FN Lot Line" = rmid,
                      tabledata "BET FN Size Runs Assigned" = r,
                      tabledata "BET FN Sizes Assigned" = r,
                      tabledata "Item Variant" = r,
                      tabledata "Purchase Line" = rd,
                      tabledata "Sales Line" = rd;

    procedure DisbandLotLine(var LotLine_PT: Record "BET FN Lot Line"; var LotSizeLine_PT: Record "BET FN Lot Line"; FieldNo_P: Integer)
    var
        ColourRecordRef: RecordRef;
        SizeRecordRef: RecordRef;
        ItemVariantCode: Code[10];
        DecimalBuffer: Decimal;
    begin
        SizeRecordRef.GetTable(LotSizeLine_PT);
        ColourRecordRef.GetTable(LotLine_PT);
        ItemVariantCode := GetItemVariant(LotLine_PT."Item No.", LotLine_PT.Colour, LotLine_PT."Size Run", Format(SizeRecordRef.Field(FieldNo_P)));
        if not Evaluate(DecimalBuffer, Format(ColourRecordRef.Field(FieldNo_P))) then
            DecimalBuffer := 0;
        CreateLotDetailLine(LotLine_PT."Item No.", LotLine_PT."Lot Code", ItemVariantCode, DecimalBuffer);
        ColourRecordRef.SetTable(LotLine_PT);
        LotLine_PT."Total Quantity (Colour,Base)" := GetTotalsLotColourLine(LotLine_PT."Item No.", LotLine_PT."Lot Code", LotLine_PT.Colour, LotLine_PT."Size Run");
    end;

    procedure CreateLotDetailLine(ItemNo_P: Code[20]; LotCode_P: Code[10]; ItemVariantCode_P: Code[10]; Quantity_P: Decimal)
    var
        BETFNLotDetailLine: Record "BET FN Lot Detail Line";
        BETFNLotHeader: Record "BET FN Lot Header";
    begin
        if Quantity_P = 0 then
            DeleteLotDetailLine(ItemNo_P, LotCode_P, ItemVariantCode_P);

        BETFNLotHeader.Get(ItemNo_P, LotCode_P);
        if Quantity_P > 0 then
            if BETFNLotDetailLine.Get(ItemNo_P, LotCode_P, ItemVariantCode_P) then
                ModifyLotDetailLine(ItemNo_P, LotCode_P, ItemVariantCode_P, Quantity_P)
            else
                InsertLotDetailLine(ItemNo_P, LotCode_P, ItemVariantCode_P, Quantity_P, '');
        UpdateLotHeader(BETFNLotHeader);
    end;

    procedure InsertLotDetailLine(ItemNo_P: Code[20]; LotCode_P: Code[10]; ItemVariantCode_P: Code[10]; Quantity_P: Decimal; LotVariantCode_P: Code[10])
    var
        BETFNLotDetailLine2: Record "BET FN Lot Detail Line";
        BETFNLotDetailLine: Record "BET FN Lot Detail Line";
    begin
        BETFNLotDetailLine.Init();
        BETFNLotDetailLine."Item No." := ItemNo_P;
        BETFNLotDetailLine."Lot Code" := LotCode_P;
        BETFNLotDetailLine.Validate("Variant Code", ItemVariantCode_P);

        BETFNLotDetailLine2.Reset();
        BETFNLotDetailLine2.SetRange("Item No.", ItemNo_P);
        BETFNLotDetailLine2.SetRange("Lot Code", LotCode_P);
        BETFNLotDetailLine2.SetRange(Colour, BETFNLotDetailLine.Colour);
        if BETFNLotDetailLine2.IsEmpty() then
            BETFNLotDetailLine."Colour Counter" := 1;

        BETFNLotDetailLine."Lot Variant Code" := LotVariantCode_P;

        BETFNLotDetailLine.Quantity := Quantity_P;
        BETFNLotDetailLine.Insert(true);
    end;

    procedure ModifyLotDetailLine(ItemNo_P: Code[20]; LotCode_P: Code[10]; VariantCode_P: Code[10]; Quantity_P: Decimal)
    var
        BETFNLotDetailLine: Record "BET FN Lot Detail Line";
    begin
        if BETFNLotDetailLine.Get(ItemNo_P, LotCode_P, VariantCode_P) then begin
            BETFNLotDetailLine."Prev. Quantity" := BETFNLotDetailLine.Quantity;
            BETFNLotDetailLine.Quantity := Quantity_P;
            BETFNLotDetailLine.Modify(true);
        end;
    end;

    procedure DeleteLotDetailLine(ItemNo_P: Code[20]; LotCode_P: Code[10]; VariantCode_P: Code[10])
    var
        BETFNLotDetailLine: Record "BET FN Lot Detail Line";
    begin
        if BETFNLotDetailLine.Get(ItemNo_P, LotCode_P, VariantCode_P) then
            BETFNLotDetailLine.Delete(true);
    end;

    procedure GetItemVariant(ItemNo_P: Code[20]; Colour_P: Code[35]; SizeRun_P: Code[10]; Size_P: Code[10]): Code[10]
    var
        ItemVariant: Record "Item Variant";
    begin
        ItemVariant.Reset();
        ItemVariant.SetRange("Item No.", ItemNo_P);
        ItemVariant.SetRange("BET FN Colour", Colour_P);
        ItemVariant.SetRange("BET FN Size Run", SizeRun_P);
        ItemVariant.SetRange("BET FN Size", Size_P);
        if ItemVariant.FindFirst() then
            exit(ItemVariant.Code)
        else
            exit('');
    end;

    procedure CreateTempLotLines(ItemNo_P: Code[20]; LotCode_P: Code[10]; var LotLine_PT: Record "BET FN Lot Line"; SizeRun_P: Code[10]; var LotSizeLine_PT: Record "BET FN Lot Line"; AllColours_P: Boolean)
    var
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        BETFNLotDetailLine: Record "BET FN Lot Detail Line";
        BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
        SizeRecordRef: RecordRef;
        NextLineNo: Integer;
        SizeLineNo: Integer;
    begin
        LotLine_PT.Reset();
        LotLine_PT.DeleteAll();
        NextLineNo := 0;

        // Größenzeile
        CreateLotSizeLine(ItemNo_P, LotCode_P, LotLine_PT, SizeRun_P, NextLineNo, SizeLineNo);
        LotSizeLine_PT := LotLine_PT;
        SizeRecordRef.GetTable(LotLine_PT);

        BETFNLotDetailLine.Reset();
        BETFNLotDetailLine.SetCurrentKey("Item No.", Colour, "Size Run", "Size Sequence");
        BETFNLotDetailLine.SetRange("Item No.", ItemNo_P);
        BETFNLotDetailLine.SetRange("Lot Code", LotCode_P);
        if BETFNLotDetailLine.FindSet() then begin
            if AllColours_P then begin
                BETFNColoursAssigned.Reset();
                BETFNColoursAssigned.SetRange("Item No.", ItemNo_P);
                BETFNSizeRunsAssigned.Reset();
                BETFNSizeRunsAssigned.SetCurrentKey("Item No.", "Size Run Group Sequence");
                BETFNSizeRunsAssigned.SetRange("Item No.", ItemNo_P);
                if BETFNColoursAssigned.FindSet() then
                    repeat
                        if BETFNSizeRunsAssigned.FindSet() then
                            repeat
                                // Farbzeile
                                CreateLotColourLine(ItemNo_P,
                                                    LotCode_P,
                                                    LotLine_PT,
                                                    NextLineNo,
                                                    SizeLineNo,
                                                    SizeRecordRef,
                                                    BETFNColoursAssigned."Colour Code",
                                                    BETFNSizeRunsAssigned."Size Run",
                                                    '',
                                                    0);
                            until BETFNSizeRunsAssigned.Next() = 0;
                    until BETFNColoursAssigned.Next() = 0;
            end;
            repeat
                CreateLotColourLine(ItemNo_P,
                                    LotCode_P,
                                    LotLine_PT,
                                    NextLineNo,
                                    SizeLineNo,
                                    SizeRecordRef,
                                    BETFNLotDetailLine.Colour,
                                    BETFNLotDetailLine."Size Run",
                                    BETFNLotDetailLine.Size,
                                    BETFNLotDetailLine.Quantity);
            until BETFNLotDetailLine.Next() = 0;
        end else begin
            BETFNColoursAssigned.Reset();
            BETFNColoursAssigned.SetRange("Item No.", ItemNo_P);
            BETFNSizeRunsAssigned.Reset();
            BETFNSizeRunsAssigned.SetCurrentKey("Item No.", "Size Run Group Sequence");
            BETFNSizeRunsAssigned.SetRange("Item No.", ItemNo_P);
            if BETFNColoursAssigned.FindSet() then
                repeat
                    if BETFNSizeRunsAssigned.FindSet() then
                        repeat
                            // Farbzeile
                            CreateLotColourLine(ItemNo_P,
                                                LotCode_P,
                                                LotLine_PT,
                                                NextLineNo,
                                                SizeLineNo,
                                                SizeRecordRef,
                                                BETFNColoursAssigned."Colour Code",
                                                BETFNSizeRunsAssigned."Size Run",
                                                '',
                                                0);
                        until BETFNSizeRunsAssigned.Next() = 0;
                until BETFNColoursAssigned.Next() = 0;
        end;
    end;

    procedure CreateLotSizeLine(ItemNo_P: Code[20]; LotCode_P: Code[10]; var LotLine_PT: Record "BET FN Lot Line"; SizeRun_P: Code[10]; var NextLineNo_P: Integer; var SizeLineNo_P: Integer)
    var
        BETFNSizesAssigned: Record "BET FN Sizes Assigned";
        LotLineRecordRef: RecordRef;
        LotLineFieldRef: FieldRef;
        FieldIndex: Integer;
    begin
        BETFNSizesAssigned.Reset();
        BETFNSizesAssigned.SetCurrentKey("Size Run", Sequence, Size);
        BETFNSizesAssigned.SetRange("Size Run", SizeRun_P);
        if BETFNSizesAssigned.FindSet() then begin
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

            LotLineRecordRef.GetTable(LotLine_PT);
            FieldIndex := LotLine_PT.FieldNo("Field 1");
            repeat
                LotLineFieldRef := LotLineRecordRef.Field(FieldIndex);
                LotLineFieldRef.Value(BETFNSizesAssigned.Size);
                FieldIndex += 1;
            until (BETFNSizesAssigned.Next() = 0) or (FieldIndex = LotLine_PT.FieldNo("Field 20"));
            LotLineRecordRef.SetTable(LotLine_PT);
            LotLine_PT.Modify();
        end;
    end;

    local procedure CreateLotColourLine(ItemNo_P: Code[20]; LotCode_P: Code[10]; var LotLine_PT: Record "BET FN Lot Line"; var NextLineNo_P: Integer; SizeLineNo_P: Integer; var RecRefSize_PTR: RecordRef; Colour_P: Code[35]; SizeRun_P: Code[10]; Size_P: Code[10]; Quantity_P: Decimal)
    var
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        LotLineRecordRef: RecordRef;
        LotLineFieldRef: FieldRef;
        FieldIndex: Integer;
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
            BETFNColoursAssigned.Get(ItemNo_P, Colour_P);
            LotLine_PT.Text := CopyStr(BETFNColoursAssigned."Colour Description", 1, 50);
            LotLine_PT."Size Run" := SizeRun_P;
            LotLine_PT."Size Line No." := SizeLineNo_P;
            LotLine_PT.Insert();
        end;

        if (Size_P <> '') and (Quantity_P <> 0) then begin
            LotLineRecordRef.GetTable(LotLine_PT);
            for FieldIndex := LotLine_PT.FieldNo("Field 1") to LotLine_PT.FieldNo("Field 20") do
                if Format(RecRefSize_PTR.Field(FieldIndex)) <> '' then
                    if Format(RecRefSize_PTR.Field(FieldIndex)) = Size_P then begin
                        LotLineFieldRef := LotLineRecordRef.Field(FieldIndex);
                        LotLineFieldRef.Value(Quantity_P);
                    end;
            LotLineRecordRef.SetTable(LotLine_PT);
            LotLine_PT."Total Quantity (Colour,Base)" += Quantity_P;
            LotLine_PT.Modify();
        end;
    end;

    procedure CreateLot(Item_PT: Record Item)
    var
        BETFNLotHeader: Record "BET FN Lot Header";
        BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
        ConfirmManagement: Codeunit "Confirm Management";
        DefaultLotHelper: Codeunit "Default Lot Helper";
        DefaultLotSelectItem: Codeunit "Default Lot Select Item";
        ItemLotList: Page "Item Lot List";
        Selection: Integer;
        IDefaultLotSelect: Interface "I Default Lot Select";
        ChooseOptionTxt: Label 'Default lots where found. How to create the item lot(s). Choose an option.';
        CreateNewLotForItemQst: Label 'Do you really want to create a new lot for item %1?', Comment = '%1';
        OneSizeRunMustBeAssignedErr: Label 'At least one size run must be assigned to item.';
        SelectLotTypeToCreateQst: Label 'Single Item Lot,From Default Lot';
    begin
        Selection := 1;  //Item Lot

        IDefaultLotSelect := DefaultLotSelectItem;
        if IDefaultLotSelect.CheckIfDefaultLotsExist(Item_PT) then
            Selection := StrMenu(SelectLotTypeToCreateQst, 1, ChooseOptionTxt)
        else
            if not ConfirmManagement.GetResponse(StrSubstNo(CreateNewLotForItemQst, Item_PT."No."), false) then
                exit;

        if Selection = 0 then
            exit;

        case Selection of
            1:
                begin
                    BETFNSizeRunsAssigned.Reset();
                    BETFNSizeRunsAssigned.SetRange("Item No.", Item_PT."No.");
                    if not BETFNSizeRunsAssigned.FindFirst() then
                        Error(OneSizeRunMustBeAssignedErr);

                    BETFNSizeRunsAssigned.CalcFields("Size Run Group");

                    BETFNLotHeader.Reset();
                    CreateLotHeader(BETFNLotHeader, Item_PT."No.", '', BETFNSizeRunsAssigned."Size Run Group", BETFNSizeRunsAssigned."Size Run");
                    BETFNLotHeader.SetRecFilter();
                    Page.Run(Page::"Item Lot Card", BETFNLotHeader)
                end;
            2:
                begin
                    DefaultLotHelper.CreateItemLotsFromDefaultLots(Item_PT);
                    BETFNLotHeader.Reset();
                    BETFNLotHeader.SetRange("Item No.", Item_PT."No.");
                    ItemLotList.SetTableView(BETFNLotHeader);
                    ItemLotList.Run();
                end;
        end;
    end;

    procedure CreateLotHeader(var LotHeader_PT: Record "BET FN Lot Header"; ItemNo_P: Code[20]; LotCode_P: Code[10]; SizeRunGroup_P: Code[10]; SizeRun_P: Code[10])
    begin
        LotHeader_PT.Init();
        LotHeader_PT."Item No." := ItemNo_P;
        LotHeader_PT."Lot Code" := LotCode_P;
        LotHeader_PT.Insert(true);

        if SizeRunGroup_P <> '' then begin
            LotHeader_PT."Size Run Group" := SizeRunGroup_P;
            LotHeader_PT."Size Run Type" := "Lot Size Run Type"::"Size Run Group";
            LotHeader_PT."Size Run Type Code" := SizeRunGroup_P;
        end else begin
            LotHeader_PT."Size Run" := SizeRun_P;
            LotHeader_PT."Size Run Type" := "Lot Size Run Type"::"Size Run";
            LotHeader_PT."Size Run Type Code" := SizeRun_P;
        end;
        LotHeader_PT.Modify();
    end;

    procedure GetLotColoutText(ItemNo_P: Code[20]; LotCode_P: Code[10]) ColourText_R: Text
    var
        BETFNColoursAssigned: Record "BET FN Colours Assigned";
        BETFNLotDetailLine: Record "BET FN Lot Detail Line";
    begin
        Clear(ColourText_R);
        BETFNLotDetailLine.Reset();
        BETFNLotDetailLine.SetRange("Item No.", ItemNo_P);
        BETFNLotDetailLine.SetRange("Lot Code", LotCode_P);
        BETFNLotDetailLine.SetRange("Colour Counter", 1);
        if BETFNLotDetailLine.FindSet() then begin
            repeat
                if BETFNColoursAssigned.Get(ItemNo_P, BETFNLotDetailLine.Colour) then
                    ColourText_R += BETFNColoursAssigned."Colour Description" + '/';
            until BETFNLotDetailLine.Next() = 0;
            if StrLen(ColourText_R) > 0 then
                ColourText_R := DelStr(ColourText_R, StrLen(ColourText_R), 1);
        end;
    end;

    local procedure UpdateLotHeader(var LotHeader_PT: Record "BET FN Lot Header")
    var
        BETFNLotDetailLine: Record "BET FN Lot Detail Line";
    begin
        LotHeader_PT."Lot Description" := CopyStr(GetLotColoutText(LotHeader_PT."Item No.", LotHeader_PT."Lot Code"), 1, 50);

        BETFNLotDetailLine.Reset();
        BETFNLotDetailLine.SetRange("Item No.", LotHeader_PT."Item No.");
        BETFNLotDetailLine.SetRange("Lot Code", LotHeader_PT."Lot Code");
        BETFNLotDetailLine.SetRange("Colour Counter", 1);
        if BETFNLotDetailLine.Count() <= 1 then
            LotHeader_PT."Lot Type" := LotHeader_PT."Lot Type"::"Single Colour"
        else
            LotHeader_PT."Lot Type" := LotHeader_PT."Lot Type"::"Multi Colour";

        LotHeader_PT.Modify();
        OnAfterUpdateLotHeader(LotHeader_PT);
    end;

    local procedure GetTotalsLotColourLine(ItemNo_P: Code[20]; LotCode_P: Code[10]; Colour_P: Code[35]; SizeRun_P: Code[10]): Decimal
    var
        BETFNLotDetailLine: Record "BET FN Lot Detail Line";
    begin
        BETFNLotDetailLine.Reset();
        BETFNLotDetailLine.SetRange("Item No.", ItemNo_P);
        BETFNLotDetailLine.SetRange("Lot Code", LotCode_P);
        BETFNLotDetailLine.SetRange(Colour, Colour_P);
        BETFNLotDetailLine.SetRange("Size Run", SizeRun_P);
        if not BETFNLotDetailLine.IsEmpty() then
            BETFNLotDetailLine.CalcSums(Quantity);
        exit(BETFNLotDetailLine.Quantity);
    end;

    procedure DeleteLotFromSalesLine_FN(SalesLine_PT: Record "Sales Line")
    var
        SalesLine2: Record "Sales Line";
        SalesLine: Record "Sales Line";
        ConfirmManagement: Codeunit "Confirm Management";
        LotCodeToDelete_L: Code[10];
        DeleteAllSalesLinesQst: Label 'The Sales line contains a %1 ''%2''. Should all Sales Lines be deleted?', Comment = '%1 %2';
    begin
        if SalesLine_PT."BET FN Lot Code" = '' then
            exit;

        if not ConfirmManagement.GetResponse(StrSubstNo(DeleteAllSalesLinesQst, SalesLine_PT.FieldCaption("BET FN Lot Code"), SalesLine_PT."BET FN Lot Code"), false) then
            exit;

        LotCodeToDelete_L := SalesLine_PT."BET FN Lot Code";

        SalesLine.Reset();
        SalesLine.SetCurrentKey("Document No.", "Line No.", "Document Type");
        SalesLine.SetRange("Document No.", SalesLine_PT."Document No.");
        SalesLine.SetRange("Document Type", SalesLine_PT."Document Type");
        SalesLine.SetRange(Type, SalesLine_PT.Type);
        SalesLine.SetRange("No.", SalesLine_PT."No.");
        SalesLine.SetRange("Location Code", SalesLine_PT."Location Code");
        SalesLine.SetRange("BET FN Lot Code", LotCodeToDelete_L);
        if SalesLine.FindSet(true) then
            repeat
                SalesLine2.Get(SalesLine."Document Type", SalesLine."Document No.", SalesLine."Line No.");
                SalesLine2."BET FN Lot Code" := '';
                SalesLine2.Delete(true);
            until SalesLine.Next() = 0;
    end;

    procedure DeleteLotFromPurchaseLine_FN(PurchaseLine_PT: Record "Purchase Line")
    var
        PurchaseLine2: Record "Purchase Line";
        PurchaseLine: Record "Purchase Line";
        ConfirmManagement: Codeunit "Confirm Management";
        LotCodeToDelete: Code[10];
        DeleteAllPurchaseLinesQst: Label 'The Purchase line contains a %1 ''%2''. Should all Purchase Lines be deleted?', Comment = '%1 %2';
    begin
        if PurchaseLine_PT."BET FN Lot Code" = '' then
            exit;

        if not ConfirmManagement.GetResponse(StrSubstNo(DeleteAllPurchaseLinesQst, PurchaseLine_PT.FieldCaption("BET FN Lot Code"), PurchaseLine_PT."BET FN Lot Code"), false) then
            exit;

        LotCodeToDelete := PurchaseLine_PT."BET FN Lot Code";

        PurchaseLine.Reset();
        PurchaseLine.SetCurrentKey("Document No.", "Line No.", "Document Type");
        PurchaseLine.SetRange("Document No.", PurchaseLine_PT."Document No.");
        PurchaseLine.SetRange("Document Type", PurchaseLine_PT."Document Type");
        PurchaseLine.SetRange(Type, PurchaseLine_PT.Type);
        PurchaseLine.SetRange("No.", PurchaseLine_PT."No.");
        PurchaseLine.SetRange("Location Code", PurchaseLine_PT."Location Code");
        PurchaseLine.SetRange("BET FN Lot Code", LotCodeToDelete);
        if PurchaseLine.FindSet(true) then
            repeat
                PurchaseLine2.Get(PurchaseLine."Document Type", PurchaseLine."Document No.", PurchaseLine."Line No.");
                PurchaseLine2."BET FN Lot Code" := '';
                PurchaseLine2.Delete(true);
            until PurchaseLine.Next() = 0;
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterUpdateLotHeader(BETFNLotHeader: Record "BET FN Lot Header")
    begin
    end;

}

