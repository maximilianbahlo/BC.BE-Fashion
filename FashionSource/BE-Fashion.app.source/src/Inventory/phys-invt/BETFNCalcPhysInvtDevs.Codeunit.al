/// <summary>
/// [phys-invt]
/// Modules: 
/// </summary>
codeunit 5079231 "BET FN Calc Phys Invt Devs"
{
    Access = Public;
    Permissions = tabledata "BET FN Temporary Phys Invt Dev" = r,
                      tabledata "Phys. Invt. Order Header" = r,
                      tabledata "Pstd. Phys. Invt. Order Hdr" = r;

    procedure GetLastPhysInventoryDate(var TempPhysInventoryDeviances_PTT: Record "BET FN Temporary Phys Invt Dev" temporary; var StartingDate_P: Date; var EndingDate_P: Date)
    var
        PhysInventoryOrderHeader_LT: Record "Phys. Invt. Order Header";
        PostPhysInvtOrderHeader1_LT: Record "Pstd. Phys. Invt. Order Hdr";
        PostPhysInvtOrderHeader_LT: Record "Pstd. Phys. Invt. Order Hdr";
    begin
        Clear(StartingDate_P);
        Clear(EndingDate_P);
        if TempPhysInventoryDeviances_PTT."Source Type" = TempPhysInventoryDeviances_PTT."Source Type"::"Phys. Invt. Order" then begin
            if not PhysInventoryOrderHeader_LT.Get(TempPhysInventoryDeviances_PTT."Source Doc. No") then
                Clear(PhysInventoryOrderHeader_LT);
            EndingDate_P := PhysInventoryOrderHeader_LT."Posting Date";
            PostPhysInvtOrderHeader_LT.Reset();
            PostPhysInvtOrderHeader_LT.SetCurrentKey("Location Code", "Posting Date");
            PostPhysInvtOrderHeader_LT.SetRange("Location Code", TempPhysInventoryDeviances_PTT."Location Code");
            PostPhysInvtOrderHeader_LT.SetFilter("Posting Date", '<%1', PhysInventoryOrderHeader_LT."Posting Date");
            if PostPhysInvtOrderHeader_LT.FindLast() then
                StartingDate_P := PostPhysInvtOrderHeader_LT."Posting Date";
        end else
            if TempPhysInventoryDeviances_PTT."Source Type" = TempPhysInventoryDeviances_PTT."Source Type"::"Post. Phys. Invt. Order" then begin
                PostPhysInvtOrderHeader_LT.Reset();
                if not PostPhysInvtOrderHeader1_LT.Get(TempPhysInventoryDeviances_PTT."Source Doc. No") then
                    Clear(PostPhysInvtOrderHeader1_LT);
                EndingDate_P := PostPhysInvtOrderHeader1_LT."Posting Date";
                PostPhysInvtOrderHeader_LT.SetCurrentKey("Location Code", "Posting Date");
                PostPhysInvtOrderHeader_LT.SetRange("Location Code", TempPhysInventoryDeviances_PTT."Location Code");
                PostPhysInvtOrderHeader_LT.SetFilter("Posting Date", '<%1', PostPhysInvtOrderHeader1_LT."Posting Date");
                if PostPhysInvtOrderHeader_LT.FindLast() then
                    StartingDate_P := PostPhysInvtOrderHeader_LT."Posting Date";
            end;
    end;

    procedure CalcFromTempInventoryDeviancePageFast(var TempPhysInventoryDeviances_PTT: Record "BET FN Temporary Phys Invt Dev" temporary; LocationFilter_P: Text; DateFilter_P: Text; SourceType_P: Option " ","Phys. Invt. Order","Post. Phys. Invt. Order"; StartingLevel_P: Integer; DocumentFilter_P: Text; var FilterTempPhysInventoryDeviances_PTT: Record "BET FN Temporary Phys Invt Dev" temporary)
    var
        PhysInventoryOrderHeader_LT: Record "Phys. Invt. Order Header";
        PostPhysInvtOrderHeader_LT: Record "Pstd. Phys. Invt. Order Hdr";
        EntryNo_L: Integer;
    begin
        // Fast ?
        TempPhysInventoryDeviances_PTT.Reset();
        TempPhysInventoryDeviances_PTT.DeleteAll();
        Clear(EntryNo_L);

        if (SourceType_P = SourceType_P::" ") or (SourceType_P = SourceType_P::"Phys. Invt. Order") then begin
            PhysInventoryOrderHeader_LT.Reset();
            if DateFilter_P <> '' then
                PhysInventoryOrderHeader_LT.SetFilter("Posting Date", DateFilter_P);
            if LocationFilter_P <> '' then
                PhysInventoryOrderHeader_LT.SetFilter("Location Code", LocationFilter_P);
            if DocumentFilter_P <> '' then
                PhysInventoryOrderHeader_LT.SetFilter("No.", DocumentFilter_P);
            if PhysInventoryOrderHeader_LT.FindSet() then
                repeat
                    TempPhysInventoryDeviances_PTT.CopyFilters(FilterTempPhysInventoryDeviances_PTT);
                    CalcAllPhysInventoryOrderDevianceFast(PhysInventoryOrderHeader_LT, TempPhysInventoryDeviances_PTT, StartingLevel_P, EntryNo_L);
                until PhysInventoryOrderHeader_LT.Next() = 0;
        end;

        if (SourceType_P = SourceType_P::" ") or (SourceType_P = SourceType_P::"Post. Phys. Invt. Order") then begin
            PostPhysInvtOrderHeader_LT.Reset();
            if DateFilter_P <> '' then
                PostPhysInvtOrderHeader_LT.SetFilter("Posting Date", DateFilter_P);
            if LocationFilter_P <> '' then
                PostPhysInvtOrderHeader_LT.SetFilter("Location Code", LocationFilter_P);
            if DocumentFilter_P <> '' then
                PostPhysInvtOrderHeader_LT.SetRange("No.", DocumentFilter_P);
            if PostPhysInvtOrderHeader_LT.FindSet() then
                repeat
                    TempPhysInventoryDeviances_PTT.CopyFilters(FilterTempPhysInventoryDeviances_PTT);
                    CalcAllPostPhysInventoryOrderDevianceFast(PostPhysInvtOrderHeader_LT, TempPhysInventoryDeviances_PTT, StartingLevel_P, EntryNo_L);
                until PostPhysInvtOrderHeader_LT.Next() = 0;
        end;

        TempPhysInventoryDeviances_PTT.Reset();
    end;

    procedure CalcAllPhysInventoryOrderDevianceFast(PhysInventoryOrderHeader_PT: Record "Phys. Invt. Order Header"; var TempPhysInventoryDeviances_PTT: Record "BET FN Temporary Phys Invt Dev" temporary; StartingLevel_P: Option " ",Division,"Main Waregroup","Item Category",Item,"Item Colour"; var EntryNo_P: Integer)
    var
        SavePhysInvDeviance_LT: Record "BET FN Temporary Phys Invt Dev";
        PhysInvDevianceLoop_LQ: Query "BET FN Phys Invt Deviance Loop";
        Once_L: Boolean;
        xDivision_L: Code[10];
        xItemCategory_L: Code[10];
        xMainWaregroup_L: Code[10];
        xItemNo_L: Code[20];
        xItemColour_L: Code[35];
        LastDiaUpdateTime_L: DateTime;
        Dia_L: Dialog;
        i: Integer;
        SumEntryNo_L: array[6] of Integer;
        CalculateDeviancesLbl: Label 'Calculate Deviances #1#', Comment = '%1';
        FormatTxt: Label '_/_', MaxLength = 10;
        QueryDataLbl: Label 'Query Data';
        Donut_L: Option "-","\","|","/";
    begin

        // Fast ?

        xDivision_L := FormatTxt;
        xMainWaregroup_L := FormatTxt;
        xItemCategory_L := FormatTxt;
        xItemNo_L := FormatTxt;
        xItemColour_L := '';

        PhysInvDevianceLoop_LQ.SetRange(DocumentNo_Filter, PhysInventoryOrderHeader_PT."No.");

        if TempPhysInventoryDeviances_PTT.GetFilter("Item Category Filter") <> '' then
            PhysInvDevianceLoop_LQ.SetFilter(ItemCategoryCode, TempPhysInventoryDeviances_PTT.GetFilter("Item Category Filter"));
        if TempPhysInventoryDeviances_PTT.GetFilter("Item No. Filter") <> '' then
            PhysInvDevianceLoop_LQ.SetFilter(ItemNo, TempPhysInventoryDeviances_PTT.GetFilter("Item No. Filter"));

        if TempPhysInventoryDeviances_PTT.GetFilter("Item No.2 Filter") <> '' then
            PhysInvDevianceLoop_LQ.SetFilter(ItemNo2_Filter, TempPhysInventoryDeviances_PTT.GetFilter("Item No.2 Filter"));

        LastDiaUpdateTime_L := CurrentDateTime();
        Dia_L.Open(CalculateDeviancesLbl);
        Dia_L.Update(1, QueryDataLbl);
        if PhysInvDevianceLoop_LQ.Open() then begin
            Once_L := true;

            Clear(SumEntryNo_L);

            while PhysInvDevianceLoop_LQ.Read() do begin

                // Lagerort
                if Once_L then begin
                    CreateLineFast(PhysInvDevianceLoop_LQ, TempPhysInventoryDeviances_PTT, EntryNo_P, 0, 0);
                    SumEntryNo_L[1] := EntryNo_P;
                    Once_L := not Once_L;
                end;

                // Abteilung
                if (xDivision_L <> PhysInvDevianceLoop_LQ.DivisionCode) and
                   (StartingLevel_P <= StartingLevel_P::Division) then begin
                    CreateLineFast(PhysInvDevianceLoop_LQ, TempPhysInventoryDeviances_PTT, EntryNo_P, SumEntryNo_L[1], 1);
                    SumEntryNo_L[2] := EntryNo_P;
                end else
                    if (StartingLevel_P > StartingLevel_P::Division) then
                        SumEntryNo_L[2] := SumEntryNo_L[1];

                // Hauptwarengruppe
                if (xMainWaregroup_L <> PhysInvDevianceLoop_LQ.MainWaregroupCode) and
                   (StartingLevel_P <= StartingLevel_P::"Main Waregroup") then begin
                    CreateLineFast(PhysInvDevianceLoop_LQ, TempPhysInventoryDeviances_PTT, EntryNo_P, SumEntryNo_L[2], 2);
                    SumEntryNo_L[3] := EntryNo_P;
                end else
                    if (StartingLevel_P > StartingLevel_P::"Main Waregroup") then
                        SumEntryNo_L[3] := SumEntryNo_L[2];

                // Artikelkategorie
                if (xItemCategory_L <> PhysInvDevianceLoop_LQ.ItemCategoryCode) and
                   (StartingLevel_P <= StartingLevel_P::"Item Category") then begin
                    CreateLineFast(PhysInvDevianceLoop_LQ, TempPhysInventoryDeviances_PTT, EntryNo_P, SumEntryNo_L[3], 3);
                    SumEntryNo_L[4] := EntryNo_P;
                end else
                    if (StartingLevel_P > StartingLevel_P::"Item Category") then
                        SumEntryNo_L[4] := SumEntryNo_L[3];

                // Artikel
                if (xItemNo_L <> PhysInvDevianceLoop_LQ.ItemNo) then begin
                    CreateLineFast(PhysInvDevianceLoop_LQ, TempPhysInventoryDeviances_PTT, EntryNo_P, SumEntryNo_L[4], 4);
                    SumEntryNo_L[5] := EntryNo_P;
                end;

                // Artikelfarbe
                if (xItemNo_L <> PhysInvDevianceLoop_LQ.ItemNo) or (xItemColour_L <> PhysInvDevianceLoop_LQ.Colour) then begin
                    CreateLineFast(PhysInvDevianceLoop_LQ, TempPhysInventoryDeviances_PTT, EntryNo_P, SumEntryNo_L[5], 5);
                    SumEntryNo_L[6] := EntryNo_P;
                end;

                // Artikelvariante
                CreateLineFast(PhysInvDevianceLoop_LQ, TempPhysInventoryDeviances_PTT, EntryNo_P, SumEntryNo_L[6], 6);

                // Zwischensummen aufdatieren
                SavePhysInvDeviance_LT := TempPhysInventoryDeviances_PTT;
                for i := 1 to 6 do
                    if (i = 1) or (i >= (StartingLevel_P + 1)) then begin
                        TempPhysInventoryDeviances_PTT.Get(SumEntryNo_L[i]);
                        TempPhysInventoryDeviances_PTT."Purchase Amount" += SavePhysInvDeviance_LT."Purchase Amount";
                        TempPhysInventoryDeviances_PTT."Sales Amount" += SavePhysInvDeviance_LT."Sales Amount";
                        TempPhysInventoryDeviances_PTT."Sales Amount Past" += SavePhysInvDeviance_LT."Sales Amount Past";
                        if TempPhysInventoryDeviances_PTT."Sales Amount Past" <> 0 then
                            TempPhysInventoryDeviances_PTT."Deviation Sales Amount" :=
                              (TempPhysInventoryDeviances_PTT."Sales Amount" /
                               TempPhysInventoryDeviances_PTT."Sales Amount Past") * 100;

                        TempPhysInventoryDeviances_PTT."Qty. Expected (Base)" += SavePhysInvDeviance_LT."Qty. Expected (Base)";
                        TempPhysInventoryDeviances_PTT."Qty. Recorded (Base)" += SavePhysInvDeviance_LT."Qty. Recorded (Base)";
                        TempPhysInventoryDeviances_PTT."Pos. Qty. (Base)" += SavePhysInvDeviance_LT."Pos. Qty. (Base)";
                        TempPhysInventoryDeviances_PTT."Neg. Qty. (Base)" += SavePhysInvDeviance_LT."Neg. Qty. (Base)";
                        TempPhysInventoryDeviances_PTT."Sales Quantity" += SavePhysInvDeviance_LT."Sales Quantity";
                        TempPhysInventoryDeviances_PTT.Deviance += SavePhysInvDeviance_LT.Deviance;
                        if not TempPhysInventoryDeviances_PTT."Has Difference" then
                            TempPhysInventoryDeviances_PTT."Has Difference" := SavePhysInvDeviance_LT."Has Difference";

                        TempPhysInventoryDeviances_PTT.Modify();
                    end;

                xItemCategory_L := PhysInvDevianceLoop_LQ.ItemCategoryCode;
                xItemNo_L := PhysInvDevianceLoop_LQ.ItemNo;
                xItemColour_L := PhysInvDevianceLoop_LQ.Colour;
                xMainWaregroup_L := PhysInvDevianceLoop_LQ.MainWaregroupCode;
                xDivision_L := PhysInvDevianceLoop_LQ.DivisionCode;

                if (CurrentDateTime() - LastDiaUpdateTime_L) > 150 then begin
                    if Donut_L < 3 then
                        Donut_L := Donut_L + 1
                    else
                        Donut_L := 0;
                    Dia_L.Update(1, Donut_L);
                    LastDiaUpdateTime_L := CurrentDateTime();
                end;

            end;
        end;
        Dia_L.Close();
    end;

    procedure CalcAllPostPhysInventoryOrderDevianceFast(PostPhysInvtOrderHeader_PT: Record "Pstd. Phys. Invt. Order Hdr"; var TempPhysInventoryDeviances_PTT: Record "BET FN Temporary Phys Invt Dev" temporary; StartingLevel_P: Option " ",Division,"Main Waregroup","Item Category",Item,"Item Colour"; var EntryNo_P: Integer)
    var
        SavePhysInvDeviance_LT: Record "BET FN Temporary Phys Invt Dev";
        PhysInvDevianceLoop_LQ: Query "BET FN Phys Post Invt Dev Loop";
        Once_L: Boolean;
        xDivision_L: Code[10];
        xItemCategory_L: Code[10];
        xMainWaregroup_L: Code[10];
        xItemNo_L: Code[20];
        xItemColour_L: Code[35];
        LastDiaUpdateTime_L: DateTime;
        Dia_L: Dialog;
        i: Integer;
        SumEntryNo_L: array[6] of Integer;
        CalculateDeviancesLbl: Label 'Calculate Deviances #1#', Comment = '%1';
        QueryDataLbl: Label 'Query Data';
        Donut_L: Option "-","\","|","/";
        NotEmptyLbl: Label '_/_', MaxLength = 35;
    begin

        // Fast ?

        xItemColour_L := NotEmptyLbl;
        xItemNo_L := CopyStr(NotEmptyLbl, 1, MaxStrLen(xItemNo_L));
        xItemCategory_L := CopyStr(NotEmptyLbl, 1, MaxStrLen(xItemCategory_L));
        xMainWaregroup_L := CopyStr(NotEmptyLbl, 1, MaxStrLen(xMainWaregroup_L));
        xDivision_L := CopyStr(NotEmptyLbl, 1, MaxStrLen(xDivision_L));

        PhysInvDevianceLoop_LQ.SetRange(DocumentNo, PostPhysInvtOrderHeader_PT."No.");

        if TempPhysInventoryDeviances_PTT.GetFilter("Item Category Filter") <> '' then
            PhysInvDevianceLoop_LQ.SetFilter(ItemCategoryCode, TempPhysInventoryDeviances_PTT.GetFilter("Item Category Filter"));
        if TempPhysInventoryDeviances_PTT.GetFilter("Item No. Filter") <> '' then
            PhysInvDevianceLoop_LQ.SetFilter(ItemNo, TempPhysInventoryDeviances_PTT.GetFilter("Item No. Filter"));

        LastDiaUpdateTime_L := CurrentDateTime();
        Dia_L.Open(CalculateDeviancesLbl);
        Dia_L.Update(1, QueryDataLbl);
        if PhysInvDevianceLoop_LQ.Open() then begin
            Once_L := true;

            Clear(SumEntryNo_L);

            while PhysInvDevianceLoop_LQ.Read() do begin

                // Lagerort
                if Once_L then begin
                    CreatePostLineFast(PhysInvDevianceLoop_LQ, TempPhysInventoryDeviances_PTT, EntryNo_P, 0, 0);
                    SumEntryNo_L[1] := EntryNo_P;
                    Once_L := not Once_L;
                end;

                if (xDivision_L <> PhysInvDevianceLoop_LQ.DivisionCode) and
                    (StartingLevel_P <= StartingLevel_P::Division) then begin
                    CreatePostLineFast(PhysInvDevianceLoop_LQ, TempPhysInventoryDeviances_PTT, EntryNo_P, SumEntryNo_L[1], 1);
                    SumEntryNo_L[2] := EntryNo_P;
                end else
                    if (StartingLevel_P > StartingLevel_P::Division) then
                        SumEntryNo_L[2] := SumEntryNo_L[1];

                if (xMainWaregroup_L <> PhysInvDevianceLoop_LQ.MainWaregroupCode) and
                    (StartingLevel_P <= StartingLevel_P::"Main Waregroup") then begin
                    CreatePostLineFast(PhysInvDevianceLoop_LQ, TempPhysInventoryDeviances_PTT, EntryNo_P, SumEntryNo_L[2], 2);
                    SumEntryNo_L[3] := EntryNo_P;
                end else
                    if (StartingLevel_P > StartingLevel_P::"Main Waregroup") then
                        SumEntryNo_L[3] := SumEntryNo_L[2];

                if (xItemCategory_L <> PhysInvDevianceLoop_LQ.ItemCategoryCode) and
                    (StartingLevel_P <= StartingLevel_P::"Item Category") then begin
                    CreatePostLineFast(PhysInvDevianceLoop_LQ, TempPhysInventoryDeviances_PTT, EntryNo_P, SumEntryNo_L[3], 3);
                    SumEntryNo_L[4] := EntryNo_P;
                end else
                    if (StartingLevel_P > StartingLevel_P::"Item Category") then
                        SumEntryNo_L[4] := SumEntryNo_L[3];

                if (xItemNo_L <> PhysInvDevianceLoop_LQ.ItemNo) then begin
                    CreatePostLineFast(PhysInvDevianceLoop_LQ, TempPhysInventoryDeviances_PTT, EntryNo_P, SumEntryNo_L[4], 4);
                    SumEntryNo_L[5] := EntryNo_P;
                end;

                if (xItemNo_L <> PhysInvDevianceLoop_LQ.ItemNo) or (xItemColour_L <> PhysInvDevianceLoop_LQ.Colour) then begin
                    CreatePostLineFast(PhysInvDevianceLoop_LQ, TempPhysInventoryDeviances_PTT, EntryNo_P, SumEntryNo_L[5], 5);
                    SumEntryNo_L[6] := EntryNo_P;
                end;

                CreatePostLineFast(PhysInvDevianceLoop_LQ, TempPhysInventoryDeviances_PTT, EntryNo_P, SumEntryNo_L[6], 6);

                // Zwischensummen aufdatieren
                SavePhysInvDeviance_LT := TempPhysInventoryDeviances_PTT;
                for i := 1 to 6 do
                    if (i = 1) or (i >= (StartingLevel_P + 1)) then begin
                        TempPhysInventoryDeviances_PTT.Get(SumEntryNo_L[i]);
                        TempPhysInventoryDeviances_PTT."Purchase Amount" += SavePhysInvDeviance_LT."Purchase Amount";
                        TempPhysInventoryDeviances_PTT."Sales Amount" += SavePhysInvDeviance_LT."Sales Amount";
                        TempPhysInventoryDeviances_PTT."Sales Amount Past" += SavePhysInvDeviance_LT."Sales Amount Past";
                        if TempPhysInventoryDeviances_PTT."Sales Amount Past" <> 0 then
                            TempPhysInventoryDeviances_PTT."Deviation Sales Amount" :=
                              (TempPhysInventoryDeviances_PTT."Sales Amount" /
                               TempPhysInventoryDeviances_PTT."Sales Amount Past") * 100;

                        TempPhysInventoryDeviances_PTT."Qty. Expected (Base)" += SavePhysInvDeviance_LT."Qty. Expected (Base)";
                        TempPhysInventoryDeviances_PTT."Qty. Recorded (Base)" += SavePhysInvDeviance_LT."Qty. Recorded (Base)";
                        TempPhysInventoryDeviances_PTT."Pos. Qty. (Base)" += SavePhysInvDeviance_LT."Pos. Qty. (Base)";
                        TempPhysInventoryDeviances_PTT."Neg. Qty. (Base)" += SavePhysInvDeviance_LT."Neg. Qty. (Base)";
                        TempPhysInventoryDeviances_PTT."Sales Quantity" += SavePhysInvDeviance_LT."Sales Quantity";
                        TempPhysInventoryDeviances_PTT.Deviance += SavePhysInvDeviance_LT.Deviance;
                        if not TempPhysInventoryDeviances_PTT."Has Difference" then
                            TempPhysInventoryDeviances_PTT."Has Difference" := SavePhysInvDeviance_LT."Has Difference";

                        TempPhysInventoryDeviances_PTT.Modify();
                    end;

                xItemCategory_L := PhysInvDevianceLoop_LQ.ItemCategoryCode;
                xItemNo_L := PhysInvDevianceLoop_LQ.ItemNo;
                xItemColour_L := PhysInvDevianceLoop_LQ.Colour;
                xMainWaregroup_L := PhysInvDevianceLoop_LQ.MainWaregroupCode;
                xDivision_L := PhysInvDevianceLoop_LQ.DivisionCode;

                if (CurrentDateTime() - LastDiaUpdateTime_L) > 150 then begin
                    if Donut_L < 3 then
                        Donut_L := Donut_L + 1
                    else
                        Donut_L := 0;
                    Dia_L.Update(1, Donut_L);
                    LastDiaUpdateTime_L := CurrentDateTime();
                end;

            end;
        end;
        Dia_L.Close();
    end;

    procedure CreateLineFast(var PhysInvDevianceLoop_PQ: Query "BET FN Phys Invt Deviance Loop"; var TempPhysInventoryDeviances_PTT: Record "BET FN Temporary Phys Invt Dev" temporary; var EntryNo_P: Integer; ApplyToEntryNo_P: Integer; StartingLevel_P: Option " ",Division,"Main Waregroup","Item Category",Item,"Item Colour")
    begin
        // Fast ?
        TempPhysInventoryDeviances_PTT.InitNextRecord(TempPhysInventoryDeviances_PTT, EntryNo_P, ApplyToEntryNo_P);
        TempPhysInventoryDeviances_PTT."Source Type" := TempPhysInventoryDeviances_PTT."Source Type"::"Phys. Invt. Order";
        TempPhysInventoryDeviances_PTT."Location Code" := PhysInvDevianceLoop_PQ.LocationCode;
        TempPhysInventoryDeviances_PTT."Source Doc. No" := PhysInvDevianceLoop_PQ.DocumentNo;
        TempPhysInventoryDeviances_PTT."Item Category Code" := PhysInvDevianceLoop_PQ.ItemCategoryCode;
        TempPhysInventoryDeviances_PTT."Item No." := PhysInvDevianceLoop_PQ.ItemNo;
        TempPhysInventoryDeviances_PTT.Colour := PhysInvDevianceLoop_PQ.Colour;
        TempPhysInventoryDeviances_PTT."Variant Code" := PhysInvDevianceLoop_PQ.VariantCode;
        TempPhysInventoryDeviances_PTT."Size Run Code" := PhysInvDevianceLoop_PQ.SizeRun;
        TempPhysInventoryDeviances_PTT."Size Run" := PhysInvDevianceLoop_PQ.Size;

        case StartingLevel_P of
            StartingLevel_P::" ":
                begin
                    TempPhysInventoryDeviances_PTT.Level := TempPhysInventoryDeviances_PTT.Level::Document;
                    TempPhysInventoryDeviances_PTT.Description :=
                      PhysInvDevianceLoop_PQ.LocationCode + ' ' +
                      PhysInvDevianceLoop_PQ.LocationName;
                end;
            StartingLevel_P::Division:
                begin
                    TempPhysInventoryDeviances_PTT.Level := TempPhysInventoryDeviances_PTT.Level::Division;
                    TempPhysInventoryDeviances_PTT.Description :=
                      PhysInvDevianceLoop_PQ.DivisionCode + ' ' +
                      PhysInvDevianceLoop_PQ.DivisionDescription;
                end;
            StartingLevel_P::"Main Waregroup":
                begin
                    TempPhysInventoryDeviances_PTT.Level := TempPhysInventoryDeviances_PTT.Level::"Main Waregroup";
                    TempPhysInventoryDeviances_PTT.Description :=
                      PhysInvDevianceLoop_PQ.MainWaregroupCode + ' ' +
                      PhysInvDevianceLoop_PQ.MainWGDescription;
                end;
            StartingLevel_P::"Item Category":
                begin
                    TempPhysInventoryDeviances_PTT.Level := TempPhysInventoryDeviances_PTT.Level::"Item Category";
                    TempPhysInventoryDeviances_PTT.Description :=
                      PhysInvDevianceLoop_PQ.ItemCategoryCode + ' ' +
                      PhysInvDevianceLoop_PQ.ItemCatDescription;
                    TempPhysInventoryDeviances_PTT.SetRange("Item Category Filter", PhysInvDevianceLoop_PQ.ItemCategoryCode);
                end;
            StartingLevel_P::Item:
                begin
                    TempPhysInventoryDeviances_PTT.Level := TempPhysInventoryDeviances_PTT.Level::Item;
                    TempPhysInventoryDeviances_PTT.Description :=
                      PhysInvDevianceLoop_PQ.ItemNo + ' ' +
                      PhysInvDevianceLoop_PQ.Description;
                    TempPhysInventoryDeviances_PTT.SetRange("Item No. Filter", PhysInvDevianceLoop_PQ.ItemNo);
                end;
            StartingLevel_P::"Item Colour":
                begin
                    TempPhysInventoryDeviances_PTT.Level := TempPhysInventoryDeviances_PTT.Level::"Item Colour";
                    TempPhysInventoryDeviances_PTT.Description :=
                      PhysInvDevianceLoop_PQ.ItemNo + ' ' +
                      PhysInvDevianceLoop_PQ.Colour + ' - ' +
                      PhysInvDevianceLoop_PQ.ColourDescription;
                    TempPhysInventoryDeviances_PTT.SetRange("Colour Filter", PhysInvDevianceLoop_PQ.Colour);
                end;
            else begin
                TempPhysInventoryDeviances_PTT.Level := TempPhysInventoryDeviances_PTT.Level::"Item Variant";
                TempPhysInventoryDeviances_PTT.Description :=
                  PhysInvDevianceLoop_PQ.ItemNo + ' ' +
                  PhysInvDevianceLoop_PQ.Colour + ' - ' +
                  PhysInvDevianceLoop_PQ.SizeRun + ' ' +
                  PhysInvDevianceLoop_PQ.Size;

                CalcDevianceFast(PhysInvDevianceLoop_PQ, TempPhysInventoryDeviances_PTT);
                CalcDevianceAmountsFast(PhysInvDevianceLoop_PQ, TempPhysInventoryDeviances_PTT);
            end
        end;

        TempPhysInventoryDeviances_PTT.Modify();
    end;

    procedure CreatePostLineFast(var PhysInvDevianceLoop_PQ: Query "BET FN Phys Post Invt Dev Loop"; var TempPhysInventoryDeviances_PTT: Record "BET FN Temporary Phys Invt Dev" temporary; var EntryNo_P: Integer; ApplyToEntryNo_P: Integer; StartingLevel_P: Option " ",Division,"Main Waregroup","Item Category",Item,"Item Colour")
    begin
        TempPhysInventoryDeviances_PTT.InitNextRecord(TempPhysInventoryDeviances_PTT, EntryNo_P, ApplyToEntryNo_P);

        TempPhysInventoryDeviances_PTT."Location Code" := PhysInvDevianceLoop_PQ.LocationCode;
        TempPhysInventoryDeviances_PTT."Source Type" := TempPhysInventoryDeviances_PTT."Source Type"::"Post. Phys. Invt. Order";
        TempPhysInventoryDeviances_PTT."Source Doc. No" := PhysInvDevianceLoop_PQ.DocumentNo;
        TempPhysInventoryDeviances_PTT.Level := TempPhysInventoryDeviances_PTT.Level::Document;
        TempPhysInventoryDeviances_PTT."Item Category Code" := PhysInvDevianceLoop_PQ.ItemCategoryCode;
        TempPhysInventoryDeviances_PTT."Item No." := PhysInvDevianceLoop_PQ.ItemNo;
        TempPhysInventoryDeviances_PTT.Colour := PhysInvDevianceLoop_PQ.Colour;
        TempPhysInventoryDeviances_PTT."Variant Code" := PhysInvDevianceLoop_PQ.VariantCode;
        TempPhysInventoryDeviances_PTT."Size Run Code" := PhysInvDevianceLoop_PQ.SizeRun;
        TempPhysInventoryDeviances_PTT."Size Run" := PhysInvDevianceLoop_PQ.Size;
        TempPhysInventoryDeviances_PTT.Description := PhysInvDevianceLoop_PQ.LocationCode + ' ' +
                                                               PhysInvDevianceLoop_PQ.LocationName;

        case StartingLevel_P of
            StartingLevel_P::" ":
                begin
                    TempPhysInventoryDeviances_PTT.Level := TempPhysInventoryDeviances_PTT.Level::Document;
                    TempPhysInventoryDeviances_PTT.Description :=
                      PhysInvDevianceLoop_PQ.LocationCode + ' ' +
                      PhysInvDevianceLoop_PQ.LocationName;
                end;
            StartingLevel_P::Division:
                begin
                    TempPhysInventoryDeviances_PTT.Level := TempPhysInventoryDeviances_PTT.Level::Division;
                    TempPhysInventoryDeviances_PTT.Description :=
                      PhysInvDevianceLoop_PQ.DivisionCode + ' ' +
                      PhysInvDevianceLoop_PQ.DivisionDescription;
                end;
            StartingLevel_P::"Main Waregroup":
                begin
                    TempPhysInventoryDeviances_PTT.Level := TempPhysInventoryDeviances_PTT.Level::"Main Waregroup";
                    TempPhysInventoryDeviances_PTT.Description :=
                      PhysInvDevianceLoop_PQ.MainWaregroupCode + ' ' +
                      PhysInvDevianceLoop_PQ.MainWGDescription;
                end;
            StartingLevel_P::"Item Category":
                begin
                    TempPhysInventoryDeviances_PTT.Level := TempPhysInventoryDeviances_PTT.Level::"Item Category";
                    TempPhysInventoryDeviances_PTT.Description :=
                      PhysInvDevianceLoop_PQ.ItemCategoryCode + ' ' +
                      PhysInvDevianceLoop_PQ.ItemCatDescription;
                    TempPhysInventoryDeviances_PTT.SetRange("Item Category Filter", PhysInvDevianceLoop_PQ.ItemCategoryCode);
                end;
            StartingLevel_P::Item:
                begin
                    TempPhysInventoryDeviances_PTT.Level := TempPhysInventoryDeviances_PTT.Level::Item;
                    TempPhysInventoryDeviances_PTT.Description :=
                      PhysInvDevianceLoop_PQ.ItemNo + ' ' +
                      PhysInvDevianceLoop_PQ.Description;
                    TempPhysInventoryDeviances_PTT.SetRange("Item No. Filter", PhysInvDevianceLoop_PQ.ItemNo);
                end;
            StartingLevel_P::"Item Colour":
                begin
                    TempPhysInventoryDeviances_PTT.Level := TempPhysInventoryDeviances_PTT.Level::"Item Colour";
                    TempPhysInventoryDeviances_PTT.Description :=
                      PhysInvDevianceLoop_PQ.ItemNo + ' ' +
                      PhysInvDevianceLoop_PQ.Description + ' ' +
                      PhysInvDevianceLoop_PQ.ColourDescription;
                    TempPhysInventoryDeviances_PTT.SetRange("Colour Filter", PhysInvDevianceLoop_PQ.Colour);
                end;
            else begin
                TempPhysInventoryDeviances_PTT.Level := TempPhysInventoryDeviances_PTT.Level::"Item Variant";
                TempPhysInventoryDeviances_PTT.Description :=
                  PhysInvDevianceLoop_PQ.ItemNo + ' ' +
                  PhysInvDevianceLoop_PQ.Description + ' ' +
                  PhysInvDevianceLoop_PQ.ColourDescription + ' ' +
                  PhysInvDevianceLoop_PQ.SizeRun + ' ' +
                  PhysInvDevianceLoop_PQ.Size;
                CalcDeviancePostFast(PhysInvDevianceLoop_PQ, TempPhysInventoryDeviances_PTT);
                CalcDevianceAmountsPostFast(PhysInvDevianceLoop_PQ, TempPhysInventoryDeviances_PTT);
            end
        end;

        TempPhysInventoryDeviances_PTT.Modify();
    end;

    procedure CalcDevianceFast(var PhysInvDevianceLoop_PQ: Query "BET FN Phys Invt Deviance Loop"; var TempPhysInventoryDeviances_PTT: Record "BET FN Temporary Phys Invt Dev" temporary)
    begin
        // Fast ?
        TempPhysInventoryDeviances_PTT."Qty. Expected (Base)" := PhysInvDevianceLoop_PQ.QtyExpectedBase_Sum;
        TempPhysInventoryDeviances_PTT."Qty. Recorded (Base)" := PhysInvDevianceLoop_PQ.QtyRecordedBase_Sum;
        TempPhysInventoryDeviances_PTT."Pos. Qty. (Base)" := PhysInvDevianceLoop_PQ.PosQtyBase_Sum;
        TempPhysInventoryDeviances_PTT."Neg. Qty. (Base)" := PhysInvDevianceLoop_PQ.NegQtyBase_Sum;

        TempPhysInventoryDeviances_PTT.Deviance := TempPhysInventoryDeviances_PTT."Qty. Recorded (Base)" -
                                                   TempPhysInventoryDeviances_PTT."Qty. Expected (Base)";

        TempPhysInventoryDeviances_PTT."Has Difference" := TempPhysInventoryDeviances_PTT.Deviance <> 0;
    end;

    procedure CalcDeviancePostFast(var PhysInvDevianceLoop_PQ: Query "BET FN Phys Post Invt Dev Loop"; var TempPhysInventoryDeviances_PTT: Record "BET FN Temporary Phys Invt Dev" temporary)
    var
        Difference_L: Decimal;
    begin
        // Fast ?
        TempPhysInventoryDeviances_PTT."Qty. Expected (Base)" := PhysInvDevianceLoop_PQ.QtyExpectedBase_Sum;
        TempPhysInventoryDeviances_PTT."Qty. Recorded (Base)" := PhysInvDevianceLoop_PQ.QtyRecordedBase_Sum;

        Difference_L := TempPhysInventoryDeviances_PTT."Qty. Recorded (Base)" - TempPhysInventoryDeviances_PTT."Qty. Expected (Base)";

        if Difference_L > 0 then
            TempPhysInventoryDeviances_PTT."Pos. Qty. (Base)" := Difference_L
        else
            TempPhysInventoryDeviances_PTT."Neg. Qty. (Base)" := -Difference_L;

        TempPhysInventoryDeviances_PTT.Deviance := TempPhysInventoryDeviances_PTT."Qty. Recorded (Base)" -
                                                   TempPhysInventoryDeviances_PTT."Qty. Expected (Base)";

        TempPhysInventoryDeviances_PTT."Has Difference" := (TempPhysInventoryDeviances_PTT."Pos. Qty. (Base)" <> 0) or
                                                           (TempPhysInventoryDeviances_PTT."Neg. Qty. (Base)" <> 0);
    end;

    procedure CalcDevianceAmountsFast(var PhysInvDevianceLoop_PQ: Query "BET FN Phys Invt Deviance Loop"; var TempPhysInventoryDeviances_PTT: Record "BET FN Temporary Phys Invt Dev" temporary)
    var
        Quantity_L: Decimal;
    begin
        // Fast ?
        Quantity_L := PhysInvDevianceLoop_PQ.QtyRecordedBase_Sum - PhysInvDevianceLoop_PQ.QtyExpectedBase_Sum;
        TempPhysInventoryDeviances_PTT."Sales Amount" := Quantity_L * PhysInvDevianceLoop_PQ.GrossSalesPriceLCY;
        TempPhysInventoryDeviances_PTT."Purchase Amount" := Quantity_L * PhysInvDevianceLoop_PQ.UnitCost;
    end;

    procedure CalcDevianceAmountsPostFast(var PhysInvDevianceLoop_PQ: Query "BET FN Phys Post Invt Dev Loop"; var TempPhysInventoryDeviances_PTT: Record "BET FN Temporary Phys Invt Dev" temporary)
    var
        Quantity_L: Decimal;
    begin
        // Fast ?
        Quantity_L := PhysInvDevianceLoop_PQ.QtyRecordedBase_Sum - PhysInvDevianceLoop_PQ.QtyExpectedBase_Sum;
        TempPhysInventoryDeviances_PTT."Sales Amount" := Quantity_L * PhysInvDevianceLoop_PQ.GrossSalesPriceLCY;
        TempPhysInventoryDeviances_PTT."Purchase Amount" := Quantity_L * PhysInvDevianceLoop_PQ.UnitCost;
    end;
}

