/// <summary>
/// [availability]
/// Modules: 
/// </summary>
codeunit 5079201 "BET FN Availability Calc Mgt"
{
    Access = Public;
    Permissions = tabledata "Assembly Header" = r,
                      tabledata "Assembly Line" = r,
                      tabledata "BET FN Advice Line" = r,
                      tabledata "BET FN Availability Date Buf" = rid,
                      tabledata "BET FN Availability Matrix Ln" = rmid,
                      tabledata "BET FN Colours Assigned" = rid,
                      tabledata "BET FN Fashion Setup" = r,
                      tabledata "BET FN Location Group" = r,
                      tabledata "BET FN Matrix Buffer" = r,
                      tabledata "BET FN Product Planning" = r,
                      tabledata "BET FN Season Colour" = r,
                      tabledata "BET FN Size Runs Assigned" = r,
                      tabledata "BET FN Sizes Assigned" = rid,
                      tabledata "BET FN Whole Sale Availability" = rid,
                      tabledata "BET FN Zone Group" = r,
                      tabledata "Item" = r,
                      tabledata "Item Ledger Entry" = r,
                      tabledata "Item Variant" = r,
                      tabledata "Location" = r,
                      tabledata "Posted Whse. Shipment Header" = ri,
                      tabledata "Posted Whse. Shipment Line" = r,
                      tabledata "Prod. Order Component" = r,
                      tabledata "Prod. Order Line" = r,
                      tabledata "Purch. Inv. Header" = ri,
                      tabledata "Purch. Inv. Line" = r,
                      tabledata "Purchase Header" = ri,
                      tabledata "Purchase Header Archive" = ri,
                      tabledata "Purchase Line" = r,
                      tabledata "Return Receipt Header" = r,
                      tabledata "Sales Cr.Memo Header" = ri,
                      tabledata "Sales Cr.Memo Line" = r,
                      tabledata "Sales Header" = ri,
                      tabledata "Sales Header Archive" = ri,
                      tabledata "Sales Invoice Header" = ri,
                      tabledata "Sales Invoice Line" = r,
                      tabledata "Sales Line" = rmd,
                      tabledata "Transfer Line" = r,
                      tabledata "Value Entry" = r,
                      tabledata "Warehouse Entry" = r,
                      tabledata "Warehouse Shipment Line" = r;

    trigger OnRun()
    var
        WholeSaleAvailDummy1_LT: Record "BET FN Whole Sale Availability";
        WholeSaleAvailDummy2_LT: Record "BET FN Whole Sale Availability";
    begin
        CreatePrecalculation(true, false, WholeSaleAvailDummy1_LT, WholeSaleAvailDummy2_LT);
    end;

    var
        IsAvailPerLatestShipDate_G: Boolean;
        ToSkipSkipCalculation_G: Boolean;
        DebugLevel_G: Integer;
        AvailabilityByPlanTxt: Label '(Avail. by Plan)';
        AvailableTxt: Label 'Available';
        MayBeShippedTxt: Label 'May be shipped';
        PlanTxt: Label 'Plan';
        SalesOrderTxt: Label 'Sales Order';
        SizesTxt: Label 'Sizes';
        ToShipFromPlanTxt: Label '(To ship from Plan)';

    procedure InitCalculation(SalesLine_PT: Record "Sales Line"; var AvailabilityMatrixLineTemp_PT: Record "BET FN Availability Matrix Ln"; IsEditable_P: Boolean; SizeCode_P: Code[10])
    var
        TempAvailDateBuffer_LTT: Record "BET FN Availability Date Buf" temporary;
        TempSizeBuffer_LTT: Record "BET FN Sizes Assigned" temporary;
        BETFNICDropShippingMgt: Codeunit "BET FN IC Drop Shipping Mgt.";
        IsHandled: Boolean;
        EmptyCodeArray_L: array[40] of Code[10];
        SizeArray_L: array[40] of Code[10];
        PlanCode_L: Code[20];
        FromDate_L: Date;
        FullAvailDate_L: Date;
        NextWeek_L: Date;
        ToDate_L: Date;
        Index_L: Integer;
        NextLineNo_L: Integer;
        NotAbleToShipTxt: Label 'Not able to ship';
        CompanyName_L: Text[30];
    begin
        OnBeforeInitCalculation(SalesLine_PT, AvailabilityMatrixLineTemp_PT, IsEditable_P, SizeCode_P, CompanyName_L, IsHandled);
        if IsHandled then
            exit;

        BETFNICDropShippingMgt.SetCompanyNameForAvailCalc(SalesLine_PT, CompanyName_L);

        NextLineNo_L := 10000;
        FromDate_L := CalcDate('<-CW>', WorkDate());
        ToDate_L := CalcDate('<CW>', WorkDate());

        NextWeek_L := ToDate_L + 1;

        Clear(FullAvailDate_L);
        Clear(PlanCode_L);

        GetFullAvailDate(FullAvailDate_L, PlanCode_L, SalesLine_PT."No.", SalesLine_PT."BET FN Colour", '',
          SalesLine_PT."BET FN Division", SalesLine_PT."Item Category Code", SalesLine_PT."BET FN Order Season", NextWeek_L,
          CompanyName_L);

        CreateDateBuffer(TempAvailDateBuffer_LTT, SalesLine_PT."No.", SalesLine_PT."BET FN Colour", SalesLine_PT."BET FN Size Run",
          FullAvailDate_L, PlanCode_L, CompanyName_L, SalesLine_PT."Location Code");

        CreateSizeBuffer(TempSizeBuffer_LTT, SalesLine_PT."No.", SalesLine_PT."BET FN Size Run", SizeCode_P);
        Index_L := 1;
        TempSizeBuffer_LTT.Reset();
        TempSizeBuffer_LTT.SetCurrentKey("Size Run", Sequence, Size);
        if TempSizeBuffer_LTT.Find('-') then
            repeat
                SizeArray_L[Index_L] := TempSizeBuffer_LTT.Size;
                Index_L := Index_L + 1;
            until TempSizeBuffer_LTT.Next() = 0;

        CreateQtyLine(AvailabilityMatrixLineTemp_PT, NextLineNo_L, 0, 0D, SizeArray_L, FromDate_L, ToDate_L, SizesTxt, SalesLine_PT);

        if SkipCalculation(TempAvailDateBuffer_LTT, SalesLine_PT, SizeCode_P, CompanyName_L) then begin
            CreateQtyLine(AvailabilityMatrixLineTemp_PT, NextLineNo_L, 1, SalesLine_PT."Shipment Date", EmptyCodeArray_L,
              CalcDate('<-CW>', SalesLine_PT."Shipment Date"), CalcDate('<CW>', SalesLine_PT."Shipment Date"), SalesOrderTxt, SalesLine_PT);
            DeleteEmptyAvailLine(AvailabilityMatrixLineTemp_PT, IsEditable_P);
            exit;
        end;

        TempAvailDateBuffer_LTT.Reset();

        CalculateValues(CompanyName_L, TempSizeBuffer_LTT, ToDate_L, TempAvailDateBuffer_LTT, NextWeek_L,
          FullAvailDate_L, PlanCode_L, SalesLine_PT, AvailabilityMatrixLineTemp_PT, NextLineNo_L);

        if DebugLevel_G = 1 then
            exit;

        if IsEditable_P then
            CreateQtyLine(AvailabilityMatrixLineTemp_PT, NextLineNo_L, 5, 0D, EmptyCodeArray_L, 0D, 0D, NotAbleToShipTxt, SalesLine_PT);

        SumAvailability(AvailabilityMatrixLineTemp_PT, SizeCode_P);

        if DebugLevel_G = 2 then
            exit;

        CalculateAvailability(AvailabilityMatrixLineTemp_PT, SizeCode_P);

        if DebugLevel_G = 3 then
            exit;

        AvailabilityMatrixLineTemp_PT.Reset();
        AvailabilityMatrixLineTemp_PT.SetRange("Line Type", AvailabilityMatrixLineTemp_PT."Line Type"::Available);
        if AvailabilityMatrixLineTemp_PT.Find('-') then
            repeat
                AvailabilityMatrixLineTemp_PT."Total Quantity" := AvailabilityMatrixLineTemp_PT.CalculateSum(AvailabilityMatrixLineTemp_PT);
                AvailabilityMatrixLineTemp_PT.Modify();
            until AvailabilityMatrixLineTemp_PT.Next() = 0;

        DeleteEmptyAvailLine(AvailabilityMatrixLineTemp_PT, IsEditable_P);
    end;

    procedure CreateSizeBuffer(var SizeBuffer_PT: Record "BET FN Sizes Assigned"; ItemNo_P: Code[20]; SizeRunCode_P: Code[10]; SizeCode_P: Code[10])
    var
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        SizesAssigned_LT: Record "BET FN Sizes Assigned";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        Index_L: Integer;
    begin
        SizeBuffer_PT.Reset();
        SizeBuffer_PT.DeleteAll();

        Item_LT.Get(ItemNo_P);
        if Item_LT."BET FN Identification Nos Type" = Item_LT."BET FN Identification Nos Type"::Default then begin
            ItemVariant_LT.Reset();
            ItemVariant_LT.SetCurrentKey("Item No.", Code);
            ItemVariant_LT.SetRange("Item No.", Item_LT."No.");
            ItemVariant_LT.SetFilter(Code, SizeCode_P);
            if ItemVariant_LT.Find('-') then
                repeat
                    SizeBuffer_PT.Init();
                    SizeBuffer_PT."Size Run" := '';
                    SizeBuffer_PT.Size := ItemVariant_LT.Code;
                    SizeBuffer_PT.Sequence := 1;
                    SizeBuffer_PT.Insert();
                until ItemVariant_LT.Next() = 0
            else begin
                SizeBuffer_PT.Init();
                SizeBuffer_PT."Size Run" := '';
                SizeBuffer_PT.Size := '';
                SizeBuffer_PT.Sequence := 1;
                SizeBuffer_PT.Insert();
            end;
        end else begin

            SizeRunsAssigned_LT.Reset();
            SizeRunsAssigned_LT.SetRange("Item No.", ItemNo_P);
            SizeRunsAssigned_LT.SetRange("Size Run", SizeRunCode_P);
            if not SizeRunsAssigned_LT.IsEmpty() then begin
                SizesAssigned_LT.Reset();
                SizesAssigned_LT.SetCurrentKey("Size Run", Sequence, Size);
                SizesAssigned_LT.SetRange("Size Run", SizeRunCode_P);

                if SizeCode_P <> '' then
                    SizesAssigned_LT.SetRange(Size, SizeCode_P);

                if SizesAssigned_LT.Find('-') then begin
                    Index_L := 0;
                    repeat
                        SizeBuffer_PT.Init();
                        SizeBuffer_PT."Size Run" := SizesAssigned_LT."Size Run";
                        SizeBuffer_PT.Size := SizesAssigned_LT.Size;
                        SizeBuffer_PT.Sequence := SizesAssigned_LT.Sequence;
                        SizeBuffer_PT.Insert();
                        Index_L := Index_L + 1;
                    until (SizesAssigned_LT.Next() = 0) or (Index_L = 40);
                    //statt:until (SizesAssigned_LT.Next() = 0) OR (Index_L = 20);
                end;
            end;
        end;
    end;

    procedure GetFullAvailDate(var FullAvailDate_P: Date; var PlanCode_P: Code[20]; ItemNo_P: Code[20]; ColourCode_P: Code[35]; VendorNo_P: Code[20]; DivisionCode_P: Code[10]; ItemCatCode_P: Code[20]; SeasonCode_P: Code[10]; NextWeek_P: Date; CompanyName_P: Text[30])
    var
        ProductPlanning_LT: Record "BET FN Product Planning";
        Item_LT: Record Item;
    begin
        if not Item_LT.Get(ItemNo_P) then
            exit
        else begin
            DivisionCode_P := Item_LT."BET FN Division";
            ItemCatCode_P := Item_LT."Item Category Code";
        end;

        ProductPlanning_LT.SetCompanyName(CompanyName_P);

        FullAvailDate_P := ProductPlanning_LT.FindProductPlan(
                           ItemNo_P,                           // Artikel
                           ColourCode_P,                       // Farbe
                           VendorNo_P,                         // Lieferant
                           DivisionCode_P,                     // Abteilung
                           ItemCatCode_P,                      // Warengruppe
                           SeasonCode_P,                       // Saison
                           WorkDate(),                           // Auftragsdatum
                           PlanCode_P                          // Code der gefundenen Planung
                           );

        if FullAvailDate_P <> 0D then
            FullAvailDate_P := CalcDate('<-CW>', FullAvailDate_P);

        if FullAvailDate_P < NextWeek_P then
            FullAvailDate_P := 0D;
    end;

    procedure CreateDateBuffer(var AvailDateBuffer_PT: Record "BET FN Availability Date Buf"; ItemNo_P: Code[20]; ColourCode_P: Code[35]; SizeRunCode_P: Code[10]; FullAvailDate_P: Date; PlanCode_P: Code[20]; CompanyName_P: Text[30]; LocationCode_P: Code[10])
    var
        AssemblyHeader_LT: Record "Assembly Header";
        AdviceLine_LT: Record "BET FN Advice Line";
        FashionSetup_LT: Record "BET FN Fashion Setup";
        LocationGroup_LT: Record "BET FN Location Group";
        Location_LT: Record Location;
        ProdOrderLine_LT: Record "Prod. Order Line";
        PurchLine_LT: Record "Purchase Line";
        TransferLine_LT: Record "Transfer Line";
        PurchaseLocationFilter_L: Text;
    begin
        // Fashion USC 08.01.2014 - PurchaseLocationFilter_L auf 1024 erhöht
        AvailDateBuffer_PT.Reset();
        AvailDateBuffer_PT.DeleteAll();

        // Fashion WHS...
        Location_LT.ChangeCompany(CompanyName_P);
        Location_LT.Get(LocationCode_P);
        if Location_LT."BET FN Available Loc Gr Purch" <> '' then
            PurchaseLocationFilter_L := LocationGroup_LT.GetLocationFilter(Location_LT."BET FN Available Loc Gr Purch", CompanyName_P)
        else
            PurchaseLocationFilter_L := LocationCode_P;

        if CompanyName_P <> '' then
            PurchLine_LT.ChangeCompany(CompanyName_P);

        // 1. Aktuelle Order
        PurchLine_LT.Reset();
        PurchLine_LT.SetCurrentKey("Document Type", Type, "No.", "BET FN Colour", "BET FN Size Run", "Expected Receipt Date");
        PurchLine_LT.SetRange("Document Type", PurchLine_LT."Document Type"::Order);
        PurchLine_LT.SetRange(Type, PurchLine_LT.Type::Item);
        PurchLine_LT.SetRange("No.", ItemNo_P);
        PurchLine_LT.SetRange("BET FN Colour", ColourCode_P);
        PurchLine_LT.SetRange("BET FN Size Run", SizeRunCode_P);
        PurchLine_LT.SetFilter("Expected Receipt Date", '>%1', CalcDate('<CW>', WorkDate()));
        PurchLine_LT.SetFilter("Outstanding Quantity", '<>%1', 0);
        PurchLine_LT.SetFilter("Location Code", PurchaseLocationFilter_L);
        if PurchLine_LT.Find('-') then
            repeat
                if not AvailDateBuffer_PT.Get(CalcDate('<-CW>', PurchLine_LT."Expected Receipt Date")) then begin
                    AvailDateBuffer_PT.Init();
                    AvailDateBuffer_PT.Date := CalcDate('<-CW>', PurchLine_LT."Expected Receipt Date");
                    AvailDateBuffer_PT."Last of week" := CalcDate('<CW>', AvailDateBuffer_PT.Date);
                    AvailDateBuffer_PT."Calendar Week" := Date2DWY(AvailDateBuffer_PT.Date, 2);
                    AvailDateBuffer_PT.Monday := CalcDate('<-CW>', AvailDateBuffer_PT.Date);
                    AvailDateBuffer_PT.Tuesday := CalcDate('<-CW+1D>', AvailDateBuffer_PT.Date);
                    AvailDateBuffer_PT.Wednesday := CalcDate('<-CW+2D>', AvailDateBuffer_PT.Date);
                    AvailDateBuffer_PT.Thursday := CalcDate('<-CW+3D>', AvailDateBuffer_PT.Date);
                    AvailDateBuffer_PT.Friday := CalcDate('<-CW+4D>', AvailDateBuffer_PT.Date);
                    AvailDateBuffer_PT.Saturday := CalcDate('<-CW+5D>', AvailDateBuffer_PT.Date);
                    AvailDateBuffer_PT.Sunday := CalcDate('<-CW+6D>', AvailDateBuffer_PT.Date);
                    AvailDateBuffer_PT.Description := 'OT ' + Format(PurchLine_LT."Expected Receipt Date");
                    if ((FullAvailDate_P <> 0D) and (AvailDateBuffer_PT.Date < FullAvailDate_P)) or
                      (FullAvailDate_P = 0D)
                    then
                        AvailDateBuffer_PT.Insert();
                end;
            until PurchLine_LT.Next() = 0;

        // 2. Überfällige Order auf Ersten Tag der nächsten Woche stellen
        PurchLine_LT.Reset();
        PurchLine_LT.SetCurrentKey("Document Type", Type, "No.", "BET FN Colour", "BET FN Size Run", "Expected Receipt Date");
        PurchLine_LT.SetRange("Document Type", PurchLine_LT."Document Type"::Order);
        PurchLine_LT.SetRange(Type, PurchLine_LT.Type::Item);
        PurchLine_LT.SetRange("No.", ItemNo_P);
        PurchLine_LT.SetRange("BET FN Colour", ColourCode_P);
        PurchLine_LT.SetRange("BET FN Size Run", SizeRunCode_P);
        PurchLine_LT.SetFilter("Expected Receipt Date", '<=%1', CalcDate('<CW>', WorkDate()));
        PurchLine_LT.SetFilter("Outstanding Quantity", '<>%1', 0);
        PurchLine_LT.SetFilter("Location Code", PurchaseLocationFilter_L);
        if PurchLine_LT.FindFirst() then
            if not AvailDateBuffer_PT.Get(CalcDate('<CW>', WorkDate()) + 1) then begin
                AvailDateBuffer_PT.Init();
                AvailDateBuffer_PT.Date := CalcDate('<CW>', WorkDate()) + 1;
                AvailDateBuffer_PT."Last of week" := CalcDate('<CW>', AvailDateBuffer_PT.Date);
                AvailDateBuffer_PT."Calendar Week" := Date2DWY(AvailDateBuffer_PT.Date, 2);
                AvailDateBuffer_PT.Monday := CalcDate('<-CW>', AvailDateBuffer_PT.Date);
                AvailDateBuffer_PT.Tuesday := CalcDate('<-CW+1D>', AvailDateBuffer_PT.Date);
                AvailDateBuffer_PT.Wednesday := CalcDate('<-CW+2D>', AvailDateBuffer_PT.Date);
                AvailDateBuffer_PT.Thursday := CalcDate('<-CW+3D>', AvailDateBuffer_PT.Date);
                AvailDateBuffer_PT.Friday := CalcDate('<-CW+4D>', AvailDateBuffer_PT.Date);
                AvailDateBuffer_PT.Saturday := CalcDate('<-CW+5D>', AvailDateBuffer_PT.Date);
                AvailDateBuffer_PT.Sunday := CalcDate('<-CW+6D>', AvailDateBuffer_PT.Date);
                AvailDateBuffer_PT.Description := 'ÜF ' + Format(PurchLine_LT."Expected Receipt Date");
                if ((FullAvailDate_P <> 0D) and (AvailDateBuffer_PT.Date < FullAvailDate_P)) or
                  (FullAvailDate_P = 0D)
                then
                    AvailDateBuffer_PT.Insert();
            end;

        // 3. Planung
        if FullAvailDate_P <> 0D then
            if not AvailDateBuffer_PT.Get(CalcDate('<-CW>', FullAvailDate_P)) then begin
                AvailDateBuffer_PT.Init();
                AvailDateBuffer_PT.Date := CalcDate('<-CW>', FullAvailDate_P);
                AvailDateBuffer_PT."Last of week" := CalcDate('<CW>', AvailDateBuffer_PT.Date);
                AvailDateBuffer_PT."Calendar Week" := Date2DWY(AvailDateBuffer_PT.Date, 2);
                AvailDateBuffer_PT.Monday := CalcDate('<-CW>', AvailDateBuffer_PT.Date);
                AvailDateBuffer_PT.Tuesday := CalcDate('<-CW+1D>', AvailDateBuffer_PT.Date);
                AvailDateBuffer_PT.Wednesday := CalcDate('<-CW+2D>', AvailDateBuffer_PT.Date);
                AvailDateBuffer_PT.Thursday := CalcDate('<-CW+3D>', AvailDateBuffer_PT.Date);
                AvailDateBuffer_PT.Friday := CalcDate('<-CW+4D>', AvailDateBuffer_PT.Date);
                AvailDateBuffer_PT.Saturday := CalcDate('<-CW+5D>', AvailDateBuffer_PT.Date);
                AvailDateBuffer_PT.Sunday := CalcDate('<-CW+6D>', AvailDateBuffer_PT.Date);
                AvailDateBuffer_PT.Description := 'PL ' + PlanCode_P;
                AvailDateBuffer_PT.Plan := true;
                AvailDateBuffer_PT.Insert();
            end;

        if CompanyName_P <> '' then
            AdviceLine_LT.ChangeCompany(CompanyName_P);

        // 4. Aktuelle QC-Belege
        AdviceLine_LT.Reset();
        AdviceLine_LT.SetCurrentKey("Item No.", Colour, "Size Run", "Expected Receipt Date");
        AdviceLine_LT.SetRange("Item No.", ItemNo_P);
        AdviceLine_LT.SetRange(Colour, ColourCode_P);
        AdviceLine_LT.SetRange("Size Run", SizeRunCode_P);
        AdviceLine_LT.SetFilter("Expected Receipt Date", '>%1', CalcDate('<CW>', WorkDate()));
        AdviceLine_LT.SetFilter("Outstanding Quantity", '<>%1', 0);
        AdviceLine_LT.SetFilter("Location Code", PurchaseLocationFilter_L);
        if AdviceLine_LT.Find('-') then
            repeat
                if not AvailDateBuffer_PT.Get(CalcDate('<-CW>', AdviceLine_LT."Expected Receipt Date")) then begin
                    AvailDateBuffer_PT.Init();
                    AvailDateBuffer_PT.Date := CalcDate('<-CW>', AdviceLine_LT."Expected Receipt Date");
                    AvailDateBuffer_PT."Last of week" := CalcDate('<CW>', AvailDateBuffer_PT.Date);
                    AvailDateBuffer_PT."Calendar Week" := Date2DWY(AvailDateBuffer_PT.Date, 2);
                    AvailDateBuffer_PT.Monday := CalcDate('<-CW>', AvailDateBuffer_PT.Date);
                    AvailDateBuffer_PT.Tuesday := CalcDate('<-CW+1D>', AvailDateBuffer_PT.Date);
                    AvailDateBuffer_PT.Wednesday := CalcDate('<-CW+2D>', AvailDateBuffer_PT.Date);
                    AvailDateBuffer_PT.Thursday := CalcDate('<-CW+3D>', AvailDateBuffer_PT.Date);
                    AvailDateBuffer_PT.Friday := CalcDate('<-CW+4D>', AvailDateBuffer_PT.Date);
                    AvailDateBuffer_PT.Saturday := CalcDate('<-CW+5D>', AvailDateBuffer_PT.Date);
                    AvailDateBuffer_PT.Sunday := CalcDate('<-CW+6D>', AvailDateBuffer_PT.Date);
                    AvailDateBuffer_PT.Description := 'OT ' + Format(AdviceLine_LT."Expected Receipt Date");
                    if ((FullAvailDate_P <> 0D) and (AvailDateBuffer_PT.Date < FullAvailDate_P)) or
                      (FullAvailDate_P = 0D)
                    then
                        AvailDateBuffer_PT.Insert();
                end;
            until AdviceLine_LT.Next() = 0;

        // 5. Überfällige QC-Belege auf Ersten Tag der nächsten Woche stellen
        AdviceLine_LT.Reset();
        AdviceLine_LT.SetCurrentKey("Item No.", Colour, "Size Run", "Expected Receipt Date");
        AdviceLine_LT.SetRange("Item No.", ItemNo_P);
        AdviceLine_LT.SetRange(Colour, ColourCode_P);
        AdviceLine_LT.SetRange("Size Run", SizeRunCode_P);
        AdviceLine_LT.SetFilter("Expected Receipt Date", '<=%1', CalcDate('<CW>', WorkDate()));
        AdviceLine_LT.SetFilter("Outstanding Quantity", '<>%1', 0);
        AdviceLine_LT.SetFilter("Location Code", PurchaseLocationFilter_L);
        if AdviceLine_LT.FindFirst() then
            if not AvailDateBuffer_PT.Get(CalcDate('<CW>', WorkDate()) + 1) then begin
                AvailDateBuffer_PT.Init();
                AvailDateBuffer_PT.Date := CalcDate('<CW>', WorkDate()) + 1;
                AvailDateBuffer_PT."Last of week" := CalcDate('<CW>', AvailDateBuffer_PT.Date);
                AvailDateBuffer_PT."Calendar Week" := Date2DWY(AvailDateBuffer_PT.Date, 2);
                AvailDateBuffer_PT.Monday := CalcDate('<-CW>', AvailDateBuffer_PT.Date);
                AvailDateBuffer_PT.Tuesday := CalcDate('<-CW+1D>', AvailDateBuffer_PT.Date);
                AvailDateBuffer_PT.Wednesday := CalcDate('<-CW+2D>', AvailDateBuffer_PT.Date);
                AvailDateBuffer_PT.Thursday := CalcDate('<-CW+3D>', AvailDateBuffer_PT.Date);
                AvailDateBuffer_PT.Friday := CalcDate('<-CW+4D>', AvailDateBuffer_PT.Date);
                AvailDateBuffer_PT.Saturday := CalcDate('<-CW+5D>', AvailDateBuffer_PT.Date);
                AvailDateBuffer_PT.Sunday := CalcDate('<-CW+6D>', AvailDateBuffer_PT.Date);
                AvailDateBuffer_PT.Description := 'ÜF ' + Format(AdviceLine_LT."Expected Receipt Date");
                if ((FullAvailDate_P <> 0D) and (AvailDateBuffer_PT.Date < FullAvailDate_P)) or
                  (FullAvailDate_P = 0D)
                then
                    AvailDateBuffer_PT.Insert();
            end;
        FashionSetup_LT.Get();
        if FashionSetup_LT."Availability with Assembly Ord" then begin
            if CompanyName_P <> '' then
                AssemblyHeader_LT.ChangeCompany(CompanyName_P);

            // 6. Aktuelle Montage-Belege
            AssemblyHeader_LT.Reset();
            AssemblyHeader_LT.SetCurrentKey("Item No.", "Variant Code", "Location Code", Status, "Due Date", "BET FN Colour");
            AssemblyHeader_LT.SetRange("Item No.", ItemNo_P);
            AssemblyHeader_LT.SetRange("BET FN Colour", ColourCode_P);
            AssemblyHeader_LT.SetRange("BET FN Size Run", SizeRunCode_P);
            AssemblyHeader_LT.SetFilter("Due Date", '>%1', CalcDate('<CW>', WorkDate()));
            AssemblyHeader_LT.SetFilter("Remaining Quantity (Base)", '<>%1', 0);
            AssemblyHeader_LT.SetFilter("Location Code", PurchaseLocationFilter_L);
            if AssemblyHeader_LT.Find('-') then
                repeat
                    if not AvailDateBuffer_PT.Get(CalcDate('<-CW>', AssemblyHeader_LT."Due Date")) then begin
                        AvailDateBuffer_PT.Init();
                        AvailDateBuffer_PT.Date := CalcDate('<-CW>', AssemblyHeader_LT."Due Date");
                        AvailDateBuffer_PT."Last of week" := CalcDate('<CW>', AvailDateBuffer_PT.Date);
                        AvailDateBuffer_PT."Calendar Week" := Date2DWY(AvailDateBuffer_PT.Date, 2);
                        AvailDateBuffer_PT.Monday := CalcDate('<-CW>', AvailDateBuffer_PT.Date);
                        AvailDateBuffer_PT.Tuesday := CalcDate('<-CW+1D>', AvailDateBuffer_PT.Date);
                        AvailDateBuffer_PT.Wednesday := CalcDate('<-CW+2D>', AvailDateBuffer_PT.Date);
                        AvailDateBuffer_PT.Thursday := CalcDate('<-CW+3D>', AvailDateBuffer_PT.Date);
                        AvailDateBuffer_PT.Friday := CalcDate('<-CW+4D>', AvailDateBuffer_PT.Date);
                        AvailDateBuffer_PT.Saturday := CalcDate('<-CW+5D>', AvailDateBuffer_PT.Date);
                        AvailDateBuffer_PT.Sunday := CalcDate('<-CW+6D>', AvailDateBuffer_PT.Date);
                        AvailDateBuffer_PT.Description := 'OT ' + Format(AssemblyHeader_LT."Due Date");
                        if ((FullAvailDate_P <> 0D) and (AvailDateBuffer_PT.Date < FullAvailDate_P)) or
                          (FullAvailDate_P = 0D)
                        then
                            AvailDateBuffer_PT.Insert();
                    end;
                until AssemblyHeader_LT.Next() = 0;

            // 7. Überfällige Montage-Belege auf Ersten Tag der nächsten Woche stellen
            AssemblyHeader_LT.Reset();
            AssemblyHeader_LT.SetCurrentKey("Item No.", "Variant Code", "Location Code", Status, "Due Date", "BET FN Colour");
            AssemblyHeader_LT.SetRange("Item No.", ItemNo_P);
            AssemblyHeader_LT.SetRange("BET FN Colour", ColourCode_P);
            AssemblyHeader_LT.SetRange("BET FN Size Run", SizeRunCode_P);
            AssemblyHeader_LT.SetFilter("Due Date", '<=%1', CalcDate('<CW>', WorkDate()));
            AssemblyHeader_LT.SetFilter("Remaining Quantity (Base)", '<>%1', 0);
            AssemblyHeader_LT.SetFilter("Location Code", PurchaseLocationFilter_L);
            if AssemblyHeader_LT.FindFirst() then
                if not AvailDateBuffer_PT.Get(CalcDate('<CW>', WorkDate()) + 1) then begin
                    AvailDateBuffer_PT.Init();
                    AvailDateBuffer_PT.Date := CalcDate('<CW>', WorkDate()) + 1;
                    AvailDateBuffer_PT."Last of week" := CalcDate('<CW>', AvailDateBuffer_PT.Date);
                    AvailDateBuffer_PT."Calendar Week" := Date2DWY(AvailDateBuffer_PT.Date, 2);
                    AvailDateBuffer_PT.Monday := CalcDate('<-CW>', AvailDateBuffer_PT.Date);
                    AvailDateBuffer_PT.Tuesday := CalcDate('<-CW+1D>', AvailDateBuffer_PT.Date);
                    AvailDateBuffer_PT.Wednesday := CalcDate('<-CW+2D>', AvailDateBuffer_PT.Date);
                    AvailDateBuffer_PT.Thursday := CalcDate('<-CW+3D>', AvailDateBuffer_PT.Date);
                    AvailDateBuffer_PT.Friday := CalcDate('<-CW+4D>', AvailDateBuffer_PT.Date);
                    AvailDateBuffer_PT.Saturday := CalcDate('<-CW+5D>', AvailDateBuffer_PT.Date);
                    AvailDateBuffer_PT.Sunday := CalcDate('<-CW+6D>', AvailDateBuffer_PT.Date);
                    AvailDateBuffer_PT.Description := 'ÜF ' + Format(AssemblyHeader_LT."Due Date");
                    if ((FullAvailDate_P <> 0D) and (AvailDateBuffer_PT.Date < FullAvailDate_P)) or
                      (FullAvailDate_P = 0D)
                    then
                        AvailDateBuffer_PT.Insert();
                end;
        end;
        if FashionSetup_LT."Availability with Prod.Orders" then begin
            if CompanyName_P <> '' then
                ProdOrderLine_LT.ChangeCompany(CompanyName_P);

            // 8. Aktuelle FA-Belege
            ProdOrderLine_LT.Reset();
            ProdOrderLine_LT.SetCurrentKey("Item No.", "Variant Code", "Location Code", Status, "Due Date", "BET FN Colour");
            ProdOrderLine_LT.SetRange("Item No.", ItemNo_P);
            ProdOrderLine_LT.SetRange("BET FN Colour", ColourCode_P);
            ProdOrderLine_LT.SetRange("BET FN Size Run", SizeRunCode_P);
            ProdOrderLine_LT.SetFilter("Due Date", '>%1', CalcDate('<CW>', WorkDate()));
            ProdOrderLine_LT.SetFilter("Remaining Quantity", '<>%1', 0);
            ProdOrderLine_LT.SetFilter("Location Code", PurchaseLocationFilter_L);
            if ProdOrderLine_LT.Find('-') then
                repeat
                    if not AvailDateBuffer_PT.Get(CalcDate('<-CW>', ProdOrderLine_LT."Due Date")) then begin
                        AvailDateBuffer_PT.Init();
                        AvailDateBuffer_PT.Date := CalcDate('<-CW>', ProdOrderLine_LT."Due Date");
                        AvailDateBuffer_PT."Last of week" := CalcDate('<CW>', AvailDateBuffer_PT.Date);
                        AvailDateBuffer_PT."Calendar Week" := Date2DWY(AvailDateBuffer_PT.Date, 2);
                        AvailDateBuffer_PT.Monday := CalcDate('<-CW>', AvailDateBuffer_PT.Date);
                        AvailDateBuffer_PT.Tuesday := CalcDate('<-CW+1D>', AvailDateBuffer_PT.Date);
                        AvailDateBuffer_PT.Wednesday := CalcDate('<-CW+2D>', AvailDateBuffer_PT.Date);
                        AvailDateBuffer_PT.Thursday := CalcDate('<-CW+3D>', AvailDateBuffer_PT.Date);
                        AvailDateBuffer_PT.Friday := CalcDate('<-CW+4D>', AvailDateBuffer_PT.Date);
                        AvailDateBuffer_PT.Saturday := CalcDate('<-CW+5D>', AvailDateBuffer_PT.Date);
                        AvailDateBuffer_PT.Sunday := CalcDate('<-CW+6D>', AvailDateBuffer_PT.Date);
                        AvailDateBuffer_PT.Description := 'OT ' + Format(ProdOrderLine_LT."Due Date");
                        if ((FullAvailDate_P <> 0D) and (AvailDateBuffer_PT.Date < FullAvailDate_P)) or
                          (FullAvailDate_P = 0D)
                        then
                            AvailDateBuffer_PT.Insert();
                    end;
                until ProdOrderLine_LT.Next() = 0;

            // 9. Überfällige FA-Belege auf Ersten Tag der nächsten Woche stellen
            ProdOrderLine_LT.Reset();
            ProdOrderLine_LT.SetCurrentKey("Item No.", "Variant Code", "Location Code", Status, "Due Date", "BET FN Colour");
            ProdOrderLine_LT.SetRange("Item No.", ItemNo_P);
            ProdOrderLine_LT.SetRange("BET FN Colour", ColourCode_P);
            ProdOrderLine_LT.SetRange("BET FN Size Run", SizeRunCode_P);
            ProdOrderLine_LT.SetFilter("Due Date", '<=%1', CalcDate('<CW>', WorkDate()));
            ProdOrderLine_LT.SetFilter("Remaining Quantity", '<>%1', 0);
            ProdOrderLine_LT.SetFilter("Location Code", PurchaseLocationFilter_L);
            if ProdOrderLine_LT.FindFirst() then
                if not AvailDateBuffer_PT.Get(CalcDate('<CW>', WorkDate()) + 1) then begin
                    AvailDateBuffer_PT.Init();
                    AvailDateBuffer_PT.Date := CalcDate('<CW>', WorkDate()) + 1;
                    AvailDateBuffer_PT."Last of week" := CalcDate('<CW>', AvailDateBuffer_PT.Date);
                    AvailDateBuffer_PT."Calendar Week" := Date2DWY(AvailDateBuffer_PT.Date, 2);
                    AvailDateBuffer_PT.Monday := CalcDate('<-CW>', AvailDateBuffer_PT.Date);
                    AvailDateBuffer_PT.Tuesday := CalcDate('<-CW+1D>', AvailDateBuffer_PT.Date);
                    AvailDateBuffer_PT.Wednesday := CalcDate('<-CW+2D>', AvailDateBuffer_PT.Date);
                    AvailDateBuffer_PT.Thursday := CalcDate('<-CW+3D>', AvailDateBuffer_PT.Date);
                    AvailDateBuffer_PT.Friday := CalcDate('<-CW+4D>', AvailDateBuffer_PT.Date);
                    AvailDateBuffer_PT.Saturday := CalcDate('<-CW+5D>', AvailDateBuffer_PT.Date);
                    AvailDateBuffer_PT.Sunday := CalcDate('<-CW+6D>', AvailDateBuffer_PT.Date);
                    AvailDateBuffer_PT.Description := 'ÜF ' + Format(ProdOrderLine_LT."Due Date");
                    if ((FullAvailDate_P <> 0D) and (AvailDateBuffer_PT.Date < FullAvailDate_P)) or
                      (FullAvailDate_P = 0D)
                    then
                        AvailDateBuffer_PT.Insert();
                end;
        end;
        if FashionSetup_LT."Availability with Trans.Order" then begin
            if CompanyName_P <> '' then
                TransferLine_LT.ChangeCompany(CompanyName_P);

            // 10. Aktuelle UA (Transfer-to Code ist Zugang)
            TransferLine_LT.Reset();
            TransferLine_LT.SetCurrentKey("Transfer-to Code", Status, "Derived From Line No.", "Item No.", "Variant Code", "Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code", "Receipt Date", "In-Transit Code");
            TransferLine_LT.SetRange("Item No.", ItemNo_P);
            TransferLine_LT.SetRange("BET FN Colour", ColourCode_P);
            TransferLine_LT.SetRange("BET FN Size Run", SizeRunCode_P);
            TransferLine_LT.SetFilter("Receipt Date", '>%1', CalcDate('<CW>', WorkDate()));
            TransferLine_LT.SetFilter("Outstanding Quantity", '<>%1', 0);
            TransferLine_LT.SetFilter("Transfer-to Code", PurchaseLocationFilter_L);
            if TransferLine_LT.Find('-') then
                repeat
                    if not AvailDateBuffer_PT.Get(CalcDate('<-CW>', TransferLine_LT."Receipt Date")) then begin
                        AvailDateBuffer_PT.Init();
                        AvailDateBuffer_PT.Date := CalcDate('<-CW>', TransferLine_LT."Receipt Date");
                        AvailDateBuffer_PT."Last of week" := CalcDate('<CW>', AvailDateBuffer_PT.Date);
                        AvailDateBuffer_PT."Calendar Week" := Date2DWY(AvailDateBuffer_PT.Date, 2);
                        AvailDateBuffer_PT.Monday := CalcDate('<-CW>', AvailDateBuffer_PT.Date);
                        AvailDateBuffer_PT.Tuesday := CalcDate('<-CW+1D>', AvailDateBuffer_PT.Date);
                        AvailDateBuffer_PT.Wednesday := CalcDate('<-CW+2D>', AvailDateBuffer_PT.Date);
                        AvailDateBuffer_PT.Thursday := CalcDate('<-CW+3D>', AvailDateBuffer_PT.Date);
                        AvailDateBuffer_PT.Friday := CalcDate('<-CW+4D>', AvailDateBuffer_PT.Date);
                        AvailDateBuffer_PT.Saturday := CalcDate('<-CW+5D>', AvailDateBuffer_PT.Date);
                        AvailDateBuffer_PT.Sunday := CalcDate('<-CW+6D>', AvailDateBuffer_PT.Date);
                        AvailDateBuffer_PT.Description := 'OT ' + Format(TransferLine_LT."Receipt Date");
                        if ((FullAvailDate_P <> 0D) and (AvailDateBuffer_PT.Date < FullAvailDate_P)) or
                          (FullAvailDate_P = 0D)
                        then
                            AvailDateBuffer_PT.Insert();
                    end;
                until TransferLine_LT.Next() = 0;

            // 11. Überfällige UA's (Transfer-to Code ist Zugang)
            TransferLine_LT.Reset();
            TransferLine_LT.SetCurrentKey("Transfer-to Code", Status, "Derived From Line No.", "Item No.", "Variant Code", "Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code", "Receipt Date", "In-Transit Code");
            TransferLine_LT.SetRange("Item No.", ItemNo_P);
            TransferLine_LT.SetRange("BET FN Colour", ColourCode_P);
            TransferLine_LT.SetRange("BET FN Size Run", SizeRunCode_P);
            TransferLine_LT.SetFilter("Receipt Date", '<=%1', CalcDate('<CW>', WorkDate()));
            TransferLine_LT.SetFilter("Outstanding Quantity", '<>%1', 0);
            TransferLine_LT.SetFilter("Transfer-to Code", PurchaseLocationFilter_L);
            if TransferLine_LT.FindFirst() then
                if not AvailDateBuffer_PT.Get(CalcDate('<CW>', WorkDate()) + 1) then begin
                    AvailDateBuffer_PT.Init();
                    AvailDateBuffer_PT.Date := CalcDate('<CW>', WorkDate()) + 1;
                    AvailDateBuffer_PT."Last of week" := CalcDate('<CW>', AvailDateBuffer_PT.Date);
                    AvailDateBuffer_PT."Calendar Week" := Date2DWY(AvailDateBuffer_PT.Date, 2);
                    AvailDateBuffer_PT.Monday := CalcDate('<-CW>', AvailDateBuffer_PT.Date);
                    AvailDateBuffer_PT.Tuesday := CalcDate('<-CW+1D>', AvailDateBuffer_PT.Date);
                    AvailDateBuffer_PT.Wednesday := CalcDate('<-CW+2D>', AvailDateBuffer_PT.Date);
                    AvailDateBuffer_PT.Thursday := CalcDate('<-CW+3D>', AvailDateBuffer_PT.Date);
                    AvailDateBuffer_PT.Friday := CalcDate('<-CW+4D>', AvailDateBuffer_PT.Date);
                    AvailDateBuffer_PT.Saturday := CalcDate('<-CW+5D>', AvailDateBuffer_PT.Date);
                    AvailDateBuffer_PT.Sunday := CalcDate('<-CW+6D>', AvailDateBuffer_PT.Date);
                    AvailDateBuffer_PT.Description := 'ÜF ' + Format(TransferLine_LT."Receipt Date");
                    if ((FullAvailDate_P <> 0D) and (AvailDateBuffer_PT.Date < FullAvailDate_P)) or
                      (FullAvailDate_P = 0D)
                    then
                        AvailDateBuffer_PT.Insert();
                end;
        end;
    end;

    procedure CalculateValues(CompanyName_P: Text[30]; var SizeBuffer_PT: Record "BET FN Sizes Assigned"; ToDate_P: Date; var AvailDateBuffer_PT: Record "BET FN Availability Date Buf"; NextWeek_P: Date; FullAvailDate_P: Date; PlanCode_P: Code[20]; SalesLine_PT: Record "Sales Line"; var AvailabilityMatrixLineTemp_PT: Record "BET FN Availability Matrix Ln"; var NextLineNo_P: Integer)
    var
        AssemblyHeader_LT: Record "Assembly Header";
        AssemblyLine_LT: Record "Assembly Line";
        AdviceLine_LT: Record "BET FN Advice Line";
        FashionSetup_LT: Record "BET FN Fashion Setup";
        LocationGroup_LT: Record "BET FN Location Group";
        ZoneGroup_LT: Record "BET FN Zone Group";
        Location_LT: Record Location;
        LocationInventory_LT: Record Location;
        ProdOrderComponent_LT: Record "Prod. Order Component";
        ProdOrderLine_LT: Record "Prod. Order Line";
        PurchLine_LT: Record "Purchase Line";
        SalesLine_LT: Record "Sales Line";
        NegAdjTransferLine_LT: Record "Transfer Line";
        PosAdjTransferLine_LT: Record "Transfer Line";
        ValueEntry_LT: Record "Value Entry";
        WarehouseEntry_LT: Record "Warehouse Entry";
        FirstReceipt_L: Boolean;
        NewCalculated_L: Boolean;
        AvailCode_L: array[40] of Code[10];
        EmptyCodeArray_L: array[40] of Code[10];
        InventoryCode_L: array[40] of Code[10];
        VariantCode_L: Code[10];
        FromDate1_L: Date;
        FromDate2_L: Date;
        AvailDec_L: array[40] of Decimal;
        ExpiredOrdersDec_L: array[40] of Decimal;
        InventoryDec_L: array[40] of Decimal;
        InventoryQty_L: Decimal;
        OrderDec_L: array[40] of Decimal;
        SalesOrderDec_L: array[40] of Decimal;
        Index_L: Integer;
        ZoneFilter_L: Text;
        AssemblyIngredientLocationFilter_L: Text;
        AssemblyModelLocationFilter_L: Text;
        InventoryLocationFilter_L: Text;
        NegAdjTransferLocationFilter_L: Text;
        PosAdjTransferLocationFilter_L: Text;
        ProductionIngredientLocationFilter_L: Text;
        ProductionModelLocationFilter_L: Text;
        PurchaseLocationFilter_L: Text;
        SalesLocationFilter_L: Text;
    begin

        Clear(AvailDec_L);
        Clear(OrderDec_L);
        Clear(ExpiredOrdersDec_L);
        Clear(AvailCode_L);
        Clear(InventoryCode_L);
        FromDate2_L := 0D;

        FashionSetup_LT.Get();

        Clear(AssemblyModelLocationFilter_L);
        Clear(AssemblyIngredientLocationFilter_L);
        Clear(ProductionModelLocationFilter_L);
        Clear(ProductionIngredientLocationFilter_L);
        Clear(PosAdjTransferLocationFilter_L);
        Clear(NegAdjTransferLocationFilter_L);

        Location_LT.ChangeCompany(CompanyName_P);
        Location_LT.Get(SalesLine_PT."Location Code");
        if Location_LT."BET FN Available Loc Gr Purch" <> '' then
            PurchaseLocationFilter_L := LocationGroup_LT.GetLocationFilter(Location_LT."BET FN Available Loc Gr Purch", CompanyName_P)
        else
            PurchaseLocationFilter_L := SalesLine_PT."Location Code";

        if Location_LT."BET FN Available Loc Gr Sales" <> '' then
            SalesLocationFilter_L := LocationGroup_LT.GetLocationFilter(Location_LT."BET FN Available Loc Gr Sales", CompanyName_P)
        else
            SalesLocationFilter_L := SalesLine_PT."Location Code";
        OnAfterSalesLocationFilter_CalculateValues(SalesLine_PT, CompanyName_P, Location_LT, LocationGroup_LT, SalesLocationFilter_L);

        if Location_LT."BET FN Available Loc Gr Invt" <> '' then
            InventoryLocationFilter_L := LocationGroup_LT.GetLocationFilter(Location_LT."BET FN Available Loc Gr Invt", CompanyName_P)
        else
            InventoryLocationFilter_L := SalesLine_PT."Location Code";
        OnAfterInventoryLocationFilter_CalculateValues(SalesLine_PT, CompanyName_P, Location_LT, LocationGroup_LT, InventoryLocationFilter_L);

        if Location_LT."BET FN Available Loc Gr Mdl" <> '' then
            AssemblyModelLocationFilter_L := LocationGroup_LT.GetLocationFilter(Location_LT."BET FN Available Loc Gr Mdl", CompanyName_P)
        else
            AssemblyModelLocationFilter_L := SalesLine_PT."Location Code";

        if Location_LT."BET FN Avail Loc Gr Ingred" <> '' then
            AssemblyIngredientLocationFilter_L := LocationGroup_LT.GetLocationFilter(Location_LT."BET FN Avail Loc Gr Ingred", CompanyName_P)
        else
            AssemblyIngredientLocationFilter_L := SalesLine_PT."Location Code";

        if Location_LT."BET FN Avail Loc Gr Prod Model" <> '' then
            ProductionModelLocationFilter_L := LocationGroup_LT.GetLocationFilter(Location_LT."BET FN Avail Loc Gr Prod Model", CompanyName_P)
        else
            ProductionModelLocationFilter_L := SalesLine_PT."Location Code";

        if Location_LT."BET FN Avail LocGr Prod Ingred" <> '' then
            ProductionIngredientLocationFilter_L := LocationGroup_LT.GetLocationFilter(Location_LT."BET FN Avail LocGr Prod Ingred", CompanyName_P)
        else
            ProductionIngredientLocationFilter_L := SalesLine_PT."Location Code";

        if Location_LT."BET FN Avail Loc Gr Pos Trans" <> '' then
            PosAdjTransferLocationFilter_L := LocationGroup_LT.GetLocationFilter(Location_LT."BET FN Avail Loc Gr Pos Trans", CompanyName_P)
        else
            PosAdjTransferLocationFilter_L := SalesLine_PT."Location Code";

        if Location_LT."BET FN Avail Loc Gr Neg Trans" <> '' then
            NegAdjTransferLocationFilter_L := LocationGroup_LT.GetLocationFilter(Location_LT."BET FN Avail Loc Gr Neg Trans", CompanyName_P)
        else
            NegAdjTransferLocationFilter_L := SalesLine_PT."Location Code";


        InitFilters(ValueEntry_LT, PurchLine_LT, SalesLine_LT, CompanyName_P, AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
        SetItemFilter(ValueEntry_LT, PurchLine_LT, SalesLine_LT, SalesLine_PT."No.", AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);

        SizeBuffer_PT.Reset();
        SizeBuffer_PT.SetCurrentKey("Size Run", Sequence, Size);
        if SizeBuffer_PT.Find('-') then begin
            Index_L := 0;
            repeat
                Index_L := Index_L + 1;
                VariantCode_L := GetVariantCode(SalesLine_PT."No.", SalesLine_PT."BET FN Colour", SalesLine_PT."BET FN Size Run", SizeBuffer_PT.Size);

                if (VariantCode_L <> '') or (DefaultItemHasNoItemVariant(SalesLine_PT."No.") and (Index_L = 1)) then begin

                    SetVariantFilter(ValueEntry_LT, PurchLine_LT, SalesLine_LT, VariantCode_L, AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);

                    // 1. Bestand (kein Datumsfilter)
                    SetDateFilter(PurchLine_LT, SalesLine_LT, '', AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
                    SetLocationFilter2(ValueEntry_LT, PurchLine_LT, SalesLine_LT, InventoryLocationFilter_L, AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);

                    InventoryQty_L := 0;
                    LocationInventory_LT.Reset();
                    LocationInventory_LT.SetFilter(Code, InventoryLocationFilter_L);
                    LocationInventory_LT.Find('-');
                    repeat
                        if LocationInventory_LT."BET FN Available Invt Zn Gr" <> '' then begin
                            //Bestand über Zonen rechnen
                            if CompanyName_P <> '' then begin
                                ZoneGroup_LT.ChangeCompany(CompanyName_P);
                                WarehouseEntry_LT.ChangeCompany(CompanyName_P);
                            end;
                            ZoneFilter_L := ZoneGroup_LT.GetZoneFilter(LocationInventory_LT."BET FN Available Invt Zn Gr", '');
                            WarehouseEntry_LT.Reset();
                            WarehouseEntry_LT.SetCurrentKey("Item No.", "Zone Code", "Location Code", "Variant Code", "Unit of Measure Code");
                            WarehouseEntry_LT.SetRange("Item No.", SalesLine_PT."No.");
                            WarehouseEntry_LT.SetFilter("Zone Code", ZoneFilter_L);
                            WarehouseEntry_LT.SetRange("Location Code", LocationInventory_LT.Code);
                            WarehouseEntry_LT.SetRange("Variant Code", VariantCode_L);
                            WarehouseEntry_LT.CalcSums("BET FN Remaining Quantity");
                            InventoryQty_L := InventoryQty_L + WarehouseEntry_LT."BET FN Remaining Quantity";
                        end else begin
                            ValueEntry_LT.SetFilter("Location Code", LocationInventory_LT.Code);
                            ValueEntry_LT.CalcSums("Item Ledger Entry Quantity");
                            InventoryQty_L := InventoryQty_L + ValueEntry_LT."Item Ledger Entry Quantity";
                        end;
                    until LocationInventory_LT.Next() = 0;



                    InventoryDec_L[Index_L] :=
                        InventoryQty_L -
                        GetAllocatedQuantity2(SalesLine_PT."No.", SalesLine_PT."BET FN Colour", SalesLine_PT."BET FN Size Run", SizeBuffer_PT.Size, '', SalesLocationFilter_L, CompanyName_P);
                    OnCalculateValuesOnAfterInventoryCalc(SalesLine_PT."No.", VariantCode_L, InventoryQty_L);
                    if InventoryDec_L[Index_L] <> 0 then
                        InventoryCode_L[Index_L] := Format(InventoryDec_L[Index_L]);

                    // 2. Verfallenen Orders in nächste Woche einordnen
                    SetDateFilter(PurchLine_LT, SalesLine_LT, StrSubstNo('<=%1', ToDate_P), AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
                    SetLocationFilter2(ValueEntry_LT, PurchLine_LT, SalesLine_LT, PurchaseLocationFilter_L, AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
                    PurchLine_LT.CalcSums("Outstanding Qty. (Base)");


                    AdviceLine_LT.CalcSums("Outstanding Quantity (Base)");

                    if FashionSetup_LT."Availability with Assembly Ord" then begin
                        SetLocationFilter2(ValueEntry_LT, PurchLine_LT, SalesLine_LT, AssemblyModelLocationFilter_L, AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
                        AssemblyHeader_LT.CalcSums("Remaining Quantity (Base)");
                        SetLocationFilter2(ValueEntry_LT, PurchLine_LT, SalesLine_LT, PurchaseLocationFilter_L, AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
                    end;
                    if FashionSetup_LT."Availability with Prod.Orders" then begin
                        SetLocationFilter2(ValueEntry_LT, PurchLine_LT, SalesLine_LT, ProductionModelLocationFilter_L, AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
                        ProdOrderLine_LT.CalcSums("Remaining Qty. (Base)");
                        SetLocationFilter2(ValueEntry_LT, PurchLine_LT, SalesLine_LT, PurchaseLocationFilter_L, AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
                    end;

                    if FashionSetup_LT."Availability with Trans.Order" then begin
                        SetLocationFilter2(ValueEntry_LT, PurchLine_LT, SalesLine_LT, PosAdjTransferLocationFilter_L, AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
                        PosAdjTransferLine_LT.CalcSums("Outstanding Qty. (Base)");
                        SetLocationFilter2(ValueEntry_LT, PurchLine_LT, SalesLine_LT, PurchaseLocationFilter_L, AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
                    end;
                    ExpiredOrdersDec_L[Index_L] := PurchLine_LT."Outstanding Qty. (Base)"
                                                   + AdviceLine_LT."Outstanding Quantity (Base)"
                                                   + AssemblyHeader_LT."Remaining Quantity (Base)"
                                                   + ProdOrderLine_LT."Remaining Qty. (Base)"
                                                   + PosAdjTransferLine_LT."Outstanding Qty. (Base)";
                    OnCalculateValuesOnAfterSetExpiredOrdersArray(ExpiredOrdersDec_L, Index_L);
                end;
            until SizeBuffer_PT.Next() = 0;
        end;

        if not AvailDateBuffer_PT.Find('-') then begin
            // kein WE und keine Planung, alle Aufträge vom Bestand abziehen

            SizeBuffer_PT.Reset();
            SizeBuffer_PT.SetCurrentKey("Size Run", Sequence, Size);
            if SizeBuffer_PT.Find('-') then begin
                Index_L := 0;
                repeat
                    Index_L := Index_L + 1;
                    VariantCode_L := GetVariantCode(SalesLine_PT."No.", SalesLine_PT."BET FN Colour", SalesLine_PT."BET FN Size Run", SizeBuffer_PT.Size);

                    if (VariantCode_L <> '') or (DefaultItemHasNoItemVariant(SalesLine_PT."No.") and (Index_L = 1)) then begin

                        SetVariantFilter(ValueEntry_LT, PurchLine_LT, SalesLine_LT, VariantCode_L, AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
                        SetDateFilter(PurchLine_LT, SalesLine_LT, '', AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
                        SetLocationFilter2(ValueEntry_LT, PurchLine_LT, SalesLine_LT, SalesLocationFilter_L, AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
                        SalesLine_LT.CalcSums("Outstanding Qty. (Base)");

                        if FashionSetup_LT."Availability with Assembly Ord" then begin
                            SetLocationFilter2(ValueEntry_LT, PurchLine_LT, SalesLine_LT, AssemblyIngredientLocationFilter_L, AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
                            AssemblyLine_LT.CalcSums("Remaining Quantity (Base)");
                            SetLocationFilter2(ValueEntry_LT, PurchLine_LT, SalesLine_LT, SalesLocationFilter_L, AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
                        end;

                        if FashionSetup_LT."Availability with Prod.Orders" then begin
                            SetLocationFilter2(ValueEntry_LT, PurchLine_LT, SalesLine_LT, ProductionIngredientLocationFilter_L, AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
                            ProdOrderComponent_LT.CalcSums("Remaining Qty. (Base)");
                            SetLocationFilter2(ValueEntry_LT, PurchLine_LT, SalesLine_LT, SalesLocationFilter_L, AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
                        end;

                        if FashionSetup_LT."Availability with Trans.Order" then begin
                            SetLocationFilter2(ValueEntry_LT, PurchLine_LT, SalesLine_LT, NegAdjTransferLocationFilter_L, AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
                            OnBeforeNegAdjTransferLineCalcSums(NegAdjTransferLine_LT);
                            NegAdjTransferLine_LT.CalcSums("Outstanding Qty. (Base)");
                            SetLocationFilter2(ValueEntry_LT, PurchLine_LT, SalesLine_LT, SalesLocationFilter_L, AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
                        end;

                        SalesOrderDec_L[Index_L] := SalesLine_LT."Outstanding Qty. (Base)" +
                          GetQtyFromSalesLineMatrix2(SalesLine_PT."No.", SalesLine_PT."BET FN Colour", SalesLine_PT."BET FN Size Run", SizeBuffer_PT.Size,
                            '', SalesLine_PT."Document No.", SalesLocationFilter_L, CompanyName_P) + AssemblyLine_LT."Remaining Quantity (Base)" + ProdOrderComponent_LT."Remaining Qty. (Base)" + NegAdjTransferLine_LT."Outstanding Qty. (Base)";
                        OnAfterCalcSalesOrderDec(SalesOrderDec_L[Index_L], SalesLine_PT, SalesLine_LT, AssemblyLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, SizeBuffer_PT, SalesLocationFilter_L, '', IsAvailPerLatestShipDate_G);
                        // Verfügbarkeit ohne WE bzw. ohne Wareneingang

                        AvailDec_L[Index_L] := InventoryDec_L[Index_L] - SalesOrderDec_L[Index_L];
                        if AvailDec_L[Index_L] <> 0 then
                            AvailCode_L[Index_L] := Format(AvailDec_L[Index_L]);
                    end;
                until SizeBuffer_PT.Next() = 0;
            end;

            CreateQtyLine(AvailabilityMatrixLineTemp_PT, NextLineNo_P, 1, SalesLine_PT."Shipment Date", EmptyCodeArray_L,
              CalcDate('<-CW>', SalesLine_PT."Shipment Date"), CalcDate('<CW>', SalesLine_PT."Shipment Date"), SalesOrderTxt, SalesLine_PT);
            CreateQtyLine(AvailabilityMatrixLineTemp_PT, NextLineNo_P, 3, SalesLine_PT."Shipment Date", AvailCode_L, 0D, ToDate_P, AvailableTxt,
              SalesLine_PT);
            CreateQtyLine(AvailabilityMatrixLineTemp_PT, NextLineNo_P, 4, SalesLine_PT."Shipment Date", EmptyCodeArray_L,
              0D, ToDate_P, MayBeShippedTxt, SalesLine_PT);
        end else begin
            //erster WE, alles vorher wird aus Bestand gedeckt
            //3. Aufträge (Datum bis einen Tag vor dem ersten WE)
            SizeBuffer_PT.Reset();
            SizeBuffer_PT.SetCurrentKey("Size Run", Sequence, Size);
            if SizeBuffer_PT.Find('-') then begin
                Index_L := 0;
                repeat
                    Index_L := Index_L + 1;
                    VariantCode_L := GetVariantCode(SalesLine_PT."No.", SalesLine_PT."BET FN Colour", SalesLine_PT."BET FN Size Run", SizeBuffer_PT.Size);

                    if (VariantCode_L <> '') or (DefaultItemHasNoItemVariant(SalesLine_PT."No.") and (Index_L = 1)) then begin

                        SetVariantFilter(ValueEntry_LT, PurchLine_LT, SalesLine_LT, VariantCode_L, AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
                        SetDateFilter(PurchLine_LT, SalesLine_LT, StrSubstNo('%1..%2', 0D, AvailDateBuffer_PT.Date - 1), AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
                        SetLocationFilter2(ValueEntry_LT, PurchLine_LT, SalesLine_LT, SalesLocationFilter_L, AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
                        SalesLine_LT.CalcSums("Outstanding Qty. (Base)");

                        if FashionSetup_LT."Availability with Assembly Ord" then begin
                            SetLocationFilter2(ValueEntry_LT, PurchLine_LT, SalesLine_LT, AssemblyIngredientLocationFilter_L, AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
                            AssemblyLine_LT.CalcSums("Remaining Quantity (Base)");
                            SetLocationFilter2(ValueEntry_LT, PurchLine_LT, SalesLine_LT, SalesLocationFilter_L, AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
                        end;

                        if FashionSetup_LT."Availability with Prod.Orders" then begin
                            SetLocationFilter2(ValueEntry_LT, PurchLine_LT, SalesLine_LT, ProductionIngredientLocationFilter_L, AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
                            ProdOrderComponent_LT.CalcSums("Remaining Qty. (Base)");
                            SetLocationFilter2(ValueEntry_LT, PurchLine_LT, SalesLine_LT, SalesLocationFilter_L, AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
                        end;

                        if FashionSetup_LT."Availability with Trans.Order" then begin
                            SetLocationFilter2(ValueEntry_LT, PurchLine_LT, SalesLine_LT, NegAdjTransferLocationFilter_L, AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
                            OnBeforeNegAdjTransferLineCalcSums(NegAdjTransferLine_LT);
                            NegAdjTransferLine_LT.CalcSums("Outstanding Qty. (Base)");
                            SetLocationFilter2(ValueEntry_LT, PurchLine_LT, SalesLine_LT, SalesLocationFilter_L, AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
                        end;

                        SalesOrderDec_L[Index_L] := SalesLine_LT."Outstanding Qty. (Base)" +
                          GetQtyFromSalesLineMatrix2(SalesLine_PT."No.", SalesLine_PT."BET FN Colour", SalesLine_PT."BET FN Size Run", SizeBuffer_PT.Size,
                            StrSubstNo('%1..%2', 0D, AvailDateBuffer_PT.Date - 1), SalesLine_PT."Document No.", SalesLocationFilter_L,
                            CompanyName_P) + AssemblyLine_LT."Remaining Quantity (Base)" + ProdOrderComponent_LT."Remaining Qty. (Base)" + NegAdjTransferLine_LT."Outstanding Qty. (Base)";

                        OnAfterCalcSalesOrderDec(SalesOrderDec_L[Index_L], SalesLine_PT, SalesLine_LT, AssemblyLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, SizeBuffer_PT, SalesLocationFilter_L, StrSubstNo('%1..%2', 0D, AvailDateBuffer_PT.Date - 1), IsAvailPerLatestShipDate_G);
                        // 4. Verfügbarkeit aus Bestand
                        AvailDec_L[Index_L] := InventoryDec_L[Index_L] - SalesOrderDec_L[Index_L];
                        if AvailDec_L[Index_L] <> 0 then
                            AvailCode_L[Index_L] := Format(AvailDec_L[Index_L]);
                    end;
                until SizeBuffer_PT.Next() = 0;
            end;

            FromDate1_L := 0D;
            FirstReceipt_L := true;
            NewCalculated_L := false;
            repeat
                if FirstReceipt_L then begin
                    CreateQtyLine(AvailabilityMatrixLineTemp_PT, NextLineNo_P, 1, SalesLine_PT."Shipment Date", EmptyCodeArray_L,
                      CalcDate('<-CW>', SalesLine_PT."Shipment Date"), CalcDate('<CW>', SalesLine_PT."Shipment Date"), SalesOrderTxt, SalesLine_PT);

                    if FromDate1_L = 0D then begin
                        CreateQtyLine(AvailabilityMatrixLineTemp_PT, NextLineNo_P, 3, SalesLine_PT."Shipment Date", AvailCode_L, FromDate1_L,
                          AvailDateBuffer_PT.Date - 1, AvailableTxt, SalesLine_PT);
                        CreateQtyLine(AvailabilityMatrixLineTemp_PT, NextLineNo_P, 4, SalesLine_PT."Shipment Date", EmptyCodeArray_L,
                          FromDate1_L, AvailDateBuffer_PT.Date - 1, MayBeShippedTxt, SalesLine_PT);
                    end else begin
                        CreateQtyLine(AvailabilityMatrixLineTemp_PT, NextLineNo_P, 3, ToDate_P - 2, AvailCode_L, FromDate1_L,
                          AvailDateBuffer_PT.Date - 1, AvailableTxt, SalesLine_PT);
                        CreateQtyLine(AvailabilityMatrixLineTemp_PT, NextLineNo_P, 4, ToDate_P - 2, EmptyCodeArray_L,
                          FromDate1_L, AvailDateBuffer_PT.Date - 1, MayBeShippedTxt, SalesLine_PT);
                    end;

                    FirstReceipt_L := false;
                    FromDate1_L := AvailDateBuffer_PT.Date;
                end else begin
                    if NewCalculated_L then begin
                        CreateQtyLine(AvailabilityMatrixLineTemp_PT, NextLineNo_P, 3, FromDate1_L + 4, AvailCode_L, FromDate1_L, ToDate_P, AvailableTxt,
                          SalesLine_PT);
                        CreateQtyLine(AvailabilityMatrixLineTemp_PT, NextLineNo_P, 4, FromDate1_L + 4, EmptyCodeArray_L, FromDate1_L, ToDate_P, MayBeShippedTxt,
                          SalesLine_PT);
                        FromDate1_L := FromDate2_L;
                    end;
                    if ToDate_P < AvailDateBuffer_PT.Date - 1 then begin
                        ToDate_P := AvailDateBuffer_PT.Date - 1;
                        Clear(AvailDec_L);
                        Clear(SalesOrderDec_L);
                        Clear(OrderDec_L);
                        Clear(AvailCode_L);
                        // 3. Aufträge und Orders
                        SizeBuffer_PT.Reset();
                        SizeBuffer_PT.SetCurrentKey("Size Run", Sequence, Size);
                        if SizeBuffer_PT.Find('-') then begin
                            Index_L := 0;
                            repeat
                                Index_L := Index_L + 1;
                                VariantCode_L := GetVariantCode(SalesLine_PT."No.", SalesLine_PT."BET FN Colour", SalesLine_PT."BET FN Size Run", SizeBuffer_PT.Size);

                                if (VariantCode_L <> '') or (DefaultItemHasNoItemVariant(SalesLine_PT."No.") and (Index_L = 1)) then begin
                                    SetVariantFilter(ValueEntry_LT, PurchLine_LT, SalesLine_LT, VariantCode_L, AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
                                    SetDateFilter(PurchLine_LT, SalesLine_LT, StrSubstNo('%1..%2', FromDate1_L, ToDate_P), AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
                                    SetLocationFilter2(ValueEntry_LT, PurchLine_LT, SalesLine_LT, SalesLocationFilter_L, AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
                                    SalesLine_LT.CalcSums("Outstanding Qty. (Base)");

                                    if FashionSetup_LT."Availability with Assembly Ord" then begin
                                        SetLocationFilter2(ValueEntry_LT, PurchLine_LT, SalesLine_LT, AssemblyIngredientLocationFilter_L, AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
                                        AssemblyLine_LT.CalcSums("Remaining Quantity (Base)");
                                        SetLocationFilter2(ValueEntry_LT, PurchLine_LT, SalesLine_LT, SalesLocationFilter_L, AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
                                    end;

                                    if FashionSetup_LT."Availability with Prod.Orders" then begin
                                        SetLocationFilter2(ValueEntry_LT, PurchLine_LT, SalesLine_LT, ProductionIngredientLocationFilter_L, AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
                                        ProdOrderComponent_LT.CalcSums("Remaining Qty. (Base)");
                                        SetLocationFilter2(ValueEntry_LT, PurchLine_LT, SalesLine_LT, SalesLocationFilter_L, AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
                                    end;

                                    if FashionSetup_LT."Availability with Trans.Order" then begin
                                        SetLocationFilter2(ValueEntry_LT, PurchLine_LT, SalesLine_LT, NegAdjTransferLocationFilter_L, AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
                                        OnBeforeNegAdjTransferLineCalcSums(NegAdjTransferLine_LT);
                                        NegAdjTransferLine_LT.CalcSums("Outstanding Qty. (Base)");
                                        SetLocationFilter2(ValueEntry_LT, PurchLine_LT, SalesLine_LT, SalesLocationFilter_L, AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
                                    end;

                                    SetLocationFilter2(ValueEntry_LT, PurchLine_LT, SalesLine_LT, PurchaseLocationFilter_L, AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
                                    PurchLine_LT.CalcSums("Outstanding Qty. (Base)");

                                    AdviceLine_LT.CalcSums("Outstanding Quantity (Base)");

                                    if FashionSetup_LT."Availability with Assembly Ord" then begin
                                        SetLocationFilter2(ValueEntry_LT, PurchLine_LT, SalesLine_LT, AssemblyModelLocationFilter_L, AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
                                        AssemblyHeader_LT.CalcSums("Remaining Quantity (Base)");
                                        SetLocationFilter2(ValueEntry_LT, PurchLine_LT, SalesLine_LT, PurchaseLocationFilter_L, AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
                                    end;

                                    if FashionSetup_LT."Availability with Prod.Orders" then begin
                                        SetLocationFilter2(ValueEntry_LT, PurchLine_LT, SalesLine_LT, ProductionModelLocationFilter_L, AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
                                        ProdOrderLine_LT.CalcSums("Remaining Qty. (Base)");
                                        SetLocationFilter2(ValueEntry_LT, PurchLine_LT, SalesLine_LT, PurchaseLocationFilter_L, AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
                                    end;

                                    if FashionSetup_LT."Availability with Trans.Order" then begin
                                        SetLocationFilter2(ValueEntry_LT, PurchLine_LT, SalesLine_LT, PosAdjTransferLocationFilter_L, AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
                                        PosAdjTransferLine_LT.CalcSums("Outstanding Qty. (Base)");
                                        SetLocationFilter2(ValueEntry_LT, PurchLine_LT, SalesLine_LT, PurchaseLocationFilter_L, AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
                                    end;

                                    SalesOrderDec_L[Index_L] := SalesLine_LT."Outstanding Qty. (Base)" +
                                      GetQtyFromSalesLineMatrix2(SalesLine_PT."No.", SalesLine_PT."BET FN Colour", SalesLine_PT."BET FN Size Run", SizeBuffer_PT.Size,
                                        StrSubstNo('%1..%2', FromDate1_L, ToDate_P), SalesLine_PT."Document No.", SalesLocationFilter_L,
                                        CompanyName_P) + AssemblyLine_LT."Remaining Quantity (Base)" + ProdOrderComponent_LT."Remaining Qty. (Base)" + NegAdjTransferLine_LT."Outstanding Qty. (Base)";
                                    OnAfterCalcSalesOrderDec(SalesOrderDec_L[Index_L], SalesLine_PT, SalesLine_LT, AssemblyLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, SizeBuffer_PT, SalesLocationFilter_L, StrSubstNo('%1..%2', FromDate1_L, ToDate_P), IsAvailPerLatestShipDate_G);
                                    OrderDec_L[Index_L] := PurchLine_LT."Outstanding Qty. (Base)"
                                                           + AdviceLine_LT."Outstanding Quantity (Base)"
                                                           + AssemblyHeader_LT."Remaining Quantity (Base)"
                                                           + ProdOrderLine_LT."Remaining Qty. (Base)"
                                                           + PosAdjTransferLine_LT."Outstanding Qty. (Base)";

                                    // 4. Verfügbarkeit
                                    if FromDate1_L = NextWeek_P then begin
                                        if FullAvailDate_P <> NextWeek_P then
                                            AvailDec_L[Index_L] := ExpiredOrdersDec_L[Index_L] + OrderDec_L[Index_L] - SalesOrderDec_L[Index_L]
                                        else
                                            AvailDec_L[Index_L] := 999999;
                                    end else
                                        if FullAvailDate_P <> NextWeek_P then
                                            AvailDec_L[Index_L] := OrderDec_L[Index_L] - SalesOrderDec_L[Index_L]
                                        else
                                            AvailDec_L[Index_L] := 999999;
                                    if AvailDec_L[Index_L] <> 0 then
                                        AvailCode_L[Index_L] := Format(AvailDec_L[Index_L]);
                                    NewCalculated_L := true;
                                end;
                            until SizeBuffer_PT.Next() = 0;
                        end;
                        FromDate2_L := AvailDateBuffer_PT.Date;
                    end;
                end;
            until AvailDateBuffer_PT.Next() = 0;

            // Einfügen voletzter We
            if NewCalculated_L then begin
                CreateQtyLine(AvailabilityMatrixLineTemp_PT, NextLineNo_P, 3, FromDate1_L + 4, AvailCode_L, FromDate1_L, ToDate_P, AvailableTxt,
                  SalesLine_PT);
                CreateQtyLine(AvailabilityMatrixLineTemp_PT, NextLineNo_P, 4, FromDate1_L + 4, EmptyCodeArray_L, FromDate1_L, ToDate_P, MayBeShippedTxt,
                  SalesLine_PT);

            end;
            // nach letztem WE
            Clear(AvailDec_L);
            Clear(SalesOrderDec_L);
            Clear(OrderDec_L);
            Clear(AvailCode_L);
            FromDate1_L := AvailDateBuffer_PT.Date;
            SetDateFilter(PurchLine_LT, SalesLine_LT, StrSubstNo('>=%1', FromDate1_L), AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);

            SizeBuffer_PT.Reset();
            SizeBuffer_PT.SetCurrentKey("Size Run", Sequence, Size);
            if SizeBuffer_PT.Find('-') then begin
                Index_L := 0;
                repeat
                    Index_L := Index_L + 1;
                    VariantCode_L := GetVariantCode(SalesLine_PT."No.", SalesLine_PT."BET FN Colour", SalesLine_PT."BET FN Size Run", SizeBuffer_PT.Size);

                    if (VariantCode_L <> '') or (DefaultItemHasNoItemVariant(SalesLine_PT."No.") and (Index_L = 1)) then begin
                        SetVariantFilter(ValueEntry_LT, PurchLine_LT, SalesLine_LT, VariantCode_L, AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
                        SetLocationFilter2(ValueEntry_LT, PurchLine_LT, SalesLine_LT, SalesLocationFilter_L, AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
                        SalesLine_LT.CalcSums("Outstanding Qty. (Base)");

                        if FashionSetup_LT."Availability with Assembly Ord" then begin
                            SetLocationFilter2(ValueEntry_LT, PurchLine_LT, SalesLine_LT, AssemblyIngredientLocationFilter_L, AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
                            AssemblyLine_LT.CalcSums("Remaining Quantity (Base)");
                            SetLocationFilter2(ValueEntry_LT, PurchLine_LT, SalesLine_LT, SalesLocationFilter_L, AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
                        end;
                        if FashionSetup_LT."Availability with Prod.Orders" then begin
                            SetLocationFilter2(ValueEntry_LT, PurchLine_LT, SalesLine_LT, ProductionIngredientLocationFilter_L, AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
                            ProdOrderComponent_LT.CalcSums("Remaining Qty. (Base)");
                            SetLocationFilter2(ValueEntry_LT, PurchLine_LT, SalesLine_LT, SalesLocationFilter_L, AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
                        end;
                        if FashionSetup_LT."Availability with Trans.Order" then begin
                            SetLocationFilter2(ValueEntry_LT, PurchLine_LT, SalesLine_LT, NegAdjTransferLocationFilter_L, AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
                            OnBeforeNegAdjTransferLineCalcSums(NegAdjTransferLine_LT);
                            NegAdjTransferLine_LT.CalcSums("Outstanding Qty. (Base)");
                            SetLocationFilter2(ValueEntry_LT, PurchLine_LT, SalesLine_LT, SalesLocationFilter_L, AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
                        end;

                        SetLocationFilter2(ValueEntry_LT, PurchLine_LT, SalesLine_LT, PurchaseLocationFilter_L, AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
                        PurchLine_LT.CalcSums("Outstanding Qty. (Base)");

                        AdviceLine_LT.CalcSums("Outstanding Quantity (Base)");

                        if FashionSetup_LT."Availability with Assembly Ord" then begin
                            SetLocationFilter2(ValueEntry_LT, PurchLine_LT, SalesLine_LT, AssemblyModelLocationFilter_L, AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
                            AssemblyHeader_LT.CalcSums("Remaining Quantity (Base)");
                            SetLocationFilter2(ValueEntry_LT, PurchLine_LT, SalesLine_LT, PurchaseLocationFilter_L, AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
                        end;

                        if FashionSetup_LT."Availability with Prod.Orders" then begin
                            SetLocationFilter2(ValueEntry_LT, PurchLine_LT, SalesLine_LT, ProductionModelLocationFilter_L, AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
                            ProdOrderLine_LT.CalcSums("Remaining Qty. (Base)");
                            SetLocationFilter2(ValueEntry_LT, PurchLine_LT, SalesLine_LT, PurchaseLocationFilter_L, AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
                        end;

                        if FashionSetup_LT."Availability with Trans.Order" then begin
                            SetLocationFilter2(ValueEntry_LT, PurchLine_LT, SalesLine_LT, PosAdjTransferLocationFilter_L, AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
                            PosAdjTransferLine_LT.CalcSums("Outstanding Qty. (Base)");
                            SetLocationFilter2(ValueEntry_LT, PurchLine_LT, SalesLine_LT, PurchaseLocationFilter_L, AdviceLine_LT, AssemblyHeader_LT, AssemblyLine_LT, ProdOrderLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
                        end;

                        SalesOrderDec_L[Index_L] := SalesLine_LT."Outstanding Qty. (Base)" +
                          GetQtyFromSalesLineMatrix2(SalesLine_PT."No.", SalesLine_PT."BET FN Colour", SalesLine_PT."BET FN Size Run", SizeBuffer_PT.Size,
                            StrSubstNo('>=%1', FromDate1_L), SalesLine_PT."Document No.", SalesLocationFilter_L,
                            CompanyName_P) + AssemblyLine_LT."Remaining Quantity (Base)" + ProdOrderComponent_LT."Remaining Qty. (Base)" + NegAdjTransferLine_LT."Outstanding Qty. (Base)";
                        OnAfterCalcSalesOrderDec(SalesOrderDec_L[Index_L], SalesLine_PT, SalesLine_LT, AssemblyLine_LT, ProdOrderComponent_LT, NegAdjTransferLine_LT, SizeBuffer_PT, SalesLocationFilter_L, StrSubstNo('>=%1', FromDate1_L), IsAvailPerLatestShipDate_G);
                        OrderDec_L[Index_L] := PurchLine_LT."Outstanding Qty. (Base)"
                                               + AdviceLine_LT."Outstanding Quantity (Base)"
                                               + AssemblyHeader_LT."Remaining Quantity (Base)"
                                               + ProdOrderLine_LT."Remaining Qty. (Base)"
                                               + PosAdjTransferLine_LT."Outstanding Qty. (Base)";

                        // 4. Verfügbarkeit
                        if AvailDateBuffer_PT.Date = NextWeek_P then
                            AvailDec_L[Index_L] := ExpiredOrdersDec_L[Index_L] + OrderDec_L[Index_L] - SalesOrderDec_L[Index_L]
                        else
                            AvailDec_L[Index_L] := OrderDec_L[Index_L] - SalesOrderDec_L[Index_L];
                        if AvailDateBuffer_PT.Date = FullAvailDate_P then
                            AvailDec_L[Index_L] := 999999;

                        if AvailDec_L[Index_L] <> 0 then
                            AvailCode_L[Index_L] := Format(AvailDec_L[Index_L]);
                    end;
                until SizeBuffer_PT.Next() = 0;
            end;
            if PlanCode_P = '' then begin
                CreateQtyLine(AvailabilityMatrixLineTemp_PT, NextLineNo_P, 3, FromDate1_L + 4, AvailCode_L, FromDate1_L, 0D, AvailableTxt,
                  SalesLine_PT);
                CreateQtyLine(AvailabilityMatrixLineTemp_PT, NextLineNo_P, 4, FromDate1_L + 4, EmptyCodeArray_L, FromDate1_L, 0D, MayBeShippedTxt,
                  SalesLine_PT);
            end else begin
                CreateQtyLine(AvailabilityMatrixLineTemp_PT, NextLineNo_P, 3, FromDate1_L + 4, AvailCode_L, FromDate1_L, 0D,
                  PlanCode_P + ' ' + AvailabilityByPlanTxt, SalesLine_PT);

                CreateQtyLine(AvailabilityMatrixLineTemp_PT, NextLineNo_P, 4, FromDate1_L + 4, EmptyCodeArray_L, FromDate1_L, 0D,
                  PlanCode_P + ' ' + ToShipFromPlanTxt, SalesLine_PT);

            end;
        end;
    end;

    procedure CreateQtyLine(var AvailabilityMatrixLine_PT: Record "BET FN Availability Matrix Ln"; var NextLineNo_P: Integer; TypeOfLine_P: Integer; LineDate_P: Date; QtyArray_P: array[40] of Code[10]; FromDate_P: Date; ToDate_P: Date; Description_P: Text[50]; SalesLine_PT: Record "Sales Line")
    var
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        Item_LT: Record Item;
        DecimalBuffer_L: Decimal;
        Index_L: Integer;
    begin
        AvailabilityMatrixLine_PT.Init();
        AvailabilityMatrixLine_PT."Line Type" := TypeOfLine_P;
        AvailabilityMatrixLine_PT.Date := LineDate_P;
        AvailabilityMatrixLine_PT.Text := Description_P;
        AvailabilityMatrixLine_PT."Item No." := SalesLine_PT."No.";
        AvailabilityMatrixLine_PT."Item No. 2" := SalesLine_PT."BET FN No 2";
        AvailabilityMatrixLine_PT."Size Run" := SalesLine_PT."BET FN Size Run";
        AvailabilityMatrixLine_PT.Colour := SalesLine_PT."BET FN Colour";

        Item_LT.Get(AvailabilityMatrixLine_PT."Item No.");
        AvailabilityMatrixLine_PT.Description := Item_LT.Description;

        if Item_LT."BET FN Identification Nos Type" <> Item_LT."BET FN Identification Nos Type"::Default then begin
            ColoursAssigned_LT.Get(AvailabilityMatrixLine_PT."Item No.", AvailabilityMatrixLine_PT.Colour);
            AvailabilityMatrixLine_PT."Description 2" := ColoursAssigned_LT."Colour Description";
        end;

        AvailabilityMatrixLine_PT."Line No." := NextLineNo_P;
        NextLineNo_P := NextLineNo_P + 10000;

        AvailabilityMatrixLine_PT."Source Type" := AvailabilityMatrixLine_PT."Source Type"::"Sales Order";
        AvailabilityMatrixLine_PT."Source Document Type" := SalesLine_PT."Document Type";
        AvailabilityMatrixLine_PT."Source Document No." := SalesLine_PT."Document No.";
        AvailabilityMatrixLine_PT."Assigned Sales Line No." := SalesLine_PT."Line No.";
        AvailabilityMatrixLine_PT."Field 1" := QtyArray_P[1];
        AvailabilityMatrixLine_PT."Field 2" := QtyArray_P[2];
        AvailabilityMatrixLine_PT."Field 3" := QtyArray_P[3];
        AvailabilityMatrixLine_PT."Field 4" := QtyArray_P[4];
        AvailabilityMatrixLine_PT."Field 5" := QtyArray_P[5];
        AvailabilityMatrixLine_PT."Field 6" := QtyArray_P[6];
        AvailabilityMatrixLine_PT."Field 7" := QtyArray_P[7];
        AvailabilityMatrixLine_PT."Field 8" := QtyArray_P[8];
        AvailabilityMatrixLine_PT."Field 9" := QtyArray_P[9];
        AvailabilityMatrixLine_PT."Field 10" := QtyArray_P[10];
        AvailabilityMatrixLine_PT."Field 11" := QtyArray_P[11];
        AvailabilityMatrixLine_PT."Field 12" := QtyArray_P[12];
        AvailabilityMatrixLine_PT."Field 13" := QtyArray_P[13];
        AvailabilityMatrixLine_PT."Field 14" := QtyArray_P[14];
        AvailabilityMatrixLine_PT."Field 15" := QtyArray_P[15];
        AvailabilityMatrixLine_PT."Field 16" := QtyArray_P[16];
        AvailabilityMatrixLine_PT."Field 17" := QtyArray_P[17];
        AvailabilityMatrixLine_PT."Field 18" := QtyArray_P[18];
        AvailabilityMatrixLine_PT."Field 19" := QtyArray_P[19];
        AvailabilityMatrixLine_PT."Field 20" := QtyArray_P[20];
        AvailabilityMatrixLine_PT."Field 21" := QtyArray_P[21];
        AvailabilityMatrixLine_PT."Field 22" := QtyArray_P[22];
        AvailabilityMatrixLine_PT."Field 23" := QtyArray_P[23];
        AvailabilityMatrixLine_PT."Field 24" := QtyArray_P[24];
        AvailabilityMatrixLine_PT."Field 25" := QtyArray_P[25];
        AvailabilityMatrixLine_PT."Field 26" := QtyArray_P[26];
        AvailabilityMatrixLine_PT."Field 27" := QtyArray_P[27];
        AvailabilityMatrixLine_PT."Field 28" := QtyArray_P[28];
        AvailabilityMatrixLine_PT."Field 29" := QtyArray_P[29];
        AvailabilityMatrixLine_PT."Field 30" := QtyArray_P[30];
        AvailabilityMatrixLine_PT."Field 31" := QtyArray_P[31];
        AvailabilityMatrixLine_PT."Field 32" := QtyArray_P[32];
        AvailabilityMatrixLine_PT."Field 33" := QtyArray_P[33];
        AvailabilityMatrixLine_PT."Field 34" := QtyArray_P[34];
        AvailabilityMatrixLine_PT."Field 35" := QtyArray_P[35];
        AvailabilityMatrixLine_PT."Field 36" := QtyArray_P[36];
        AvailabilityMatrixLine_PT."Field 37" := QtyArray_P[37];
        AvailabilityMatrixLine_PT."Field 38" := QtyArray_P[38];
        AvailabilityMatrixLine_PT."Field 39" := QtyArray_P[39];
        AvailabilityMatrixLine_PT."Field 40" := QtyArray_P[40];

        AvailabilityMatrixLine_PT."Start Date" := FromDate_P;
        AvailabilityMatrixLine_PT."End Date" := ToDate_P;
        AvailabilityMatrixLine_PT."Additional Date Line" := true;

        if AvailabilityMatrixLine_PT."Line Type" = AvailabilityMatrixLine_PT."Line Type"::Available then
            for Index_L := 1 to ArrayLen(QtyArray_P) do begin
                if not Evaluate(DecimalBuffer_L, QtyArray_P[Index_L]) then
                    DecimalBuffer_L := 0;

                if DecimalBuffer_L < 0 then begin
                    AvailabilityMatrixLine_PT.Negative := true;
                    Index_L := ArrayLen(QtyArray_P);
                end;
            end;

        AvailabilityMatrixLine_PT.Plan := AvailabilityMatrixLine_PT.Text = PlanTxt;
        AvailabilityMatrixLine_PT.Insert();
    end;

    procedure CopyAvailabilityMatrixLineTemp(var CopyFromRecord_PT: Record "BET FN Availability Matrix Ln"; var CopyToRecord_PT: Record "BET FN Availability Matrix Ln")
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

    procedure SumAvailability(var AvailabilityMatrixLine_PT: Record "BET FN Availability Matrix Ln"; SizeCode_P: Code[10])
    var
        TempAMLineAvail_LTT: Record "BET FN Availability Matrix Ln" temporary;
        TempAMLineOrder_LTT: Record "BET FN Availability Matrix Ln" temporary;
        TempAMLinePrev_LTT: Record "BET FN Availability Matrix Ln" temporary;
        RecRefAvail_LTR: RecordRef;
        RecRefPrev_LTR: RecordRef;
        RecRefWrite_LTR: RecordRef;
        FieldRefAvail_LFR: FieldRef;
        FieldRefPrev_LFR: FieldRef;
        FieldRefWrite_LFR: FieldRef;
        Amount_L: Decimal;
        PrevAmount_L: Decimal;
        Index_L: Integer;
        LastIndex_L: Integer;
    begin
        CopyAvailabilityMatrixLineTemp(AvailabilityMatrixLine_PT, TempAMLineOrder_LTT);
        CopyAvailabilityMatrixLineTemp(AvailabilityMatrixLine_PT, TempAMLineAvail_LTT);
        CopyAvailabilityMatrixLineTemp(AvailabilityMatrixLine_PT, TempAMLinePrev_LTT);

        if SizeCode_P <> '' then
            LastIndex_L := TempAMLineAvail_LTT.FieldNo("Field 1")
        else
            LastIndex_L := TempAMLineAvail_LTT.FieldNo("Field 40");


        TempAMLineOrder_LTT.Reset();
        TempAMLineOrder_LTT.SetRange("Line Type", TempAMLineOrder_LTT."Line Type"::Order);
        if TempAMLineOrder_LTT.Find('-') then begin
            TempAMLineAvail_LTT.Reset();
            TempAMLineAvail_LTT.SetRange("Line Type", TempAMLineAvail_LTT."Line Type"::Available);
            TempAMLineAvail_LTT.SetFilter("Start Date", '<=%1', TempAMLineOrder_LTT."Start Date");
            if TempAMLineAvail_LTT.FindLast() then begin
                TempAMLinePrev_LTT.Reset();
                TempAMLinePrev_LTT.SetRange("Line Type", TempAMLinePrev_LTT."Line Type"::Available);
                TempAMLinePrev_LTT.SetFilter("Start Date", '<%1', TempAMLineAvail_LTT."Start Date");
                if TempAMLinePrev_LTT.Find('-') then begin
                    repeat

                        TempAMLineAvail_LTT.FindLast();

                        RecRefAvail_LTR.GetTable(TempAMLineAvail_LTT);
                        RecRefPrev_LTR.GetTable(TempAMLinePrev_LTT);

                        for Index_L := TempAMLineAvail_LTT.FieldNo("Field 1") to LastIndex_L do begin
                            FieldRefAvail_LFR := RecRefAvail_LTR.Field(Index_L);
                            FieldRefPrev_LFR := RecRefPrev_LTR.Field(Index_L);

                            if not Evaluate(Amount_L, Format(FieldRefAvail_LFR.Value())) then
                                Amount_L := 0;
                            if not Evaluate(PrevAmount_L, Format(FieldRefPrev_LFR.Value())) then
                                PrevAmount_L := 0;

                            if PrevAmount_L <> 0 then begin
                                Amount_L := Amount_L + PrevAmount_L;
                                PrevAmount_L := 0;

                                FieldRefPrev_LFR.Value(Format(PrevAmount_L));
                                FieldRefAvail_LFR.Value(Format(Amount_L));

                                AvailabilityMatrixLine_PT.Get(TempAMLineAvail_LTT."Source Type", TempAMLineAvail_LTT."Source Document Type",
                                  TempAMLineAvail_LTT."Source Document No.", TempAMLineAvail_LTT."Item No.", TempAMLineAvail_LTT."Size Run",
                                  TempAMLineAvail_LTT.Colour, TempAMLineAvail_LTT."Line No.");
                                RecRefWrite_LTR.GetTable(AvailabilityMatrixLine_PT);
                                FieldRefWrite_LFR := RecRefWrite_LTR.Field(Index_L);
                                FieldRefWrite_LFR.Value := Format(Amount_L);
                                RecRefWrite_LTR.Modify();

                                ModifyTempRecord(AvailabilityMatrixLine_PT, FieldRefWrite_LFR);

                                TempAMLineAvail_LTT := AvailabilityMatrixLine_PT;
                                TempAMLineAvail_LTT.Modify();

                                AvailabilityMatrixLine_PT.Get(TempAMLinePrev_LTT."Source Type", TempAMLinePrev_LTT."Source Document Type",
                                  TempAMLinePrev_LTT."Source Document No.", TempAMLinePrev_LTT."Item No.", TempAMLinePrev_LTT."Size Run",
                                  TempAMLinePrev_LTT.Colour, TempAMLinePrev_LTT."Line No.");
                                RecRefWrite_LTR.GetTable(AvailabilityMatrixLine_PT);
                                FieldRefWrite_LFR := RecRefWrite_LTR.Field(Index_L);
                                FieldRefWrite_LFR.Value := Format(PrevAmount_L);
                                RecRefWrite_LTR.Modify();

                                ModifyTempRecord(AvailabilityMatrixLine_PT, FieldRefWrite_LFR);

                                TempAMLinePrev_LTT := AvailabilityMatrixLine_PT;
                                TempAMLinePrev_LTT.Modify();
                            end;
                        end;
                        RecRefAvail_LTR.Modify();
                        RecRefPrev_LTR.Modify();
                    until TempAMLinePrev_LTT.Next() = 0;

                    AvailabilityMatrixLine_PT.Reset();
                    AvailabilityMatrixLine_PT.SetRange("Line Type", AvailabilityMatrixLine_PT."Line Type"::"To ship");
                    AvailabilityMatrixLine_PT.SetRange("Start Date", TempAMLineAvail_LTT."Start Date");
                    AvailabilityMatrixLine_PT.SetRange("End Date", TempAMLineAvail_LTT."End Date");
                    AvailabilityMatrixLine_PT.Find('-');
                    AvailabilityMatrixLine_PT.Date := TempAMLineOrder_LTT.Date;
                    AvailabilityMatrixLine_PT.Modify();

                    AvailabilityMatrixLine_PT.Reset();
                    AvailabilityMatrixLine_PT.SetRange("Line Type", AvailabilityMatrixLine_PT."Line Type"::Available);
                    AvailabilityMatrixLine_PT.SetRange("Start Date", TempAMLineAvail_LTT."Start Date");
                    AvailabilityMatrixLine_PT.SetRange("End Date", TempAMLineAvail_LTT."End Date");
                    AvailabilityMatrixLine_PT.Find('-');
                    AvailabilityMatrixLine_PT.Date := TempAMLineOrder_LTT.Date;
                    AvailabilityMatrixLine_PT.Modify();
                end;
            end;
        end;

        TempAMLineOrder_LTT.Reset();
        TempAMLineOrder_LTT.DeleteAll();
        TempAMLineAvail_LTT.Reset();
        TempAMLineAvail_LTT.DeleteAll();
        TempAMLinePrev_LTT.Reset();
        TempAMLinePrev_LTT.DeleteAll();
    end;

    procedure CalculateAvailability(var AvailabilityMatrixLine_PT: Record "BET FN Availability Matrix Ln"; SizeCode_P: Code[10])
    var
        TempAMLineAvail_LTT: Record "BET FN Availability Matrix Ln" temporary;
        TempAMLineNext_LTT: Record "BET FN Availability Matrix Ln" temporary;
        TempAMLinePrev_LTT: Record "BET FN Availability Matrix Ln" temporary;
        RecRefAvail_LTR: RecordRef;
        RecRefNext_LTR: RecordRef;
        RecRefPrev_LTR: RecordRef;
        RecRefWrite_LTR: RecordRef;
        FieldRefAvail_LFR: FieldRef;
        FieldRefNext_LFR: FieldRef;
        FieldRefPrev_LFR: FieldRef;
        FieldRefWrite_LFR: FieldRef;
        Amount_L: Decimal;
        NextAmount_L: Decimal;
        PrevAmount_L: Decimal;
        RemainingAmount_L: Decimal;
        Index_L: Integer;
        LastIndex_L: Integer;
    begin
        CopyAvailabilityMatrixLineTemp(AvailabilityMatrixLine_PT, TempAMLineAvail_LTT);
        CopyAvailabilityMatrixLineTemp(AvailabilityMatrixLine_PT, TempAMLinePrev_LTT);
        CopyAvailabilityMatrixLineTemp(AvailabilityMatrixLine_PT, TempAMLineNext_LTT);

        TempAMLineAvail_LTT.Reset();
        TempAMLineAvail_LTT.SetRange("Line Type", TempAMLineAvail_LTT."Line Type"::Available);
        TempAMLinePrev_LTT.Reset();
        TempAMLinePrev_LTT.SetRange("Line Type", TempAMLineAvail_LTT."Line Type"::Available);
        TempAMLineNext_LTT.Reset();
        TempAMLineNext_LTT.SetRange("Line Type", TempAMLineAvail_LTT."Line Type"::Available);

        if SizeCode_P <> '' then
            LastIndex_L := TempAMLineAvail_LTT.FieldNo("Field 1")
        else
            LastIndex_L := TempAMLineAvail_LTT.FieldNo("Field 40");
        //statt:LastIndex_L := TempAMLineAvail_LTT.FieldNo("Field 20");

        if TempAMLineAvail_LTT.Find('-') then
            repeat
                RecRefAvail_LTR.GetTable(TempAMLineAvail_LTT);
                for Index_L := TempAMLineAvail_LTT.FieldNo("Field 1") to LastIndex_L do begin
                    FieldRefAvail_LFR := RecRefAvail_LTR.Field(Index_L);
                    if not Evaluate(Amount_L, Format(FieldRefAvail_LFR.Value())) then
                        Amount_L := 0;
                    if Amount_L < 0 then begin
                        RemainingAmount_L := Amount_L;
                        TempAMLinePrev_LTT.SetFilter(Date, '<%1', TempAMLineAvail_LTT.Date);
                        if TempAMLinePrev_LTT.Find('+') then
                            repeat
                                RecRefPrev_LTR.GetTable(TempAMLinePrev_LTT);
                                FieldRefPrev_LFR := RecRefPrev_LTR.Field(Index_L);
                                if not Evaluate(PrevAmount_L, Format(FieldRefPrev_LFR.Value())) then
                                    PrevAmount_L := 0;
                                if PrevAmount_L > 0 then begin
                                    if PrevAmount_L + RemainingAmount_L > 0 then begin
                                        PrevAmount_L := PrevAmount_L + RemainingAmount_L;
                                        RemainingAmount_L := 0;
                                    end else begin
                                        RemainingAmount_L := PrevAmount_L + RemainingAmount_L;
                                        PrevAmount_L := 0;
                                    end;

                                    AvailabilityMatrixLine_PT.Get(TempAMLineAvail_LTT."Source Type", TempAMLineAvail_LTT."Source Document Type",
                                      TempAMLineAvail_LTT."Source Document No.", TempAMLineAvail_LTT."Item No.", TempAMLineAvail_LTT."Size Run",
                                      TempAMLineAvail_LTT.Colour, TempAMLineAvail_LTT."Line No.");
                                    RecRefWrite_LTR.GetTable(AvailabilityMatrixLine_PT);
                                    FieldRefWrite_LFR := RecRefWrite_LTR.Field(Index_L);
                                    FieldRefWrite_LFR.Value := Format(RemainingAmount_L);
                                    RecRefWrite_LTR.Modify();

                                    ModifyTempRecord(AvailabilityMatrixLine_PT, FieldRefWrite_LFR);

                                    TempAMLineAvail_LTT := AvailabilityMatrixLine_PT;
                                    TempAMLineAvail_LTT.Modify();

                                    TempAMLineNext_LTT.Get(TempAMLineAvail_LTT."Source Type", TempAMLineAvail_LTT."Source Document Type",
                                      TempAMLineAvail_LTT."Source Document No.", TempAMLineAvail_LTT."Item No.", TempAMLineAvail_LTT."Size Run",
                                      TempAMLineAvail_LTT.Colour, TempAMLineAvail_LTT."Line No.");
                                    TempAMLineNext_LTT := AvailabilityMatrixLine_PT;
                                    TempAMLineNext_LTT.Modify();

                                    AvailabilityMatrixLine_PT.Get(TempAMLinePrev_LTT."Source Type", TempAMLinePrev_LTT."Source Document Type",
                                      TempAMLinePrev_LTT."Source Document No.", TempAMLinePrev_LTT."Item No.", TempAMLinePrev_LTT."Size Run",
                                      TempAMLinePrev_LTT.Colour, TempAMLinePrev_LTT."Line No.");
                                    RecRefWrite_LTR.GetTable(AvailabilityMatrixLine_PT);
                                    FieldRefWrite_LFR := RecRefWrite_LTR.Field(Index_L);
                                    FieldRefWrite_LFR.Value := Format(PrevAmount_L);
                                    RecRefWrite_LTR.Modify();

                                    ModifyTempRecord(AvailabilityMatrixLine_PT, FieldRefWrite_LFR);

                                    TempAMLinePrev_LTT := AvailabilityMatrixLine_PT;
                                    TempAMLinePrev_LTT.Modify();

                                    TempAMLineNext_LTT.Get(TempAMLinePrev_LTT."Source Type", TempAMLinePrev_LTT."Source Document Type",
                                      TempAMLinePrev_LTT."Source Document No.", TempAMLinePrev_LTT."Item No.", TempAMLinePrev_LTT."Size Run",
                                      TempAMLinePrev_LTT.Colour, TempAMLinePrev_LTT."Line No.");
                                    TempAMLineNext_LTT := AvailabilityMatrixLine_PT;
                                    TempAMLineNext_LTT.Modify();
                                end;
                            until (RemainingAmount_L = 0) or (TempAMLinePrev_LTT.Next(-1) = 0);
                        if RemainingAmount_L < 0 then begin
                            TempAMLineNext_LTT.SetFilter(Date, '>%1', TempAMLineAvail_LTT.Date);
                            if TempAMLineNext_LTT.Find('-') then
                                repeat
                                    RecRefNext_LTR.GetTable(TempAMLineNext_LTT);
                                    FieldRefNext_LFR := RecRefNext_LTR.Field(Index_L);
                                    if not Evaluate(NextAmount_L, Format(FieldRefNext_LFR.Value())) then
                                        NextAmount_L := 0;
                                    if NextAmount_L > 0 then begin
                                        if NextAmount_L + RemainingAmount_L > 0 then begin
                                            NextAmount_L := NextAmount_L + RemainingAmount_L;
                                            RemainingAmount_L := 0;
                                        end else begin
                                            RemainingAmount_L := NextAmount_L + RemainingAmount_L;
                                            NextAmount_L := 0;
                                        end;

                                        AvailabilityMatrixLine_PT.Get(TempAMLineAvail_LTT."Source Type", TempAMLineAvail_LTT."Source Document Type",
                                          TempAMLineAvail_LTT."Source Document No.", TempAMLineAvail_LTT."Item No.", TempAMLineAvail_LTT."Size Run",
                                          TempAMLineAvail_LTT.Colour, TempAMLineAvail_LTT."Line No.");
                                        RecRefWrite_LTR.GetTable(AvailabilityMatrixLine_PT);
                                        FieldRefWrite_LFR := RecRefWrite_LTR.Field(Index_L);
                                        FieldRefWrite_LFR.Value := Format(RemainingAmount_L);
                                        RecRefWrite_LTR.Modify();

                                        ModifyTempRecord(AvailabilityMatrixLine_PT, FieldRefWrite_LFR);

                                        TempAMLineAvail_LTT := AvailabilityMatrixLine_PT;
                                        TempAMLineAvail_LTT.Modify();

                                        TempAMLinePrev_LTT.Get(TempAMLineAvail_LTT."Source Type", TempAMLineAvail_LTT."Source Document Type",
                                          TempAMLineAvail_LTT."Source Document No.", TempAMLineAvail_LTT."Item No.", TempAMLineAvail_LTT."Size Run",
                                          TempAMLineAvail_LTT.Colour, TempAMLineAvail_LTT."Line No.");
                                        TempAMLinePrev_LTT := AvailabilityMatrixLine_PT;
                                        TempAMLinePrev_LTT.Modify();

                                        AvailabilityMatrixLine_PT.Get(TempAMLineNext_LTT."Source Type", TempAMLineNext_LTT."Source Document Type",
                                          TempAMLineNext_LTT."Source Document No.", TempAMLineNext_LTT."Item No.", TempAMLineNext_LTT."Size Run",
                                          TempAMLineNext_LTT.Colour, TempAMLineNext_LTT."Line No.");
                                        RecRefWrite_LTR.GetTable(AvailabilityMatrixLine_PT);
                                        FieldRefWrite_LFR := RecRefWrite_LTR.Field(Index_L);
                                        FieldRefWrite_LFR.Value := Format(NextAmount_L);
                                        RecRefWrite_LTR.Modify();

                                        ModifyTempRecord(AvailabilityMatrixLine_PT, FieldRefWrite_LFR);

                                        TempAMLineNext_LTT := AvailabilityMatrixLine_PT;
                                        TempAMLineNext_LTT.Modify();

                                        TempAMLinePrev_LTT.Get(TempAMLineNext_LTT."Source Type", TempAMLineNext_LTT."Source Document Type",
                                          TempAMLineNext_LTT."Source Document No.", TempAMLineNext_LTT."Item No.", TempAMLineNext_LTT."Size Run",
                                          TempAMLineNext_LTT.Colour, TempAMLineNext_LTT."Line No.");
                                        TempAMLinePrev_LTT := AvailabilityMatrixLine_PT;
                                        TempAMLinePrev_LTT.Modify();
                                    end;
                                until (RemainingAmount_L = 0) or (TempAMLineNext_LTT.Next() = 0);
                        end;
                    end;
                end;
            until TempAMLineAvail_LTT.Next() = 0;

        TempAMLineAvail_LTT.Reset();
        TempAMLineAvail_LTT.DeleteAll();
        TempAMLinePrev_LTT.Reset();
        TempAMLinePrev_LTT.DeleteAll();
        TempAMLineNext_LTT.Reset();
        TempAMLineNext_LTT.DeleteAll();
    end;

    procedure DeleteEmptyAvailLine(var AvailabilityMatrixLine_PT: Record "BET FN Availability Matrix Ln"; IsEditable_P: Boolean)
    var
        TempAMLineAvail_LTT: Record "BET FN Availability Matrix Ln" temporary;
        TempAMLineShip_LTT: Record "BET FN Availability Matrix Ln" temporary;
    begin
        CopyAvailabilityMatrixLineTemp(AvailabilityMatrixLine_PT, TempAMLineAvail_LTT);
        CopyAvailabilityMatrixLineTemp(AvailabilityMatrixLine_PT, TempAMLineShip_LTT);

        TempAMLineAvail_LTT.Reset();
        TempAMLineAvail_LTT.SetRange("Line Type", TempAMLineAvail_LTT."Line Type"::Available);
        if TempAMLineAvail_LTT.Find('-') then
            repeat
                if TempAMLineAvail_LTT."No Values" then begin
                    TempAMLineShip_LTT.Reset();
                    TempAMLineShip_LTT.SetRange("Line Type", TempAMLineShip_LTT."Line Type"::"To ship");
                    TempAMLineShip_LTT.SetRange("Start Date", TempAMLineAvail_LTT."Start Date");
                    TempAMLineShip_LTT.SetRange("End Date", TempAMLineAvail_LTT."End Date");
                    if TempAMLineShip_LTT.FindFirst() then begin
                        AvailabilityMatrixLine_PT.Get(TempAMLineAvail_LTT."Source Type", TempAMLineAvail_LTT."Source Document Type",
                          TempAMLineAvail_LTT."Source Document No.", TempAMLineAvail_LTT."Item No.", TempAMLineAvail_LTT."Size Run",
                          TempAMLineAvail_LTT.Colour, TempAMLineAvail_LTT."Line No.");
                        AvailabilityMatrixLine_PT.Delete();

                        AvailabilityMatrixLine_PT.Get(TempAMLineShip_LTT."Source Type", TempAMLineShip_LTT."Source Document Type",
                          TempAMLineShip_LTT."Source Document No.", TempAMLineShip_LTT."Item No.", TempAMLineShip_LTT."Size Run",
                          TempAMLineShip_LTT.Colour, TempAMLineShip_LTT."Line No.");
                        AvailabilityMatrixLine_PT.Delete();
                    end;
                end;
            until TempAMLineAvail_LTT.Next() = 0;

        if not IsEditable_P then begin
            AvailabilityMatrixLine_PT.Reset();
            AvailabilityMatrixLine_PT.SetFilter("Line Type", '%1|%2', AvailabilityMatrixLine_PT."Line Type"::"To ship",
              AvailabilityMatrixLine_PT."Line Type"::Order);
            AvailabilityMatrixLine_PT.DeleteAll();
            AvailabilityMatrixLine_PT.Reset();
        end;
    end;

    [Obsolete('#32253 Pending removal - Parameter set to var', '24.2')]
    procedure GetQtyFromSalesLineMatrix(ItemNo_P: Code[20]; ColourCode_P: Code[35]; SizeRunCode_P: Code[10]; SizeCode_P: Code[10]; DateFilter_P: Text[250]; ActiveSalesOrderNo_P: Code[20]; LocationFilter_P: Text[250]; CompanyName_P: Text[30]): Decimal
    var
        Item_LT: Record Item;
        SalesLine_LT: Record "Sales Line";
        IsHandled: Boolean;
        VariantCode_L: Code[10];
        DecimalSumBuffer_L: Decimal;
    begin
#pragma warning disable AL0432
        OnBeforeGetQtyFromSalesLineMatrix(ItemNo_P, ColourCode_P, SizeRunCode_P, SizeCode_P, DateFilter_P, ActiveSalesOrderNo_P, LocationFilter_P, CompanyName_P, IsAvailPerLatestShipDate_G, DecimalSumBuffer_L, IsHandled);
#pragma warning restore AL0432
        OnBeforeGetQtyFromSalesLineMatrix2(ItemNo_P, ColourCode_P, SizeRunCode_P, SizeCode_P, DateFilter_P, ActiveSalesOrderNo_P, LocationFilter_P, CompanyName_P, IsAvailPerLatestShipDate_G, DecimalSumBuffer_L, IsHandled);
        if IsHandled then
            exit(DecimalSumBuffer_L);

        Item_LT.Get(ItemNo_P);
        if (SizeCode_P = '') and (not DefaultItemHasNoItemVariant(ItemNo_P)) then
            exit(0);

        if ActiveSalesOrderNo_P <> '' then begin
            SalesLine_LT.Reset();
            SalesLine_LT.SetCurrentKey("No.", "Variant Code", "Location Code", "Shipment Date");
            SalesLine_LT.SetRange("Document Type", SalesLine_LT."Document Type"::Order);
            SalesLine_LT.SetRange("Document No.", ActiveSalesOrderNo_P);
            SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
            SalesLine_LT.SetRange("No.", ItemNo_P);

            VariantCode_L := GetVariantCode(ItemNo_P, ColourCode_P, SizeRunCode_P, SizeCode_P);
            SalesLine_LT.SetRange("Variant Code", VariantCode_L);

            if IsAvailPerLatestShipDate_G then
                SalesLine_LT.SetFilter("BET FN Latest Shipment Date", DateFilter_P)
            else
                SalesLine_LT.SetFilter("Shipment Date", DateFilter_P);
            SalesLine_LT.SetFilter("Location Code", LocationFilter_P);
            SalesLine_LT.CalcSums("Outstanding Qty. (Base)");
            DecimalSumBuffer_L := DecimalSumBuffer_L - SalesLine_LT."Outstanding Qty. (Base)";

        end;

        DecimalSumBuffer_L := DecimalSumBuffer_L - GetAllocatedQuantity2(ItemNo_P, ColourCode_P, SizeRunCode_P,
          SizeCode_P, DateFilter_P, LocationFilter_P, CompanyName_P);

        exit(DecimalSumBuffer_L);
    end;

    procedure GetQtyFromSalesLineMatrix2(ItemNo: Code[20]; ColourCode: Code[35]; SizeRunCode: Code[10]; SizeCode: Code[10]; DateFilter: Text; ActiveSalesOrderNo: Code[20]; LocationFilter: Text; CompanyName: Text[30]): Decimal
    var
        Item_LT: Record Item;
        SalesLine_LT: Record "Sales Line";
        IsHandled: Boolean;
        VariantCode_L: Code[10];
        DecimalSumBuffer_L: Decimal;
    begin
        OnBeforeGetQtyFromSalesLineMatrix2(ItemNo, ColourCode, SizeRunCode, SizeCode, DateFilter, ActiveSalesOrderNo, LocationFilter, CompanyName, IsAvailPerLatestShipDate_G, DecimalSumBuffer_L, IsHandled);
        if IsHandled then
            exit(DecimalSumBuffer_L);

        Item_LT.Get(ItemNo);
        if (SizeCode = '') and (not DefaultItemHasNoItemVariant(ItemNo)) then
            exit(0);

        if ActiveSalesOrderNo <> '' then begin
            SalesLine_LT.Reset();
            SalesLine_LT.SetCurrentKey("No.", "Variant Code", "Location Code", "Shipment Date");
            SalesLine_LT.SetRange("Document Type", SalesLine_LT."Document Type"::Order);
            SalesLine_LT.SetRange("Document No.", ActiveSalesOrderNo);
            SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
            SalesLine_LT.SetRange("No.", ItemNo);

            VariantCode_L := GetVariantCode(ItemNo, ColourCode, SizeRunCode, SizeCode);
            SalesLine_LT.SetRange("Variant Code", VariantCode_L);

            if IsAvailPerLatestShipDate_G then
                SalesLine_LT.SetFilter("BET FN Latest Shipment Date", DateFilter)
            else
                SalesLine_LT.SetFilter("Shipment Date", DateFilter);

            SalesLine_LT.SetFilter("Location Code", LocationFilter);
            SalesLine_LT.CalcSums("Outstanding Qty. (Base)");
            DecimalSumBuffer_L := DecimalSumBuffer_L - SalesLine_LT."Outstanding Qty. (Base)";


        end;

        DecimalSumBuffer_L := DecimalSumBuffer_L - GetAllocatedQuantity2(ItemNo, ColourCode, SizeRunCode,
          SizeCode, DateFilter, LocationFilter, CompanyName);

        exit(DecimalSumBuffer_L);
    end;

    procedure GetFirstShpmtDateFromSlsMatrix(CurrentMatrixBuffer_PT: Record "BET FN Matrix Buffer"; var MatrixBuffer_PT: Record "BET FN Matrix Buffer"): Date
    begin
        MatrixBuffer_PT.Reset();
        MatrixBuffer_PT.SetCurrentKey("Item No.", Colour, "Size Run", "Delivery Date");
        MatrixBuffer_PT.SetRange("Item No.", CurrentMatrixBuffer_PT."Item No.");
        MatrixBuffer_PT.SetRange(Colour, CurrentMatrixBuffer_PT.Colour);
        MatrixBuffer_PT.SetRange("Size Run", CurrentMatrixBuffer_PT."Size Run");
        MatrixBuffer_PT.SetRange("Line Type", MatrixBuffer_PT."Line Type"::Quantity);
        MatrixBuffer_PT.FindFirst();

        exit(MatrixBuffer_PT."Delivery Date");
    end;

    procedure SetLastShpmtDate(var SalesHeader_PT: Record "Sales Header")
    var
        SalesLine_LT: Record "Sales Line";
        SalesLineDel_LT: Record "Sales Line";
        LastShipmentDate_L: Date;
    begin
        SalesLine_LT.Reset();
        SalesLine_LT.SetCurrentKey("Document Type", Type, "Shipment Date", "BET FN Division", "BET FN Main Waregroup", "Item Category Code",
          "Location Code", "BET FN Size", "No.", "BET FN Size Run", "BET FN Colour", "Sell-to Customer No.");
        SalesLine_LT.SetRange("Document Type", SalesHeader_PT."Document Type");
        SalesLine_LT.SetRange("Document No.", SalesHeader_PT."No.");
        SalesLine_LT.SetRange(Type, SalesLine_LT.Type::Item);
        if not SalesLine_LT.FindLast() then
            exit;

        LastShipmentDate_L := SalesLine_LT."Shipment Date";

        SalesLine_LT.SetCurrentKey("Document Type", "Document No.", "Line No.");
        SalesLine_LT.FindSet(true);
        repeat
            SalesLineDel_LT.Reset();
            SalesLineDel_LT.SetRange("Document Type", SalesLine_LT."Document Type");
            SalesLineDel_LT.SetRange("Document No.", SalesLine_LT."Document No.");
            SalesLineDel_LT.SetRange(Type, SalesLine_LT.Type);
            SalesLineDel_LT.SetRange("No.", SalesLine_LT."No.");
            SalesLineDel_LT.SetRange("BET FN Size Run", SalesLine_LT."BET FN Size Run");
            SalesLineDel_LT.SetRange("BET FN Colour", SalesLine_LT."BET FN Colour");
            SalesLineDel_LT.SetRange("BET FN Size", SalesLine_LT."BET FN Size");
            SalesLineDel_LT.SetRange("Location Code", SalesLine_LT."Location Code");
            SalesLineDel_LT.SetFilter("Line No.", '<>%1', SalesLine_LT."Line No.");
            if SalesLineDel_LT.FindSet(true) then
                repeat
                    SalesLineDel_LT.TestField("Quantity Shipped", 0);

                    SalesLine_LT.Validate(Quantity, SalesLine_LT.Quantity + SalesLineDel_LT.Quantity);
                    SalesLine_LT.Validate("Shipment Date", LastShipmentDate_L);
                    SalesLine_LT.Modify();

                    SalesLineDel_LT.Delete(true);
                until SalesLineDel_LT.Next() = 0;
        until SalesLine_LT.Next() = 0;
    end;

    procedure ModifyTempRecord(var AvailabilityMatrixLine_PT: Record "BET FN Availability Matrix Ln"; FieldRef_PFR: FieldRef)
    begin
        case FieldRef_PFR.Number() of
            AvailabilityMatrixLine_PT.FieldNo("Field 1"):
                AvailabilityMatrixLine_PT."Field 1" := Format(FieldRef_PFR.Value());
            AvailabilityMatrixLine_PT.FieldNo("Field 2"):
                AvailabilityMatrixLine_PT."Field 2" := Format(FieldRef_PFR.Value());
            AvailabilityMatrixLine_PT.FieldNo("Field 3"):
                AvailabilityMatrixLine_PT."Field 3" := Format(FieldRef_PFR.Value());
            AvailabilityMatrixLine_PT.FieldNo("Field 4"):
                AvailabilityMatrixLine_PT."Field 4" := Format(FieldRef_PFR.Value());
            AvailabilityMatrixLine_PT.FieldNo("Field 5"):
                AvailabilityMatrixLine_PT."Field 5" := Format(FieldRef_PFR.Value());
            AvailabilityMatrixLine_PT.FieldNo("Field 6"):
                AvailabilityMatrixLine_PT."Field 6" := Format(FieldRef_PFR.Value());
            AvailabilityMatrixLine_PT.FieldNo("Field 7"):
                AvailabilityMatrixLine_PT."Field 7" := Format(FieldRef_PFR.Value());
            AvailabilityMatrixLine_PT.FieldNo("Field 8"):
                AvailabilityMatrixLine_PT."Field 8" := Format(FieldRef_PFR.Value());
            AvailabilityMatrixLine_PT.FieldNo("Field 9"):
                AvailabilityMatrixLine_PT."Field 9" := Format(FieldRef_PFR.Value());
            AvailabilityMatrixLine_PT.FieldNo("Field 10"):
                AvailabilityMatrixLine_PT."Field 10" := Format(FieldRef_PFR.Value());
            AvailabilityMatrixLine_PT.FieldNo("Field 11"):
                AvailabilityMatrixLine_PT."Field 11" := Format(FieldRef_PFR.Value());
            AvailabilityMatrixLine_PT.FieldNo("Field 12"):
                AvailabilityMatrixLine_PT."Field 12" := Format(FieldRef_PFR.Value());
            AvailabilityMatrixLine_PT.FieldNo("Field 13"):
                AvailabilityMatrixLine_PT."Field 13" := Format(FieldRef_PFR.Value());
            AvailabilityMatrixLine_PT.FieldNo("Field 14"):
                AvailabilityMatrixLine_PT."Field 14" := Format(FieldRef_PFR.Value());
            AvailabilityMatrixLine_PT.FieldNo("Field 15"):
                AvailabilityMatrixLine_PT."Field 15" := Format(FieldRef_PFR.Value());
            AvailabilityMatrixLine_PT.FieldNo("Field 16"):
                AvailabilityMatrixLine_PT."Field 16" := Format(FieldRef_PFR.Value());
            AvailabilityMatrixLine_PT.FieldNo("Field 17"):
                AvailabilityMatrixLine_PT."Field 17" := Format(FieldRef_PFR.Value());
            AvailabilityMatrixLine_PT.FieldNo("Field 18"):
                AvailabilityMatrixLine_PT."Field 18" := Format(FieldRef_PFR.Value());
            AvailabilityMatrixLine_PT.FieldNo("Field 19"):
                AvailabilityMatrixLine_PT."Field 19" := Format(FieldRef_PFR.Value());
            AvailabilityMatrixLine_PT.FieldNo("Field 20"):
                AvailabilityMatrixLine_PT."Field 20" := Format(FieldRef_PFR.Value());
            AvailabilityMatrixLine_PT.FieldNo("Field 21"):
                AvailabilityMatrixLine_PT."Field 21" := Format(FieldRef_PFR.Value());
            AvailabilityMatrixLine_PT.FieldNo("Field 22"):
                AvailabilityMatrixLine_PT."Field 22" := Format(FieldRef_PFR.Value());
            AvailabilityMatrixLine_PT.FieldNo("Field 23"):
                AvailabilityMatrixLine_PT."Field 23" := Format(FieldRef_PFR.Value());
            AvailabilityMatrixLine_PT.FieldNo("Field 24"):
                AvailabilityMatrixLine_PT."Field 24" := Format(FieldRef_PFR.Value());
            AvailabilityMatrixLine_PT.FieldNo("Field 25"):
                AvailabilityMatrixLine_PT."Field 25" := Format(FieldRef_PFR.Value());
            AvailabilityMatrixLine_PT.FieldNo("Field 26"):
                AvailabilityMatrixLine_PT."Field 26" := Format(FieldRef_PFR.Value());
            AvailabilityMatrixLine_PT.FieldNo("Field 27"):
                AvailabilityMatrixLine_PT."Field 27" := Format(FieldRef_PFR.Value());
            AvailabilityMatrixLine_PT.FieldNo("Field 28"):
                AvailabilityMatrixLine_PT."Field 28" := Format(FieldRef_PFR.Value());
            AvailabilityMatrixLine_PT.FieldNo("Field 29"):
                AvailabilityMatrixLine_PT."Field 29" := Format(FieldRef_PFR.Value());
            AvailabilityMatrixLine_PT.FieldNo("Field 30"):
                AvailabilityMatrixLine_PT."Field 30" := Format(FieldRef_PFR.Value());
            AvailabilityMatrixLine_PT.FieldNo("Field 31"):
                AvailabilityMatrixLine_PT."Field 31" := Format(FieldRef_PFR.Value());
            AvailabilityMatrixLine_PT.FieldNo("Field 32"):
                AvailabilityMatrixLine_PT."Field 32" := Format(FieldRef_PFR.Value());
            AvailabilityMatrixLine_PT.FieldNo("Field 33"):
                AvailabilityMatrixLine_PT."Field 33" := Format(FieldRef_PFR.Value());
            AvailabilityMatrixLine_PT.FieldNo("Field 34"):
                AvailabilityMatrixLine_PT."Field 34" := Format(FieldRef_PFR.Value());
            AvailabilityMatrixLine_PT.FieldNo("Field 35"):
                AvailabilityMatrixLine_PT."Field 35" := Format(FieldRef_PFR.Value());
            AvailabilityMatrixLine_PT.FieldNo("Field 36"):
                AvailabilityMatrixLine_PT."Field 36" := Format(FieldRef_PFR.Value());
            AvailabilityMatrixLine_PT.FieldNo("Field 37"):
                AvailabilityMatrixLine_PT."Field 37" := Format(FieldRef_PFR.Value());
            AvailabilityMatrixLine_PT.FieldNo("Field 38"):
                AvailabilityMatrixLine_PT."Field 38" := Format(FieldRef_PFR.Value());
            AvailabilityMatrixLine_PT.FieldNo("Field 39"):
                AvailabilityMatrixLine_PT."Field 39" := Format(FieldRef_PFR.Value());
            AvailabilityMatrixLine_PT.FieldNo("Field 40"):
                AvailabilityMatrixLine_PT."Field 40" := Format(FieldRef_PFR.Value());
        end;

        AvailabilityMatrixLine_PT.Modify();
    end;

    [Obsolete('#38183 Pending removal - Reason (will be removed on version 29.0)', '26.0')]
    procedure ShowSalesInvoicesFromOrder(SalesOrderNo_P: Code[20])
    var
        SalesInvoiceHeader_LT: Record "Sales Invoice Header";
        TempSalesInvoiceHeader_LTT: Record "Sales Invoice Header" temporary;
        SalesInvoiceLine_LT: Record "Sales Invoice Line";
    begin
        SalesInvoiceLine_LT.Reset();
        SalesInvoiceLine_LT.SetCurrentKey("Order No.", "Order Line No.", "Posting Date");
        SalesInvoiceLine_LT.SetRange("Order No.", SalesOrderNo_P);
        if SalesInvoiceLine_LT.Find('-') then
            repeat
                SalesInvoiceHeader_LT.Get(SalesInvoiceLine_LT."Document No.");
                if not TempSalesInvoiceHeader_LTT.Get(SalesInvoiceHeader_LT."No.") then begin
                    TempSalesInvoiceHeader_LTT.Init();
                    TempSalesInvoiceHeader_LTT.TransferFields(SalesInvoiceHeader_LT);
                    TempSalesInvoiceHeader_LTT.Insert();
                end;
            until SalesInvoiceLine_LT.Next() = 0;

        Page.Run(Page::"Posted Sales Invoices", TempSalesInvoiceHeader_LTT);
    end;

    procedure ShowPostWhsShipFromOrder(SalesOrderNo_P: Code[20])
    var
        PostedWhseShipmentHeader_LT: Record "Posted Whse. Shipment Header";
        TempPostedWhseShipmentHeader_LTT: Record "Posted Whse. Shipment Header" temporary;
        PostedWhseShipmentLine_LT: Record "Posted Whse. Shipment Line";
    begin
        PostedWhseShipmentLine_LT.Reset();
        PostedWhseShipmentLine_LT.SetCurrentKey("Source Type", "Source Subtype", "Source No.");
        PostedWhseShipmentLine_LT.SetRange("Source Type", 37);
        PostedWhseShipmentLine_LT.SetRange("Source Subtype", 1);
        PostedWhseShipmentLine_LT.SetRange("Source No.", SalesOrderNo_P);
        if PostedWhseShipmentLine_LT.Find('-') then
            repeat
                PostedWhseShipmentHeader_LT.Get(PostedWhseShipmentLine_LT."No.");
                if not TempPostedWhseShipmentHeader_LTT.Get(PostedWhseShipmentHeader_LT."No.") then begin
                    TempPostedWhseShipmentHeader_LTT.Init();
                    TempPostedWhseShipmentHeader_LTT.TransferFields(PostedWhseShipmentHeader_LT);
                    TempPostedWhseShipmentHeader_LTT.Insert();
                end;
            until PostedWhseShipmentLine_LT.Next() = 0;

        Page.Run(Page::"Posted Whse. Shipment List", TempPostedWhseShipmentHeader_LTT);
    end;

    procedure ShowSalesOrdersFromInvoice(InvoiceNo_P: Code[20])
    var
        SalesHeader_LT: Record "Sales Header";
        TempSalesHeader_LTT: Record "Sales Header" temporary;
        SalesInvoiceLine_LT: Record "Sales Invoice Line";
    begin
        SalesInvoiceLine_LT.Reset();
        SalesInvoiceLine_LT.SetRange("Document No.", InvoiceNo_P);
        if SalesInvoiceLine_LT.Find('-') then
            repeat
                if SalesHeader_LT.Get(SalesHeader_LT."Document Type"::Order, SalesInvoiceLine_LT."Order No.") then
                    if not TempSalesHeader_LTT.Get(TempSalesHeader_LTT."Document Type"::Order, SalesHeader_LT."No.") then begin
                        TempSalesHeader_LTT.Init();
                        TempSalesHeader_LTT.TransferFields(SalesHeader_LT);
                        TempSalesHeader_LTT.Insert();
                    end;
            until SalesInvoiceLine_LT.Next() = 0;

        Page.Run(Page::"Sales List", TempSalesHeader_LTT);
    end;

    procedure ShowArchSalesOrdersFromInvoice(InvoiceNo_P: Code[20])
    var
        SalesHeaderArchive_LT: Record "Sales Header Archive";
        TempSalesHeaderArchive_LTT: Record "Sales Header Archive" temporary;
        SalesInvoiceLine_LT: Record "Sales Invoice Line";
    begin
        SalesInvoiceLine_LT.Reset();
        SalesInvoiceLine_LT.SetRange("Document No.", InvoiceNo_P);
        if SalesInvoiceLine_LT.Find('-') then
            repeat
                SalesHeaderArchive_LT.Reset();
                SalesHeaderArchive_LT.SetRange("Document Type", SalesHeaderArchive_LT."Document Type"::Order);
                SalesHeaderArchive_LT.SetRange("No.", SalesInvoiceLine_LT."Order No.");
                if SalesHeaderArchive_LT.Find('-') then
                    repeat
                        if not TempSalesHeaderArchive_LTT.Get(TempSalesHeaderArchive_LTT."Document Type"::Order,
                           SalesHeaderArchive_LT."No.", SalesHeaderArchive_LT."Doc. No. Occurrence", SalesHeaderArchive_LT."Version No.")
                        then begin
                            TempSalesHeaderArchive_LTT.Init();
                            TempSalesHeaderArchive_LTT.TransferFields(SalesHeaderArchive_LT);
                            TempSalesHeaderArchive_LTT.Insert();
                        end;
                    until SalesHeaderArchive_LT.Next() = 0;
            until SalesInvoiceLine_LT.Next() = 0;

        Page.Run(Page::"Sales List Archive", TempSalesHeaderArchive_LTT);
    end;

    procedure ShowPurchInvoicesFromOrder(PurchOrderNo_P: Code[20])
    var
        PurchInvoiceHeader_LT: Record "Purch. Inv. Header";
        TempPurchInvoiceHeader_LTT: Record "Purch. Inv. Header" temporary;
        PurchInvoiceLine_LT: Record "Purch. Inv. Line";
    begin
        PurchInvoiceLine_LT.Reset();
        PurchInvoiceLine_LT.SetCurrentKey("Order No.", "Order Line No.", "Posting Date");
        PurchInvoiceLine_LT.SetRange("Order No.", PurchOrderNo_P);
        if PurchInvoiceLine_LT.Find('-') then
            repeat
                PurchInvoiceHeader_LT.Get(PurchInvoiceLine_LT."Document No.");
                if not TempPurchInvoiceHeader_LTT.Get(PurchInvoiceHeader_LT."No.") then begin
                    TempPurchInvoiceHeader_LTT.Init();
                    TempPurchInvoiceHeader_LTT.TransferFields(PurchInvoiceHeader_LT);
                    TempPurchInvoiceHeader_LTT.Insert();
                end;
            until PurchInvoiceLine_LT.Next() = 0;

        Page.Run(Page::"Posted Purchase Invoices", TempPurchInvoiceHeader_LTT);
    end;

    procedure ShowPurchOrdersFromInvoice(InvoiceNo_P: Code[20])
    var
        PurchInvoiceLine_LT: Record "Purch. Inv. Line";
        PurchHeader_LT: Record "Purchase Header";
        TempPurchHeader_LTT: Record "Purchase Header" temporary;
    begin
        PurchInvoiceLine_LT.Reset();
        PurchInvoiceLine_LT.SetRange("Document No.", InvoiceNo_P);
        if PurchInvoiceLine_LT.Find('-') then
            repeat
                if PurchHeader_LT.Get(PurchHeader_LT."Document Type"::Order, PurchInvoiceLine_LT."Order No.") then
                    if not TempPurchHeader_LTT.Get(TempPurchHeader_LTT."Document Type"::Order, PurchHeader_LT."No.") then begin
                        TempPurchHeader_LTT.Init();
                        TempPurchHeader_LTT.TransferFields(PurchHeader_LT);
                        TempPurchHeader_LTT.Insert();
                    end;
            until PurchInvoiceLine_LT.Next() = 0;

        Page.Run(Page::"Purchase List", TempPurchHeader_LTT);
    end;

    procedure ShowArchPurchOrdersFromInvoice(InvoiceNo_P: Code[20])
    var
        PurchInvoiceLine_LT: Record "Purch. Inv. Line";
        PurchHeaderArchive_LT: Record "Purchase Header Archive";
        TempPurchHeaderArchive_LTT: Record "Purchase Header Archive" temporary;
    begin
        PurchInvoiceLine_LT.Reset();
        PurchInvoiceLine_LT.SetRange("Document No.", InvoiceNo_P);
        if PurchInvoiceLine_LT.Find('-') then
            repeat
                PurchHeaderArchive_LT.Reset();
                PurchHeaderArchive_LT.SetRange("Document Type", PurchHeaderArchive_LT."Document Type"::Order);
                PurchHeaderArchive_LT.SetRange("No.", PurchInvoiceLine_LT."Order No.");
                if PurchHeaderArchive_LT.Find('-') then
                    repeat
                        if not TempPurchHeaderArchive_LTT.Get(TempPurchHeaderArchive_LTT."Document Type"::Order,
                           PurchHeaderArchive_LT."No.", PurchHeaderArchive_LT."Doc. No. Occurrence", PurchHeaderArchive_LT."Version No.")
                        then begin
                            TempPurchHeaderArchive_LTT.Init();
                            TempPurchHeaderArchive_LTT.TransferFields(PurchHeaderArchive_LT);
                            TempPurchHeaderArchive_LTT.Insert();
                        end;
                    until PurchHeaderArchive_LT.Next() = 0;
            until PurchInvoiceLine_LT.Next() = 0;

        Page.Run(Page::"Purchase List Archive", TempPurchHeaderArchive_LTT);
    end;

    procedure GetVariantAvailability(ItemVariant_PT: Record "Item Variant"; ShipmentDate_P: Date; LocationCode_P: Code[10]): Decimal
    var
        TempAvailabilityMatrixLine_LTT: Record "BET FN Availability Matrix Ln" temporary;
        FashionSetup_LT: Record "BET FN Fashion Setup";
        SalesLine_LT: Record "Sales Line";
        DecimalBuffer_L: Decimal;
        QtyAvailable_L: Decimal;
    begin
        FashionSetup_LT.Get();

        SalesLine_LT.Init();
        SalesLine_LT."No." := ItemVariant_PT."Item No.";
        SalesLine_LT."BET FN Colour" := ItemVariant_PT."BET FN Colour";
        SalesLine_LT."BET FN Size Run" := ItemVariant_PT."BET FN Size Run";
        SalesLine_LT."Shipment Date" := ShipmentDate_P;
        SalesLine_LT."BET FN Order Season" := FashionSetup_LT."Current Sales Season";
        SalesLine_LT."Location Code" := LocationCode_P;
        SalesLine_LT."Variant Code" := ItemVariant_PT."Code";

        ToSkipSkipCalculation_G := true;

        InitCalculation(SalesLine_LT, TempAvailabilityMatrixLine_LTT, false, ItemVariant_PT."BET FN Size");

        TempAvailabilityMatrixLine_LTT.Reset();
        TempAvailabilityMatrixLine_LTT.SetRange("Line Type", TempAvailabilityMatrixLine_LTT."Line Type"::Available);
        TempAvailabilityMatrixLine_LTT.SetFilter("Start Date", '..%1', ShipmentDate_P);
        if TempAvailabilityMatrixLine_LTT.Find('-') then
            repeat
                if not Evaluate(DecimalBuffer_L, TempAvailabilityMatrixLine_LTT."Field 1") then
                    DecimalBuffer_L := 0;
                QtyAvailable_L := QtyAvailable_L + DecimalBuffer_L;
            until TempAvailabilityMatrixLine_LTT.Next() = 0;

        OnBeforeExitQtyAvailable_GetVariantAvailability(TempAvailabilityMatrixLine_LTT, ItemVariant_PT, ShipmentDate_P, LocationCode_P, QtyAvailable_L);
        exit(QtyAvailable_L);
    end;

    procedure GetVariantAvailabilityForSalesLine(SalesLine_PT: Record "Sales Line"; ItemVariant_PT: Record "Item Variant"; ShipmentDate_P: Date; LocationCode_P: Code[10]): Decimal
    var
        TempAvailabilityMatrixLine_LTT: Record "BET FN Availability Matrix Ln" temporary;
        FashionSetup_LT: Record "BET FN Fashion Setup";
        DecimalBuffer_L: Decimal;
        QtyAvailable_L: Decimal;
    begin
        FashionSetup_LT.Get();

        ToSkipSkipCalculation_G := true;

        InitCalculation(SalesLine_PT, TempAvailabilityMatrixLine_LTT, false, ItemVariant_PT."BET FN Size");

        TempAvailabilityMatrixLine_LTT.Reset();
        TempAvailabilityMatrixLine_LTT.SetRange("Line Type", TempAvailabilityMatrixLine_LTT."Line Type"::Available);
        TempAvailabilityMatrixLine_LTT.SetFilter("Start Date", '..%1', ShipmentDate_P);
        if TempAvailabilityMatrixLine_LTT.Find('-') then
            repeat
                if not Evaluate(DecimalBuffer_L, TempAvailabilityMatrixLine_LTT."Field 1") then
                    DecimalBuffer_L := 0;
                QtyAvailable_L := QtyAvailable_L + DecimalBuffer_L;
            until TempAvailabilityMatrixLine_LTT.Next() = 0;

        exit(QtyAvailable_L);
    end;

    [Obsolete('#32253 Pending removal - Parameter length 250->Inf. ', '24.2')]
    procedure GetAllocatedQuantity(ItemNo_P: Code[20]; ColourCode_P: Code[35]; SizeRunCode_P: Code[10]; SizeCode_P: Code[10]; DateFilter_P: Text[250]; LocationFilter_P: Text[250]; CompanyName_P: Text[30]): Decimal
    var
        Item_LT: Record Item;
        WhseShpmtLine_LT: Record "Warehouse Shipment Line";
    begin
        Item_LT.Get(ItemNo_P);
        if (SizeCode_P = '') and (not DefaultItemHasNoItemVariant(ItemNo_P)) then
            exit(0);

        WhseShpmtLine_LT.Reset();

        if CompanyName_P <> '' then
            WhseShpmtLine_LT.ChangeCompany(CompanyName_P);

        WhseShpmtLine_LT.SetCurrentKey("Item No.", "Location Code", "BET FN Size Run", "BET FN Size", "BET FN Colour", "BET FN Header Status", "Shipment Date");
        WhseShpmtLine_LT.SetRange("Item No.", ItemNo_P);
        WhseShpmtLine_LT.SetRange("BET FN Colour", ColourCode_P);
        WhseShpmtLine_LT.SetRange("BET FN Size Run", SizeRunCode_P);
        WhseShpmtLine_LT.SetFilter("Location Code", LocationFilter_P);

        if Item_LT."BET FN Identification Nos Type" = Item_LT."BET FN Identification Nos Type"::Default then begin
            WhseShpmtLine_LT.SetCurrentKey("Item No.", "Location Code", "Variant Code", "BET FN Header Status", "Shipment Date");
            WhseShpmtLine_LT.SetFilter("Variant Code", SizeCode_P);
        end else
            WhseShpmtLine_LT.SetFilter("BET FN Size", SizeCode_P);

        if DateFilter_P <> '' then
            if IsAvailPerLatestShipDate_G then
                WhseShpmtLine_LT.SetFilter("BET FN Latest Shipment Date", DateFilter_P)
            else
                WhseShpmtLine_LT.SetFilter("Shipment Date", DateFilter_P);

        WhseShpmtLine_LT.CalcSums("Qty. Outstanding");
        exit(WhseShpmtLine_LT."Qty. Outstanding");
    end;

    procedure GetAllocatedQuantity2(ItemNo: Code[20]; ColourCode: Code[35]; SizeRunCode: Code[10]; SizeCode: Code[10]; DateFilter: Text; LocationFilter: Text; CompanyName: Text[30]): Decimal
    var
        Item: Record Item;
        WhseShpmtLine: Record "Warehouse Shipment Line";
    begin
        Item.Get(ItemNo);
        if (SizeCode = '') and (not DefaultItemHasNoItemVariant(ItemNo)) then
            exit(0);

        WhseShpmtLine.Reset();

        if CompanyName <> '' then
            WhseShpmtLine.ChangeCompany(CompanyName);

        WhseShpmtLine.SetCurrentKey("Item No.", "Location Code", "BET FN Size Run", "BET FN Size", "BET FN Colour", "BET FN Header Status", "Shipment Date");
        WhseShpmtLine.SetRange("Item No.", ItemNo);
        WhseShpmtLine.SetRange("BET FN Colour", ColourCode);
        WhseShpmtLine.SetRange("BET FN Size Run", SizeRunCode);
        WhseShpmtLine.SetFilter("Location Code", LocationFilter);

        if Item."BET FN Identification Nos Type" = Item."BET FN Identification Nos Type"::Default then begin
            WhseShpmtLine.SetCurrentKey("Item No.", "Location Code", "Variant Code", "BET FN Header Status", "Shipment Date");
            WhseShpmtLine.SetFilter("Variant Code", SizeCode);
        end else
            WhseShpmtLine.SetFilter("BET FN Size", SizeCode);

        if DateFilter <> '' then
            if IsAvailPerLatestShipDate_G then
                WhseShpmtLine.SetFilter("BET FN Latest Shipment Date", DateFilter)
            else
                WhseShpmtLine.SetFilter("Shipment Date", DateFilter);

        WhseShpmtLine.CalcSums("Qty. Outstanding");
        exit(WhseShpmtLine."Qty. Outstanding");
    end;

    procedure CheckIfVariantExists(var AvailabilityMatrixLine_PT: Record "BET FN Availability Matrix Ln"; CurrentAvailMatrixLine_PT: Record "BET FN Availability Matrix Ln"; FieldNo_P: Integer): Boolean
    var
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        RecRef_LTR: RecordRef;
    begin
        if not (CurrentAvailMatrixLine_PT."Line Type" in [CurrentAvailMatrixLine_PT."Line Type"::Order,
           CurrentAvailMatrixLine_PT."Line Type"::"To ship"])
        then
            exit(false);

        AvailabilityMatrixLine_PT.Reset();
        AvailabilityMatrixLine_PT.SetRange("Size Run", CurrentAvailMatrixLine_PT."Size Run");
        AvailabilityMatrixLine_PT.SetRange("Line Type", AvailabilityMatrixLine_PT."Line Type"::Size);
        AvailabilityMatrixLine_PT.FindFirst();
        RecRef_LTR.GetTable(AvailabilityMatrixLine_PT);

        Item_LT.Get(CurrentAvailMatrixLine_PT."Item No.");
        if Item_LT."BET FN Identification Nos Type" = Item_LT."BET FN Identification Nos Type"::Default then begin
            ItemVariant_LT.Reset();
            ItemVariant_LT.SetCurrentKey("Item No.", Code);
            ItemVariant_LT.SetRange("Item No.", CurrentAvailMatrixLine_PT."Item No.");

            if ItemVariant_LT.IsEmpty() and (FieldNo_P = AvailabilityMatrixLine_PT.FieldNo("Field 1")) then
                exit(true);

            ItemVariant_LT.SetRange(Code, Format(RecRef_LTR.Field(FieldNo_P)));
        end else begin
            ItemVariant_LT.Reset();
            ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Colour");
            ItemVariant_LT.SetRange("Item No.", CurrentAvailMatrixLine_PT."Item No.");
            ItemVariant_LT.SetRange("BET FN Colour", CurrentAvailMatrixLine_PT.Colour);
            ItemVariant_LT.SetRange("BET FN Size Run", CurrentAvailMatrixLine_PT."Size Run");
            ItemVariant_LT.SetRange("BET FN Size", Format(RecRef_LTR.Field(FieldNo_P)));
        end;

        exit(not ItemVariant_LT.IsEmpty());
    end;

    procedure InitFilters(var ValueEntry_PT: Record "Value Entry"; var PurchLine_PT: Record "Purchase Line"; var SalesLine_PT: Record "Sales Line"; CompanyName_P: Text[30]; var AdviceLine_PT: Record "BET FN Advice Line"; var AssemblyHeader_PT: Record "Assembly Header"; var AssemblyLine_PT: Record "Assembly Line"; var ProdOrderLine_PT: Record "Prod. Order Line"; var ProdOrderComponent_PT: Record "Prod. Order Component"; var NegAdjTransferLine_LT: Record "Transfer Line"; var PosAdjTransferLine_LT: Record "Transfer Line")
    begin
        ValueEntry_PT.Reset();
        ValueEntry_PT.ChangeCompany(CompanyName_P);
        ValueEntry_PT.SetCurrentKey("Item No.", "Variant Code");

        PurchLine_PT.Reset();
        PurchLine_PT.ChangeCompany(CompanyName_P);
        PurchLine_PT.SetCurrentKey("No.", "Variant Code", "Location Code", "Expected Receipt Date");
        PurchLine_PT.SetRange("Document Type", PurchLine_PT."Document Type"::Order);
        PurchLine_PT.SetRange(Type, PurchLine_PT.Type::Item);

        SalesLine_PT.Reset();
        SalesLine_PT.ChangeCompany(CompanyName_P);
        SalesLine_PT.SetCurrentKey("No.", "Variant Code", "Location Code", "Shipment Date");
        SalesLine_PT.SetRange("Document Type", SalesLine_PT."Document Type"::Order);
        SalesLine_PT.SetRange(Type, SalesLine_PT.Type::Item);

        AdviceLine_PT.Reset();
        AdviceLine_PT.ChangeCompany(CompanyName_P);
        AdviceLine_PT.SetCurrentKey("Item No.", "Variant Code", "Location Code", "Expected Receipt Date", "Ignore in Availability");
        AdviceLine_PT.SetRange("Ignore in Availability", false);
        AssemblyHeader_PT.Reset();
        AssemblyHeader_PT.ChangeCompany(CompanyName_P);
        AssemblyHeader_PT.SetCurrentKey("Item No.", "Variant Code", "Location Code", Status, "Due Date", "BET FN Colour");

        AssemblyLine_PT.Reset();
        AssemblyLine_PT.ChangeCompany(CompanyName_P);
        AssemblyLine_PT.SetCurrentKey("No.", "Variant Code", "Location Code", "Due Date", "BET FN Colour");
        AssemblyLine_PT.SetRange(Type, AssemblyLine_PT.Type::Item);
        ProdOrderLine_PT.Reset();
        ProdOrderLine_PT.ChangeCompany(CompanyName());
        ProdOrderLine_PT.SetCurrentKey("Item No.", "Variant Code", "Location Code", Status, "Due Date");
        ProdOrderLine_PT.SetFilter(Status, '%1|%2', ProdOrderLine_PT.Status::"Firm Planned", ProdOrderLine_PT.Status::Released);

        ProdOrderComponent_PT.Reset();
        ProdOrderComponent_PT.ChangeCompany(CompanyName());
        ProdOrderComponent_PT.SetCurrentKey("Item No.", "Variant Code", "Location Code", Status, "Due Date");
        ProdOrderComponent_PT.SetFilter(Status, '%1|%2', ProdOrderLine_PT.Status::"Firm Planned", ProdOrderLine_PT.Status::Released);
        NegAdjTransferLine_LT.Reset();
        NegAdjTransferLine_LT.ChangeCompany(CompanyName_P);
        NegAdjTransferLine_LT.SetCurrentKey("Transfer-from Code", Status, "Derived From Line No.", "Item No.", "Variant Code", "Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code", "Shipment Date", "In-Transit Code");

        PosAdjTransferLine_LT.Reset();
        PosAdjTransferLine_LT.ChangeCompany(CompanyName_P);
        PosAdjTransferLine_LT.SetCurrentKey("Transfer-to Code", Status, "Derived From Line No.", "Item No.", "Variant Code", "Shortcut Dimension 1 Code", "Shortcut Dimension 2 Code", "Receipt Date", "In-Transit Code");
    end;

    procedure SetItemFilter(var ValueEntry_PT: Record "Value Entry"; var PurchLine_PT: Record "Purchase Line"; var SalesLine_PT: Record "Sales Line"; ItemNo_P: Code[20]; var AdviceLine_PT: Record "BET FN Advice Line"; var AssemblyHeader_PT: Record "Assembly Header"; var AssemblyLine_PT: Record "Assembly Line"; var ProdOrderLine_PT: Record "Prod. Order Line"; var ProdOrderComponent_PT: Record "Prod. Order Component"; var NegAdjTransferLine_LT: Record "Transfer Line"; var PosAdjTransferLine_LT: Record "Transfer Line")
    begin
        ValueEntry_PT.SetRange("Item No.", ItemNo_P);
        PurchLine_PT.SetRange("No.", ItemNo_P);
        SalesLine_PT.SetRange("No.", ItemNo_P);
        AdviceLine_PT.SetRange("Item No.", ItemNo_P);
        AssemblyHeader_PT.SetRange("Item No.", ItemNo_P);
        AssemblyLine_PT.SetRange("No.", ItemNo_P);
        ProdOrderLine_PT.SetRange("Item No.", ItemNo_P);
        ProdOrderComponent_PT.SetRange("Item No.", ItemNo_P);
        NegAdjTransferLine_LT.SetRange("Item No.", ItemNo_P);
        PosAdjTransferLine_LT.SetRange("Item No.", ItemNo_P);
    end;

    procedure SetVariantFilter(var ValueEntry_PT: Record "Value Entry"; var PurchLine_PT: Record "Purchase Line"; var SalesLine_PT: Record "Sales Line"; VariantCode_P: Code[10]; var AdviceLine_PT: Record "BET FN Advice Line"; var AssemblyHeader_PT: Record "Assembly Header"; var AssemblyLine_PT: Record "Assembly Line"; var ProdOrderLine_PT: Record "Prod. Order Line"; var ProdOrderComponent_PT: Record "Prod. Order Component"; var NegAdjTransferLine_LT: Record "Transfer Line"; var PosAdjTransferLine_LT: Record "Transfer Line")
    begin
        ValueEntry_PT.SetRange("Variant Code", VariantCode_P);
        PurchLine_PT.SetRange("Variant Code", VariantCode_P);
        SalesLine_PT.SetRange("Variant Code", VariantCode_P);
        AdviceLine_PT.SetRange("Variant Code", VariantCode_P);
        AssemblyHeader_PT.SetRange("Variant Code", VariantCode_P);
        AssemblyLine_PT.SetRange("Variant Code", VariantCode_P);
        ProdOrderLine_PT.SetRange("Variant Code", VariantCode_P);
        ProdOrderComponent_PT.SetRange("Variant Code", VariantCode_P);
        NegAdjTransferLine_LT.SetRange("Variant Code", VariantCode_P);
        PosAdjTransferLine_LT.SetRange("Variant Code", VariantCode_P);

        OnAfterSetVariantFilter(ValueEntry_PT, PurchLine_PT, SalesLine_PT, VariantCode_P, AdviceLine_PT, AssemblyHeader_PT, AssemblyLine_PT, ProdOrderLine_PT, ProdOrderComponent_PT, NegAdjTransferLine_LT, PosAdjTransferLine_LT);
    end;

    [Obsolete('#32253 Pending removal - Parameter length LocationFilter_P 250->Inf. ', '24.2')]
    procedure SetLocationFilter(var ValueEntry_PT: Record "Value Entry"; var PurchLine_PT: Record "Purchase Line"; var SalesLine_PT: Record "Sales Line"; LocationFilter_P: Text[250]; var AdviceLine_PT: Record "BET FN Advice Line"; var AssemblyHeader_PT: Record "Assembly Header"; var AssemblyLine_PT: Record "Assembly Line"; var ProdOrderLine_PT: Record "Prod. Order Line"; var ProdOrderComponent_PT: Record "Prod. Order Component"; var NegAdjTransferLine_LT: Record "Transfer Line"; var PosAdjTransferLine_LT: Record "Transfer Line")
    begin
        ValueEntry_PT.SetFilter("Location Code", LocationFilter_P);
        PurchLine_PT.SetFilter("Location Code", LocationFilter_P);
        SalesLine_PT.SetFilter("Location Code", LocationFilter_P);
        AdviceLine_PT.SetFilter("Location Code", LocationFilter_P);
        AssemblyHeader_PT.SetFilter("Location Code", LocationFilter_P);
        AssemblyLine_PT.SetFilter("Location Code", LocationFilter_P);
        ProdOrderLine_PT.SetFilter("Location Code", LocationFilter_P);
        ProdOrderComponent_PT.SetFilter("Location Code", LocationFilter_P);
        NegAdjTransferLine_LT.SetFilter("Transfer-from Code", LocationFilter_P);
        PosAdjTransferLine_LT.SetFilter("Transfer-to Code", LocationFilter_P);
    end;

    local procedure SetLocationFilter2(var ValueEntry: Record "Value Entry"; var PurchLine: Record "Purchase Line"; var SalesLine: Record "Sales Line"; LocationFilter: Text; var AdviceLine: Record "BET FN Advice Line"; var AssemblyHeader: Record "Assembly Header"; var AssemblyLine: Record "Assembly Line"; var ProdOrderLine: Record "Prod. Order Line"; var ProdOrderComponent: Record "Prod. Order Component"; var NegAdjTransferLine: Record "Transfer Line"; var PosAdjTransferLine: Record "Transfer Line")
    begin
        ValueEntry.SetFilter("Location Code", LocationFilter);
        PurchLine.SetFilter("Location Code", LocationFilter);
        SalesLine.SetFilter("Location Code", LocationFilter);
        AdviceLine.SetFilter("Location Code", LocationFilter);
        AssemblyHeader.SetFilter("Location Code", LocationFilter);
        AssemblyLine.SetFilter("Location Code", LocationFilter);
        ProdOrderLine.SetFilter("Location Code", LocationFilter);
        ProdOrderComponent.SetFilter("Location Code", LocationFilter);
        NegAdjTransferLine.SetFilter("Transfer-from Code", LocationFilter);
        PosAdjTransferLine.SetFilter("Transfer-to Code", LocationFilter);
    end;

    procedure SetDateFilter(var PurchLine_PT: Record "Purchase Line"; var SalesLine_PT: Record "Sales Line"; DateFilter_P: Text[250]; var AdviceLine_PT: Record "BET FN Advice Line"; var AssemblyHeader_PT: Record "Assembly Header"; var AssemblyLine_PT: Record "Assembly Line"; var ProdOrderLine_PT: Record "Prod. Order Line"; var ProdOrderComponent_PT: Record "Prod. Order Component"; var NegAdjTransferLine_LT: Record "Transfer Line"; var PosAdjTransferLine_LT: Record "Transfer Line")
    begin
        if DateFilter_P <> '' then begin
            PurchLine_PT.SetFilter("Expected Receipt Date", DateFilter_P);

            if IsAvailPerLatestShipDate_G then
                SalesLine_PT.SetFilter("BET FN Latest Shipment Date", DateFilter_P)
            else
                SalesLine_PT.SetFilter("Shipment Date", DateFilter_P);

            AdviceLine_PT.SetFilter("Expected Receipt Date", DateFilter_P);
            AssemblyHeader_PT.SetFilter("Due Date", DateFilter_P);
            AssemblyLine_PT.SetFilter("Due Date", DateFilter_P);
            ProdOrderLine_PT.SetFilter("Due Date", DateFilter_P);
            ProdOrderComponent_PT.SetFilter("Due Date", DateFilter_P);
            NegAdjTransferLine_LT.SetFilter("Shipment Date", DateFilter_P);
            PosAdjTransferLine_LT.SetFilter("Receipt Date", DateFilter_P);
        end else begin
            PurchLine_PT.SetRange("Expected Receipt Date");
            SalesLine_PT.SetRange("Shipment Date");
            SalesLine_PT.SetRange("BET FN Latest Shipment Date");
            AdviceLine_PT.SetRange("Expected Receipt Date");
            AssemblyHeader_PT.SetRange("Due Date");
            AssemblyLine_PT.SetRange("Due Date");
            ProdOrderLine_PT.SetRange("Due Date");
            ProdOrderComponent_PT.SetRange("Due Date");
            NegAdjTransferLine_LT.SetRange("Shipment Date");
            PosAdjTransferLine_LT.SetRange("Receipt Date");
        end;
    end;

    procedure GetVariantCode(ItemNo_P: Code[20]; ColourCode_P: Code[35]; SizeRunCode_P: Code[10]; SizeCode_P: Code[10]): Code[10]
    var
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
    begin
        Item_LT.Get(ItemNo_P);
        if Item_LT."BET FN Identification Nos Type" = Item_LT."BET FN Identification Nos Type"::Default then begin
            ItemVariant_LT.Reset();
            ItemVariant_LT.SetCurrentKey("Item No.", Code);
            ItemVariant_LT.SetRange("Item No.", ItemNo_P);
            ItemVariant_LT.SetRange(Code, SizeCode_P);
        end else begin
            ItemVariant_LT.Reset();
            ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
            ItemVariant_LT.SetRange("Item No.", ItemNo_P);
            ItemVariant_LT.SetRange("BET FN Colour", ColourCode_P);
            ItemVariant_LT.SetRange("BET FN Size Run", SizeRunCode_P);
            ItemVariant_LT.SetRange("BET FN Size", SizeCode_P);
        end;

        if ItemVariant_LT.FindFirst() then
            exit(ItemVariant_LT.Code)
        else
            exit('');
    end;

    procedure CreatePrecalculation(ShowAllColours_P: Boolean; IsCalledFromTempAvailMatrix_P: Boolean; var WholeSaleAvailabilityFilter_PT: Record "BET FN Whole Sale Availability"; var WholeSaleAvailabilityTemp_PT: Record "BET FN Whole Sale Availability")
    var
        AvailMatrixLine_LT: Record "BET FN Availability Matrix Ln";
        SizeMatrixLine_LT: Record "BET FN Availability Matrix Ln";
        TempAvailMatrixLine_LTT: Record "BET FN Availability Matrix Ln" temporary;
        TempAvailMatrixLineShow_LTT: Record "BET FN Availability Matrix Ln" temporary;
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        TempColoursAssigned_LTT: Record "BET FN Colours Assigned" temporary;
        FashionSetup_LT: Record "BET FN Fashion Setup";
        SeasonColour_LT: Record "BET FN Season Colour";
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        Item_LT: Record Item;
        ItemVariant_LT: Record "Item Variant";
        SalesLine_LT: Record "Sales Line";
        SalesLineBuffer_LT: Record "Sales Line";
        SalesPriceCalcFunctions_LC: Codeunit "BET FN Sales Price Calc Funcs";
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
        RecRef_LTR: RecordRef;
        RecRefShow_LTR: RecordRef;
        FieldRef_LFR: FieldRef;
        IsDefaultItem_L: Boolean;
        DecimalBuffer_L: Decimal;
        DecimalBufferShow_L: Decimal;
        Window_L: Dialog;
        Index_L: Integer;
        ItemCount_L: Integer;
        ItemIndex_L: Integer;
        NextLineNo_L: Integer;
        CurrentSalesSeasonErr: Label 'In the BE-terna Fashion setup, a value must be set in the "%1" field. The value cannot be empty.', Comment = '%1 = Fieldcaption of field BE-terna Setup "Current Sales Season"';
        HyphenTxt: Label '----------';
        IsHandled: Boolean;
    begin
        if not IsCalledFromTempAvailMatrix_P then begin
            AvailMatrixLine_LT.Reset();
            AvailMatrixLine_LT.SetRange("Source Document No.", '');
            AvailMatrixLine_LT.DeleteAll();
        end else begin
            WholeSaleAvailabilityTemp_PT.Reset();
            WholeSaleAvailabilityTemp_PT.DeleteAll();
        end;

        FashionSetup_LT.Get();
        NextLineNo_L := 1;

        Item_LT.Reset();

        if WholeSaleAvailabilityFilter_PT.GetFilter("Item No. Filter") <> '' then
            Item_LT.SetFilter("No.", WholeSaleAvailabilityFilter_PT.GetFilter("Item No. Filter"));

        if WholeSaleAvailabilityFilter_PT.GetFilter("Item No. 2 Filter") <> '' then
            Item_LT.SetFilter("No. 2", WholeSaleAvailabilityFilter_PT.GetFilter("Item No. 2 Filter"));

        OnCreatePrecalculationOnAfterSetItemFilters(Item_LT, WholeSaleAvailabilityFilter_PT);

        Item_LT.Find('-');

        Window_L.Open('@1@@@@@@@@@@@@@@@@@@@@');
        ItemCount_L := Item_LT.Count();

        repeat
            IsDefaultItem_L := Item_LT."BET FN Identification Nos Type" = Item_LT."BET FN Identification Nos Type"::Default;

            ColoursAssigned_LT.Reset();
            ColoursAssigned_LT.SetRange("Item No.", Item_LT."No.");

            if WholeSaleAvailabilityFilter_PT.GetFilter("Colour Filter") <> '' then
                ColoursAssigned_LT.SetFilter("Colour Code", WholeSaleAvailabilityFilter_PT.GetFilter("Colour Filter"));

            if ColoursAssigned_LT.Find('-') or IsDefaultItem_L then begin
                TempColoursAssigned_LTT.Reset();
                TempColoursAssigned_LTT.DeleteAll();

                repeat
                    if ShowAllColours_P then begin
                        TempColoursAssigned_LTT.Init();
                        TempColoursAssigned_LTT.TransferFields(ColoursAssigned_LT);
                        TempColoursAssigned_LTT.Insert();
                    end else begin
                        IsHandled := false;
                        OnBeforeGetSeasonColours(WholeSaleAvailabilityFilter_PT, ColoursAssigned_LT, TempColoursAssigned_LTT, IsHandled);
                        if not IsHandled then begin
                            if FashionSetup_LT."Current Sales Season" = '' then
                                Error(CurrentSalesSeasonErr, FashionSetup_LT.FieldCaption("Current Sales Season"));
                            if SeasonColour_LT.Get(Item_LT."No.", ColoursAssigned_LT."Colour Code", FashionSetup_LT."Current Sales Season") then begin
                                TempColoursAssigned_LTT.Init();
                                TempColoursAssigned_LTT.TransferFields(ColoursAssigned_LT);
                                TempColoursAssigned_LTT.Insert();
                            end;
                        end;
                    end;
                until ColoursAssigned_LT.Next() = 0;


                if TempColoursAssigned_LTT.Find('-') or IsDefaultItem_L then
                    repeat
                        SizeRunsAssigned_LT.Reset();
                        SizeRunsAssigned_LT.SetCurrentKey("Item No.");
                        SizeRunsAssigned_LT.SetRange("Item No.", ColoursAssigned_LT."Item No.");

                        if WholeSaleAvailabilityFilter_PT.GetFilter("Size Run Filter") <> '' then
                            SizeRunsAssigned_LT.SetFilter("Size Run", WholeSaleAvailabilityFilter_PT.GetFilter("Size Run Filter"));

                        if SizeRunsAssigned_LT.Find('-') or IsDefaultItem_L then
                            repeat
                                SalesLine_LT.Init();
                                SalesLine_LT."Document Type" := SalesLine_LT."Document Type"::Order;
                                SalesLine_LT."Document No." := '';
                                SalesLine_LT.Type := SalesLine_LT.Type::Item;

                                SalesLine_LT."No." := Item_LT."No.";
                                SalesLine_LT."BET FN No 2" := Item_LT."No. 2";

                                SalesLine_LT."BET FN Colour" := TempColoursAssigned_LTT."Colour Code";
                                SalesLine_LT."BET FN Size Run" := SizeRunsAssigned_LT."Size Run";

                                if IsCalledFromTempAvailMatrix_P and (WholeSaleAvailabilityFilter_PT."Location Code" <> '') then
                                    SalesLine_LT."Location Code" := WholeSaleAvailabilityFilter_PT."Location Code"
                                else
                                    SalesLine_LT."Location Code" := FashionSetup_LT."Central Warehouse Whole Sale";

                                if FashionSetup_LT."Check Current Sales Season" then
                                    if FashionSetup_LT."Current Sales Season" = '' then
                                        BETFNHelpersSetup.TestSetupFields(Database::"BET FN Fashion Setup", FashionSetup_LT.FieldNo("Current Sales Season"));
                                SalesLine_LT."BET FN Order Season" := FashionSetup_LT."Current Sales Season";
                                SalesLine_LT."Shipment Date" := WorkDate();

                                TempAvailMatrixLine_LTT.Reset();
                                TempAvailMatrixLine_LTT.DeleteAll();

                                InitCalculation(SalesLine_LT, TempAvailMatrixLine_LTT, false, '');

                                TempAvailMatrixLine_LTT.Reset();
                                TempAvailMatrixLine_LTT.SetFilter(Text, '<>%1', PlanTxt);
                                TempAvailMatrixLine_LTT.SetRange("Line Type", TempAvailMatrixLine_LTT."Line Type"::Available);
                                if not TempAvailMatrixLine_LTT.IsEmpty() then begin
                                    TempAvailMatrixLineShow_LTT.Reset();
                                    TempAvailMatrixLineShow_LTT.DeleteAll();

                                    TempAvailMatrixLine_LTT.Reset();
                                    if TempAvailMatrixLine_LTT.Find('-') then
                                        repeat
                                            TempAvailMatrixLineShow_LTT.Init();
                                            TempAvailMatrixLineShow_LTT.TransferFields(TempAvailMatrixLine_LTT);

                                            if TempAvailMatrixLineShow_LTT."Line Type" = TempAvailMatrixLineShow_LTT."Line Type"::Available then begin
                                                TempAvailMatrixLineShow_LTT."Item Category Code" := Item_LT."Item Category Code";
                                                TempAvailMatrixLineShow_LTT."Main Waregroup" := Item_LT."BET FN Main Waregroup";
                                                TempAvailMatrixLineShow_LTT.Location := SalesLine_LT."Location Code";
                                            end;

                                            TempAvailMatrixLineShow_LTT.Insert();
                                        until TempAvailMatrixLine_LTT.Next() = 0;

                                    if FashionSetup_LT."Cumulative Availability" then begin
                                        TempAvailMatrixLineShow_LTT.Reset();
                                        TempAvailMatrixLineShow_LTT.SetRange("Line Type", TempAvailMatrixLineShow_LTT."Line Type"::Available);
                                        if TempAvailMatrixLineShow_LTT.Find('+') then
                                            repeat
                                                RecRefShow_LTR.GetTable(TempAvailMatrixLineShow_LTT);

                                                TempAvailMatrixLine_LTT.Reset();
                                                TempAvailMatrixLine_LTT.SetRange("Line Type", TempAvailMatrixLine_LTT."Line Type"::Available);
                                                TempAvailMatrixLine_LTT.SetFilter(Date, '<%1', TempAvailMatrixLineShow_LTT.Date);
                                                if TempAvailMatrixLine_LTT.Find('-') then begin
                                                    repeat
                                                        RecRef_LTR.GetTable(TempAvailMatrixLine_LTT);

                                                        for Index_L := TempAvailMatrixLineShow_LTT.FieldNo("Field 1") to
                                                            TempAvailMatrixLineShow_LTT.FieldNo("Field 40") do begin
                                                            //statt:AvailMatrixLineShowTemp_LTT.FieldNo("Field 20") do begin
                                                            if not Evaluate(DecimalBuffer_L, Format(RecRef_LTR.Field(Index_L))) then
                                                                DecimalBuffer_L := 0;
                                                            if not Evaluate(DecimalBufferShow_L, Format(RecRefShow_LTR.Field(Index_L))) then
                                                                DecimalBufferShow_L := 0;

                                                            if DecimalBuffer_L + DecimalBufferShow_L <> 0 then begin
                                                                FieldRef_LFR := RecRefShow_LTR.Field(Index_L);
                                                                FieldRef_LFR.Value(Format(DecimalBuffer_L + DecimalBufferShow_L));
                                                            end;
                                                        end;

                                                        FieldRef_LFR := RecRefShow_LTR.Field(TempAvailMatrixLineShow_LTT.FieldNo("Total Quantity"));
                                                        if not Evaluate(DecimalBufferShow_L, Format(FieldRef_LFR.Value())) then
                                                            DecimalBufferShow_L := 0;

                                                        FieldRef_LFR.Value(DecimalBufferShow_L + TempAvailMatrixLine_LTT."Total Quantity");
                                                    until TempAvailMatrixLine_LTT.Next() = 0;
                                                    RecRefShow_LTR.Modify();
                                                end;
                                            until TempAvailMatrixLineShow_LTT.Next(-1) = 0;
                                    end;

                                    if IsCalledFromTempAvailMatrix_P then begin
                                        TempAvailMatrixLineShow_LTT.Reset();
                                        if TempAvailMatrixLineShow_LTT.Find('-') then
                                            repeat
                                                WholeSaleAvailabilityTemp_PT.Init();
                                                WholeSaleAvailabilityTemp_PT.TransferFields(TempAvailMatrixLineShow_LTT);
                                                WholeSaleAvailabilityTemp_PT."Line No." := NextLineNo_L;
                                                WholeSaleAvailabilityTemp_PT."Item Description" := TempAvailMatrixLineShow_LTT.Description;
                                                WholeSaleAvailabilityTemp_PT."Location Code" := SalesLine_LT."Location Code";
                                                NextLineNo_L := NextLineNo_L + 1;
                                                WholeSaleAvailabilityTemp_PT.Insert();
                                            until TempAvailMatrixLineShow_LTT.Next() = 0;

                                        WholeSaleAvailabilityTemp_PT.Init();
                                        WholeSaleAvailabilityTemp_PT."Source Type" := TempAvailMatrixLineShow_LTT."Source Type";
                                        WholeSaleAvailabilityTemp_PT."Source Document Type" := TempAvailMatrixLineShow_LTT."Source Document Type";
                                        WholeSaleAvailabilityTemp_PT."Source Document No." := TempAvailMatrixLineShow_LTT."Source Document No.";
                                        WholeSaleAvailabilityTemp_PT."Item No." := '';
                                        WholeSaleAvailabilityTemp_PT."Size Run" := '';
                                        WholeSaleAvailabilityTemp_PT.Colour := '';
                                        WholeSaleAvailabilityTemp_PT."Line Type" := WholeSaleAvailabilityTemp_PT."Line Type"::Remaining;
                                        WholeSaleAvailabilityTemp_PT."Line No." := NextLineNo_L;
                                        NextLineNo_L := NextLineNo_L + 1;
                                        WholeSaleAvailabilityTemp_PT.Text := HyphenTxt;
                                        WholeSaleAvailabilityTemp_PT.Insert();
                                    end else begin
                                        TempAvailMatrixLineShow_LTT.Reset();
                                        if TempAvailMatrixLineShow_LTT.Find('-') then
                                            repeat
                                                AvailMatrixLine_LT.Init();
                                                AvailMatrixLine_LT.TransferFields(TempAvailMatrixLineShow_LTT);
                                                AvailMatrixLine_LT."Line No." := NextLineNo_L;
                                                NextLineNo_L := NextLineNo_L + 1;
                                                AvailMatrixLine_LT."Creation Date" := WorkDate();
                                                AvailMatrixLine_LT."Creation Time" := Time();

                                                if not AvailMatrixLine_LT.Plan then begin
                                                    // ACHTUNG --> keine Standardartikelpreisfindung, es könnte unterschiedl. Preise geben!!!

                                                    ItemVariant_LT.Reset();
                                                    ItemVariant_LT.SetRange("Item No.", AvailMatrixLine_LT."Item No.");
                                                    ItemVariant_LT.SetRange("BET FN Colour", AvailMatrixLine_LT.Colour);
                                                    ItemVariant_LT.SetRange("BET FN Size Run", AvailMatrixLine_LT."Size Run");
                                                    ItemVariant_LT.FindFirst();

                                                    SalesPriceCalcFunctions_LC.GetSalesPrice_FN(SalesLineBuffer_LT, '', AvailMatrixLine_LT."Item No.",
                                                      ItemVariant_LT, '', '', FashionSetup_LT."Current Sales Season", '', WorkDate());

                                                    AvailMatrixLine_LT."Unit Price" := SalesLineBuffer_LT."Unit Price";
                                                    AvailMatrixLine_LT."Suggested retail price" := SalesLineBuffer_LT."BET FN Suggested Retail Price";
                                                end;
                                                AvailMatrixLine_LT.Insert();
                                                if AvailMatrixLine_LT."Line Type" = AvailMatrixLine_LT."Line Type"::Size then
                                                    SizeMatrixLine_LT := AvailMatrixLine_LT;
                                                if (AvailMatrixLine_LT."Line Type" = AvailMatrixLine_LT."Line Type"::Available) and
                                                  AvailMatrixLine_LT.Negative and
                                                  (not SizeMatrixLine_LT.Negative)
                                                then begin
                                                    SizeMatrixLine_LT.Negative := true;
                                                    SizeMatrixLine_LT.Modify();
                                                end;
                                            until TempAvailMatrixLineShow_LTT.Next() = 0;

                                        AvailMatrixLine_LT.Init();
                                        AvailMatrixLine_LT."Source Type" := TempAvailMatrixLineShow_LTT."Source Type";
                                        AvailMatrixLine_LT."Source Document Type" := TempAvailMatrixLineShow_LTT."Source Document Type";
                                        AvailMatrixLine_LT."Source Document No." := TempAvailMatrixLineShow_LTT."Source Document No.";
                                        AvailMatrixLine_LT."Item No." := HyphenTxt;
                                        AvailMatrixLine_LT."Size Run" := '';
                                        AvailMatrixLine_LT.Colour := '';
                                        AvailMatrixLine_LT."Line Type" := AvailMatrixLine_LT."Line Type"::Remaining;
                                        AvailMatrixLine_LT."Line No." := NextLineNo_L;
                                        NextLineNo_L := NextLineNo_L + 1;
                                        AvailMatrixLine_LT."Creation Date" := WorkDate();
                                        AvailMatrixLine_LT."Creation Time" := Time();
                                        AvailMatrixLine_LT.Insert();
                                    end;
                                end;
                            until SizeRunsAssigned_LT.Next() = 0;
                    until TempColoursAssigned_LTT.Next() = 0;
            end;

            ItemIndex_L := ItemIndex_L + 1;
            Window_L.Update(1, Round(ItemIndex_L / ItemCount_L * 10000, 1));
        until Item_LT.Next() = 0;
    end;

    procedure SkipCalculation(var AvailDateBuffer_PT: Record "BET FN Availability Date Buf"; SalesLine_PT: Record "Sales Line"; SizeCode_P: Code[10]; CompanyName_P: Text[30]): Boolean
    var
        FashionSetup_LT: Record "BET FN Fashion Setup";
        LocationGroup_LT: Record "BET FN Location Group";
        Item_LT: Record Item;
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
        Location_LT: Record Location;
        SalesLine_LT: Record "Sales Line";
        InventoryLocationFilter_L: Text;
        SalesLocationFilter_L: Text;
        IsHandled: Boolean;
    begin
        FashionSetup_LT.ChangeCompany(CompanyName_P);

        Item_LT.Get(SalesLine_PT."No.");

        FashionSetup_LT.Get();
        if SalesLine_PT."Location Code" <> FashionSetup_LT."Central Warehouse Whole Sale" then begin
            InventoryLocationFilter_L := SalesLine_PT."Location Code";
            SalesLocationFilter_L := SalesLine_PT."Location Code";
        end else begin
            InventoryLocationFilter_L := SalesLine_PT."Location Code";
            SalesLocationFilter_L := SalesLine_PT."Location Code";
        end;

        Location_LT.ChangeCompany(CompanyName_P);
        Location_LT.Get(SalesLine_PT."Location Code");

        if Location_LT."BET FN Available Loc Gr Invt" <> '' then
            InventoryLocationFilter_L := LocationGroup_LT.GetLocationFilter(Location_LT."BET FN Available Loc Gr Invt", CompanyName_P);
        if Location_LT."BET FN Available Loc Gr Sales" <> '' then
            SalesLocationFilter_L := LocationGroup_LT.GetLocationFilter(Location_LT."BET FN Available Loc Gr Sales", CompanyName_P);

        ItemLedgerEntry_LT.Reset();

        if CompanyName_P <> '' then
            ItemLedgerEntry_LT.ChangeCompany(CompanyName_P);

        ItemLedgerEntry_LT.SetCurrentKey("Item No.", Open);
        ItemLedgerEntry_LT.SetRange("Item No.", SalesLine_PT."No.");
        ItemLedgerEntry_LT.SetRange("BET FN Colour", SalesLine_PT."BET FN Colour");
        ItemLedgerEntry_LT.SetRange("BET FN Size Run", SalesLine_PT."BET FN Size Run");

        if SizeCode_P <> '' then
            if Item_LT."BET FN Identification Nos Type" = Item_LT."BET FN Identification Nos Type"::Default then
                ItemLedgerEntry_LT.SetFilter("Variant Code", SizeCode_P)
            else
                ItemLedgerEntry_LT.SetRange("BET FN Size", SizeCode_P);

        ItemLedgerEntry_LT.SetRange(Open, true);
        ItemLedgerEntry_LT.SetRange(Positive, true);
        ItemLedgerEntry_LT.SetFilter("Location Code", InventoryLocationFilter_L);

        SalesLine_LT.Reset();

        if CompanyName_P <> '' then
            SalesLine_LT.ChangeCompany(CompanyName_P);

        SalesLine_LT.SetCurrentKey("No.");
        SalesLine_LT.SetRange("Document Type", SalesLine_PT."Document Type");
        SalesLine_LT.SetRange(Type, SalesLine_PT.Type);
        SalesLine_LT.SetRange("No.", SalesLine_PT."No.");
        SalesLine_LT.SetRange("BET FN Colour", SalesLine_PT."BET FN Colour");
        SalesLine_LT.SetRange("BET FN Size Run", SalesLine_PT."BET FN Size Run");

        if SizeCode_P <> '' then
            if Item_LT."BET FN Identification Nos Type" = Item_LT."BET FN Identification Nos Type"::Default then
                SalesLine_LT.SetFilter("Variant Code", SizeCode_P)
            else
                SalesLine_LT.SetRange("BET FN Size", SizeCode_P);

        SalesLine_LT.SetFilter("Location Code", SalesLocationFilter_L);

        if not ToSkipSkipCalculation_G then
            if AvailDateBuffer_PT.IsEmpty() then
                if ItemLedgerEntry_LT.IsEmpty() then
                    if SalesLine_LT.IsEmpty() then begin
                        IsHandled := false;
                        OnBeforeExitSkipCalculation(AvailDateBuffer_PT, SalesLine_PT, SizeCode_P, CompanyName_P, IsHandled);
                        if not IsHandled then
                            exit(true);
                    end;
    end;

    [Obsolete('#32253 Pending removal - Parameter length 250 + useless ', '24.2')]
    procedure GetQuantityInJournalLines(ItemNo_P: Code[20]; VariantCode_P: Code[10]; LocationFilter_P: Text[250]; CompanyName_P: Text[30]): Decimal
    // var
    //     ItemJnlLinePosTrans_LT: Record "Item Journal Line";
    //     ItemJnlLineNegTrans_LT: Record "Item Journal Line";
    begin
        exit(0);

        // !!ACHTUNG --> Wenn es eingebaut werden soll, bitte Standardartikel beachten

        /*statt:
        ItemJnlLinePosTrans_LT.Reset();
        
        if CompanyName_P <> '' then
          ItemJnlLinePosTrans_LT.ChangeCompany(CompanyName_P);
        
        ItemJnlLinePosTrans_LT.SetCurrentKey("Item No.","Variant Code","Location Code","New Location Code","Entry Type");
        ItemJnlLinePosTrans_LT.SetRange("Entry Type",ItemJnlLinePosTrans_LT."Entry Type"::Transfer);
        ItemJnlLinePosTrans_LT.SetRange("Item No.",ItemNo_P);
        ItemJnlLinePosTrans_LT.SetRange("Variant Code",VariantCode_P);
        ItemJnlLinePosTrans_LT.SetFilter("New Location Code",LocationFilter_P);
        ItemJnlLinePosTrans_LT.CalcSums("Quantity (Base)");
        
        ItemJnlLineNegTrans_LT.Reset();
        
        if CompanyName_P <> '' then
          ItemJnlLineNegTrans_LT.ChangeCompany(CompanyName_P);
        
        ItemJnlLineNegTrans_LT.SetCurrentKey("Item No.","Variant Code","Location Code","New Location Code","Entry Type");
        ItemJnlLineNegTrans_LT.SetRange("Entry Type",ItemJnlLineNegTrans_LT."Entry Type"::Transfer);
        ItemJnlLineNegTrans_LT.SetRange("Item No.",ItemNo_P);
        ItemJnlLineNegTrans_LT.SetRange("Variant Code",VariantCode_P);
        ItemJnlLineNegTrans_LT.SetFilter("Location Code",LocationFilter_P);
        ItemJnlLineNegTrans_LT.CalcSums("Quantity (Base)");
        
        exit(ItemJnlLinePosTrans_LT."Quantity (Base)" - ItemJnlLineNegTrans_LT."Quantity (Base)");
        */

    end;

    procedure SetFullAvail(var Text_P: Text[1024])
    var
        DecimalBuffer_L: Decimal;
        HyphenTxt: Label '---';
    begin
        if not Evaluate(DecimalBuffer_L, Text_P) then
            DecimalBuffer_L := 0;

        if DecimalBuffer_L > 100000 then
            Text_P := HyphenTxt;//----
    end;

    procedure SetDebugLevel(DebugLevel_P: Integer)
    begin
        DebugLevel_G := DebugLevel_P;
    end;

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

    [Obsolete('#37852 Pending removal - Reason (29.0)', '26.0')]
    procedure ShowSalesCrMemoFromReturnOrder(SalesReturnOrderNo_P: Code[20])
    var
        ReturnReceiptHeader_LT: Record "Return Receipt Header";
        SalesCrMemoHeader_LT: Record "Sales Cr.Memo Header";
        TempSalesCrMemoHeader_LTT: Record "Sales Cr.Memo Header" temporary;
        SalesCrMemoLine_LT: Record "Sales Cr.Memo Line";
    begin
        ReturnReceiptHeader_LT.Reset();
        ReturnReceiptHeader_LT.SetCurrentKey("Return Order No.");
        ReturnReceiptHeader_LT.SetRange("Return Order No.", SalesReturnOrderNo_P);
        if ReturnReceiptHeader_LT.FindSet() then
            repeat
                SalesCrMemoLine_LT.Reset();
                SalesCrMemoLine_LT.SetCurrentKey("Return Receipt No.", "Return Receipt Line No.");
                SalesCrMemoLine_LT.SetRange("Return Receipt No.", ReturnReceiptHeader_LT."No.");
                if SalesCrMemoLine_LT.FindSet() then
                    repeat
                        SalesCrMemoHeader_LT.Get(SalesCrMemoLine_LT."Document No.");
                        if not TempSalesCrMemoHeader_LTT.Get(SalesCrMemoHeader_LT."No.") then begin
                            TempSalesCrMemoHeader_LTT.Init();
                            TempSalesCrMemoHeader_LTT.TransferFields(SalesCrMemoHeader_LT);
                            TempSalesCrMemoHeader_LTT.Insert();
                        end;
                    until SalesCrMemoLine_LT.Next() = 0;
            until ReturnReceiptHeader_LT.Next() = 0;

        Page.Run(Page::"Posted Sales Credit Memos", TempSalesCrMemoHeader_LTT);
    end;
    #region Event Publisher
    [IntegrationEvent(false, false)]
    local procedure OnBeforeInitCalculation(var SalesLine_PT: Record "Sales Line"; var AvailabilityMatrixLineTemp_PT: Record "BET FN Availability Matrix Ln"; IsEditable_P: Boolean; SizeCode_P: Code[10]; var CompanyName_P: Text[30]; var IsHandled: Boolean)
    begin
    end;

    [Obsolete('#32253 Pending removal - Parameter set to var', '24.2')]
    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetQtyFromSalesLineMatrix(ItemNo_P: Code[20]; ColourCode_P: Code[35]; SizeRunCode_P: Code[10]; SizeCode_P: Code[10]; DateFilter_P: Text[250]; ActiveSalesOrderNo_P: Code[20]; LocationFilter_P: Text[250]; CompanyName_P: Text[30]; IsAvailPerLatestShipDate_P: Boolean; DecimalBuffer: Decimal; IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetQtyFromSalesLineMatrix2(ItemNo: Code[20]; ColourCode: Code[35]; SizeRunCode: Code[10]; SizeCode: Code[10]; DateFilter: Text; ActiveSalesOrderNo: Code[20]; LocationFilter: Text; CompanyName: Text[30]; IsAvailPerLatestShipDate: Boolean; var DecimalBuffer: Decimal; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCalculateValuesOnAfterSetExpiredOrdersArray(var ExpiredOrdersDec: array[40] of Decimal; Index: Integer)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCalculateValuesOnAfterInventoryCalc(ItemNo: Code[20]; VariantCode: Code[10]; InventoryQuantity: Decimal)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterSetVariantFilter(var ValueEntry_PT: Record "Value Entry"; var PurchLine_PT: Record "Purchase Line"; var SalesLine_PT: Record "Sales Line"; var VariantCode_P: Code[10]; var AdviceLine_PT: Record "BET FN Advice Line"; var AssemblyHeader_PT: Record "Assembly Header"; var AssemblyLine_PT: Record "Assembly Line"; var ProdOrderLine_PT: Record "Prod. Order Line"; var ProdOrderComponent_PT: Record "Prod. Order Component"; var NegAdjTransferLine_LT: Record "Transfer Line"; var PosAdjTransferLine_LT: Record "Transfer Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeNegAdjTransferLineCalcSums(var TransferLine: Record "Transfer Line")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnCreatePrecalculationOnAfterSetItemFilters(var Item: Record Item; var BETFNWholeSaleAvailability: Record "BET FN Whole Sale Availability")
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeGetSeasonColours(var BETFNWholeSaleAvailability: Record "BET FN Whole Sale Availability"; BETFNColoursAssigned: Record "BET FN Colours Assigned"; var TempBETFNColoursAssigned: Record "BET FN Colours Assigned" temporary; var IsHandled: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterCalcSalesOrderDec(var SalesOrderDec: Decimal; var SourceSalesLine: Record "Sales Line"; var SalesLine: Record "Sales Line"; var AssemblyLine: Record "Assembly Line"; var ProdOrderComponent: Record "Prod. Order Component"; var NegAdjTransferLine: Record "Transfer Line"; var SizeBuffer_PT: Record "BET FN Sizes Assigned"; SalesLocationFilter: Text; DateFilter: Text; IsAvailPerLatestShipDate: Boolean)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterSalesLocationFilter_CalculateValues(SalesLine_PT: Record "Sales Line"; CompanyName_P: Text[30]; Location_LT: Record Location; LocationGroup_LT: Record "BET FN Location Group"; var SalesLocationFilter_L: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnAfterInventoryLocationFilter_CalculateValues(SalesLine_PT: Record "Sales Line"; CompanyName_P: Text[30]; Location_LT: Record Location; LocationGroup_LT: Record "BET FN Location Group"; var InventoryLocationFilter_L: Text)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeExitQtyAvailable_GetVariantAvailability(var TempAvailabilityMatrixLine_LTT: Record "BET FN Availability Matrix Ln" temporary; ItemVariant_PT: Record "Item Variant"; ShipmentDate_P: Date; LocationCode_P: Code[10]; var QtyAvailable_L: Decimal)
    begin
    end;

    [IntegrationEvent(false, false)]
    local procedure OnBeforeExitSkipCalculation(var AvailDateBuffer_PT: Record "BET FN Availability Date Buf"; SalesLine_PT: Record "Sales Line"; SizeCode_P: Code[10]; CompanyName_P: Text[30]; var IsHandled: Boolean)
    begin
    end;
    #endregion    
}

