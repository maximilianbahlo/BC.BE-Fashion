/// <summary>
/// [general-sales]
/// Modules: 
/// </summary>
codeunit 5079331 "BET FN Create Sales Matrix"
{
    TableNo = Item;
    Access = Public;
    Permissions = tabledata "BET FN Colours Assigned" = r,
                      tabledata "BET FN Inventory Matrix" = rid,
                      tabledata "BET FN Size Runs Assigned" = r,
                      tabledata "BET FN Sizes Assigned" = r,
                      tabledata "Customer" = r,
                      tabledata "Item" = r,
                      tabledata "Purchase Line" = r,
                      tabledata "Sales Header" = r,
                      tabledata "Sales Line" = r;

    trigger OnRun()
    begin
        ColoursAssi_GT.SetRange("Item No.", Rec."No.");
        if Rec.GetFilter("BET FN Colour Filter") <> '' then
            ColoursAssi_GT.SetFilter("Colour Code", Rec.GetFilter("BET FN Colour Filter"));

        DeleteLines(Rec);
        lfd_G := 0;
        if ColoursAssi_GT.Find('-') then
            repeat
                SizeRunsAssi_GT.SetRange(SizeRunsAssi_GT."Item No.", Rec."No.");
                if SizeRunsAssi_GT.Find('-') then
                    repeat
                        GetSizes(SizeRunsAssi_GT."Size Run");
                        CalcQties(Rec, CopyStr(Rec.GetFilter("Date Filter"), 1, 80));
                    until SizeRunsAssi_GT.Next() = 0;
            until ColoursAssi_GT.Next() = 0;
    end;

    var
        ColoursAssi_GT: Record "BET FN Colours Assigned";
        TempInventoryMatrix_GT: Record "BET FN Inventory Matrix" temporary;
        SizeRunsAssi_GT: Record "BET FN Size Runs Assigned";
        Item2_GT: Record Item;
        Item_GT: Record Item;
        PurchaseLine2_GT: Record "Purchase Line";
        PurchaseLine_GT: Record "Purchase Line";
        SalesLine2_GT: Record "Sales Line";
        SalesLine_GT: Record "Sales Line";
        G_G: array[20] of Code[10];
        LocationCode_G: Code[10];
        A_G: array[20] of Decimal;
        AG_G: Decimal;
        B_G: array[20] of Decimal;
        BG_G: Decimal;
        E_G: array[20] of Decimal;
        EG_G: Decimal;
        F_G: array[20] of Decimal;
        FG_G: Decimal;
        FT_G: array[20] of Decimal;
        FTG_G: Decimal;
        O_G: array[20] of Decimal;
        OG_G: Decimal;
        V_G: array[20] of Decimal;
        VG_G: Decimal;
        k_G: Integer;
        lfd_G: Integer;

    procedure DeleteLines(Item_PT: Record Item)
    var
        InventoryMatrix_LT: Record "BET FN Inventory Matrix";
    begin
        InventoryMatrix_LT.SetRange("Item No.", Item_PT."No.");
        if InventoryMatrix_LT.Find('-') then
            InventoryMatrix_LT.DeleteAll();
    end;

    procedure GetSizes(SizeRun_P: Code[10])
    var
        SizesAssigned_LT: Record "BET FN Sizes Assigned";
        i_L: Integer;
    begin
        // zu ausgewählten Größengängen die zugehörigen Größen ermitteln
        SizeRunsAssi_GT.SetRange("Item No.", Item2_GT."No.");
        Clear(G_G);
        i_L := 1;  // Index des Größenarrays
        SizesAssigned_LT.SetCurrentKey("Size Run", Sequence);
        SizesAssigned_LT.SetRange("Size Run", SizeRun_P);
        if SizesAssigned_LT.Find('-') then
            repeat
                G_G[i_L] := SizesAssigned_LT.Size;
                i_L := i_L + 1;
            until (i_L > 20) or (SizesAssigned_LT.Next() = 0);
        k_G := SizesAssigned_LT.Count();
        if k_G > 20 then
            k_G := 20;
    end;

    procedure CalcQties(Item2_PT: Record Item; DateFilterString_P: Text[80])
    var
        i_L: Integer;
    begin
        Item_GT.Reset();
        Item_GT.Get(Item2_PT."No.");
        Item_GT.SetRange("BET FN Colour Filter", ColoursAssi_GT."Colour Code");
        Item_GT.SetRange("BET FN Size Run Filter", SizeRunsAssi_GT."Size Run");

        CreateEmptyLine(SizeRunsAssi_GT."Size Run", ColoursAssi_GT."Colour Code", CopyStr(ColoursAssi_GT."Colour Code" + ' ' + ColoursAssi_GT."Colour Description", 1, 50));
        CreateSizeLine(SizeRunsAssi_GT."Size Run", ColoursAssi_GT."Colour Code");

        // 1. Gesamtunternehmen
        Clear(A_G);
        Clear(O_G);
        Clear(E_G);
        Clear(V_G);
        Clear(B_G);
        Clear(F_G);
        Clear(FT_G);
        Clear(BG_G);
        Clear(EG_G);
        Clear(VG_G);
        Clear(AG_G);
        Clear(OG_G);
        Clear(FG_G);
        Clear(FTG_G);
        LocationCode_G := '';
        for i_L := 1 to k_G do begin
            Item_GT.SetRange("Date Filter");
            Item_GT.SetRange("BET FN Sizes Filter", G_G[i_L]);
            Item_GT.CalcFields("Net Invoiced Qty.", "Sales (Qty.)", "Qty. on Sales Order", "Qty. on Purch. Order", Item_GT."Purchases (Qty.)");
            B_G[i_L] := Item_GT."Net Invoiced Qty.";
            V_G[i_L] := Item_GT."Sales (Qty.)";
            A_G[i_L] := Item_GT."Qty. on Sales Order";
            O_G[i_L] := Item_GT."Qty. on Purch. Order";
            E_G[i_L] := Item_GT."Purchases (Qty.)";
            FT_G[i_L] := B_G[i_L] - A_G[i_L] + O_G[i_L];
            BG_G := BG_G + Item_GT."Net Invoiced Qty.";
            VG_G := VG_G + Item_GT."Sales (Qty.)";
            AG_G := AG_G + Item_GT."Qty. on Sales Order";
            OG_G := OG_G + Item_GT."Qty. on Purch. Order";
            EG_G := EG_G + Item_GT."Purchases (Qty.)";
            if FT_G[i_L] > 0 then
                FTG_G := FTG_G + FT_G[i_L];

            if DateFilterString_P <> '' then begin
                Item_GT.SetFilter("Date Filter", DateFilterString_P);
                Item_GT.CalcFields("Net Invoiced Qty.", "Qty. on Sales Order", "Qty. on Purch. Order");
                F_G[i_L] := Item_GT."Net Invoiced Qty." + Item_GT."Qty. on Purch. Order" - Item_GT."Qty. on Sales Order";
                if F_G[i_L] > 0 then
                    FG_G := FG_G + F_G[i_L];
            end;
        end;

        CreatePurchaseLine(SizeRunsAssi_GT."Size Run", ColoursAssi_GT."Colour Code", EG_G);
        CreateSalesLine(SizeRunsAssi_GT."Size Run", ColoursAssi_GT."Colour Code", VG_G);
        CreateEmptyLine(SizeRunsAssi_GT."Size Run", ColoursAssi_GT."Colour Code", '');
        CreateInventoryLine(SizeRunsAssi_GT."Size Run", ColoursAssi_GT."Colour Code", BG_G);
        if OG_G <> 0 then begin
            PurchaseLine2_GT.Init();
            PurchaseLine2_GT."Document No." := '';
            PurchaseLine2_GT."No." := Item_GT."No.";
            PurchaseLine2_GT."Location Code" := LocationCode_G;
            PurchaseLine2_GT."BET FN Colour" := ColoursAssi_GT."Colour Code";
            PurchaseLine2_GT."BET FN Size Run" := SizeRunsAssi_GT."Size Run";
            PurchaseLine2_GT."Outstanding Quantity" := OG_G;
            CreateOrderLine(PurchaseLine2_GT);
        end;
        if AG_G <> 0 then begin
            SalesLine2_GT.Init();
            SalesLine2_GT."Document No." := '';
            SalesLine2_GT."No." := Item_GT."No.";
            SalesLine2_GT."Location Code" := LocationCode_G;
            SalesLine2_GT."BET FN Colour" := ColoursAssi_GT."Colour Code";
            SalesLine2_GT."BET FN Size Run" := SizeRunsAssi_GT."Size Run";
            SalesLine2_GT."Outstanding Quantity" := AG_G;
            CreateSalesOrderLine(SalesLine2_GT, true);
        end;
        CreateEmptyLine(SizeRunsAssi_GT."Size Run", ColoursAssi_GT."Colour Code", '');

        // Verfügbarkeit
        CreateAvailLine(SizeRunsAssi_GT."Size Run", ColoursAssi_GT."Colour Code", FG_G);
        CreateDisposableLine(SizeRunsAssi_GT."Size Run", ColoursAssi_GT."Colour Code", FTG_G);
        CreateEmptyLine(SizeRunsAssi_GT."Size Run", ColoursAssi_GT."Colour Code", '');

        // 2. Order
        PurchaseLine_GT.Reset();
        PurchaseLine_GT.SetCurrentKey("Document Type", Type, "No.", "Expected Receipt Date");
        PurchaseLine_GT.SetRange("Document Type", PurchaseLine_GT."Document Type"::Order);
        PurchaseLine_GT.SetRange(Type, PurchaseLine_GT.Type::Item);
        PurchaseLine_GT.SetRange("No.", Item_GT."No.");
        if PurchaseLine_GT.Find('-') then
            repeat
                TempInventoryMatrix_GT.Reset();
                TempInventoryMatrix_GT.SetRange("Item No.", PurchaseLine_GT."No.");
                TempInventoryMatrix_GT.SetRange(Colour, PurchaseLine_GT."BET FN Colour");
                TempInventoryMatrix_GT.SetRange("Size Run", PurchaseLine_GT."BET FN Size Run");
                TempInventoryMatrix_GT.SetRange(Date, PurchaseLine_GT."Expected Receipt Date");
                TempInventoryMatrix_GT.SetRange("Document No.", PurchaseLine_GT."Document No.");
                TempInventoryMatrix_GT.SetRange("Line Type", TempInventoryMatrix_GT."Line Type"::"Purch. Order");
                if not TempInventoryMatrix_GT.Find('+') then begin
                    Clear(A_G);
                    Clear(AG_G);
                    Clear(F_G);
                    Clear(FG_G);
                    PurchaseLine2_GT.Reset();
                    PurchaseLine2_GT.SetCurrentKey("Document Type", "Document No.", Type, "No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
                    PurchaseLine2_GT.SetRange("Document Type", PurchaseLine_GT."Document Type");
                    PurchaseLine2_GT.SetRange("Document No.", PurchaseLine_GT."Document No.");
                    PurchaseLine2_GT.SetRange(Type, PurchaseLine2_GT.Type::Item);
                    PurchaseLine2_GT.SetRange("No.", PurchaseLine_GT."No.");
                    PurchaseLine2_GT.SetRange("BET FN Colour", PurchaseLine_GT."BET FN Colour");
                    PurchaseLine2_GT.SetRange("BET FN Size Run", PurchaseLine_GT."BET FN Size Run");
                    PurchaseLine2_GT.Find('-');
                    for i_L := 1 to k_G do begin
                        PurchaseLine2_GT.SetRange("BET FN Size", G_G[i_L]);
                        PurchaseLine2_GT.CalcSums("Outstanding Quantity");
                        A_G[i_L] := PurchaseLine2_GT."Outstanding Quantity";
                        AG_G := AG_G + PurchaseLine2_GT."Outstanding Quantity";
                        Item_GT.SetRange("BET FN Sizes Filter", G_G[i_L]);
                        Item_GT.SetRange("Date Filter", 0D, PurchaseLine_GT."Expected Receipt Date");
                        Item_GT.CalcFields("Net Invoiced Qty.", "Qty. on Sales Order", "Qty. on Purch. Order");
                        F_G[i_L] := Item_GT."Net Invoiced Qty." + Item_GT."Qty. on Purch. Order" - Item_GT."Qty. on Sales Order";
                        if F_G[i_L] > 0 then
                            FG_G := FG_G + F_G[i_L];
                    end;
                    if AG_G <> 0 then begin
                        CreateOrderLine(PurchaseLine2_GT);
                        CreateAvailLine(SizeRunsAssi_GT."Size Run", ColoursAssi_GT."Colour Code", FG_G);
                    end;
                end;
            until PurchaseLine_GT.Next() = 0;

        CreateEmptyLine(SizeRunsAssi_GT."Size Run", ColoursAssi_GT."Colour Code", '');
        CreateEmptyLine(SizeRunsAssi_GT."Size Run", ColoursAssi_GT."Colour Code", '');


        // 3. Aufträge
        SalesLine_GT.Reset();
        SalesLine_GT.SetCurrentKey("Document Type", Type, "No.", "Shipment Date", "BET FN Size Run", "BET FN Colour", "Document No.", "Location Code", "BET FN Size");
        SalesLine_GT.SetRange("Document Type", SalesLine_GT."Document Type"::Order);
        SalesLine_GT.SetRange(Type, SalesLine_GT.Type::Item);
        SalesLine_GT.SetRange("No.", Item_GT."No.");
        if SalesLine_GT.Find('-') then
            repeat
                TempInventoryMatrix_GT.Reset();
                TempInventoryMatrix_GT.SetRange("Item No.", SalesLine_GT."No.");
                TempInventoryMatrix_GT.SetRange(Colour, SalesLine_GT."BET FN Colour");
                TempInventoryMatrix_GT.SetRange("Size Run", SalesLine_GT."BET FN Size Run");
                TempInventoryMatrix_GT.SetRange(Date, SalesLine_GT."Shipment Date");
                TempInventoryMatrix_GT.SetRange("Document No.", SalesLine_GT."Document No.");
                TempInventoryMatrix_GT.SetRange("Line Type", TempInventoryMatrix_GT."Line Type"::"Sales Order");
                if not TempInventoryMatrix_GT.Find('+') then begin
                    Clear(A_G);
                    Clear(AG_G);
                    Clear(F_G);
                    Clear(FG_G);

                    SalesLine2_GT.Reset();
                    SalesLine2_GT.SetCurrentKey("Document Type", "Document No.", Type, "No.", "BET FN Size Run", "BET FN Size", "BET FN Colour", "Location Code");
                    SalesLine2_GT.SetRange("Document Type", SalesLine_GT."Document Type");
                    SalesLine2_GT.SetRange("Document No.", SalesLine_GT."Document No.");
                    SalesLine2_GT.SetRange(Type, SalesLine2_GT.Type::Item);
                    SalesLine2_GT.SetRange("No.", SalesLine_GT."No.");
                    SalesLine2_GT.SetRange("BET FN Size Run", SalesLine_GT."BET FN Size Run");
                    SalesLine2_GT.SetRange("BET FN Colour", SalesLine_GT."BET FN Colour");
                    SalesLine2_GT.Find('-');
                    for i_L := 1 to k_G do begin
                        SalesLine2_GT.SetRange("BET FN Size", G_G[i_L]);
                        SalesLine2_GT.CalcSums("Outstanding Quantity");
                        A_G[i_L] := SalesLine2_GT."Outstanding Quantity";
                        AG_G := AG_G + SalesLine2_GT."Outstanding Quantity";

                        Item_GT.SetRange("BET FN Sizes Filter", G_G[i_L]);
                        Item_GT.SetRange("Date Filter", 0D, SalesLine_GT."Shipment Date");
                        Item_GT.CalcFields("Net Invoiced Qty.", "Qty. on Sales Order", "Qty. on Purch. Order");
                        F_G[i_L] := Item_GT."Net Invoiced Qty." + Item_GT."Qty. on Purch. Order" - Item_GT."Qty. on Sales Order";
                        if F_G[i_L] > 0 then
                            FG_G := FG_G + F_G[i_L];

                    end;
                    if AG_G <> 0 then begin
                        TempInventoryMatrix_GT.SetRange("Line Type", TempInventoryMatrix_GT."Line Type"::Available);
                        TempInventoryMatrix_GT.SetRange("Document No.", '');
                        if not TempInventoryMatrix_GT.Find('+') then
                            CreateAvailLine(SizeRunsAssi_GT."Size Run", ColoursAssi_GT."Colour Code", FG_G);
                        CreateSalesOrderLine(SalesLine2_GT, false);
                    end;
                end;
            until SalesLine_GT.Next() = 0;
        CreateEmptyLine(SizeRunsAssi_GT."Size Run", ColoursAssi_GT."Colour Code", '');
        CreateEmptyLine(SizeRunsAssi_GT."Size Run", ColoursAssi_GT."Colour Code", '');
    end;

    procedure CreateSizeLine(SizeRun_P: Code[10]; Colour_P: Code[35])
    begin
        TempInventoryMatrix_GT.Init();
        TempInventoryMatrix_GT."Item No." := Item2_GT."No.";
        TempInventoryMatrix_GT.Colour := Colour_P;
        TempInventoryMatrix_GT."Line Type" := TempInventoryMatrix_GT."Line Type"::Size;
        TempInventoryMatrix_GT.Text := SizeRun_P;
        TempInventoryMatrix_GT."Size Run" := SizeRun_P;
        TempInventoryMatrix_GT."Location Code" := 'Größe';
        lfd_G := lfd_G + 100;
        TempInventoryMatrix_GT."Line No." := lfd_G;
        TempInventoryMatrix_GT."Field 1" := G_G[1];
        TempInventoryMatrix_GT."Field 2" := G_G[2];
        TempInventoryMatrix_GT."Field 3" := G_G[3];
        TempInventoryMatrix_GT."Field 4" := G_G[4];
        TempInventoryMatrix_GT."Field 5" := G_G[5];
        TempInventoryMatrix_GT."Field 6" := G_G[6];
        TempInventoryMatrix_GT."Field 7" := G_G[7];
        TempInventoryMatrix_GT."Field 8" := G_G[8];
        TempInventoryMatrix_GT."Field 9" := G_G[9];
        TempInventoryMatrix_GT."Field 10" := G_G[10];
        TempInventoryMatrix_GT."Field 14" := G_G[11];
        TempInventoryMatrix_GT."Field 15" := G_G[12];
        TempInventoryMatrix_GT."Field 16" := G_G[13];
        TempInventoryMatrix_GT."Field 17" := G_G[14];
        TempInventoryMatrix_GT."Field 18" := G_G[15];
        TempInventoryMatrix_GT."Field 19" := G_G[16];
        TempInventoryMatrix_GT."Field 20" := G_G[17];
        TempInventoryMatrix_GT."Field 18" := G_G[18];
        TempInventoryMatrix_GT."Field 19" := G_G[19];
        TempInventoryMatrix_GT."Field 20" := G_G[20];
        TempInventoryMatrix_GT.Insert();
    end;

    procedure CreateEmptyLine(SizeRun_P: Code[10]; Colour_P: Code[35]; TextString_P: Text[50])
    begin
        TempInventoryMatrix_GT.Init();
        TempInventoryMatrix_GT."Document No." := '';
        TempInventoryMatrix_GT.Date := 0D;
        TempInventoryMatrix_GT."Item No." := Item2_GT."No.";
        TempInventoryMatrix_GT.Colour := Colour_P;
        TempInventoryMatrix_GT."Line Type" := TempInventoryMatrix_GT."Line Type"::" ";
        TempInventoryMatrix_GT."Size Run" := SizeRun_P;
        TempInventoryMatrix_GT."Location Code" := '';
        TempInventoryMatrix_GT.Text := TextString_P;
        lfd_G := lfd_G + 100;
        TempInventoryMatrix_GT."Line No." := lfd_G;
        TempInventoryMatrix_GT.Insert();
    end;

    procedure CreatePurchaseLine(SizeRun_P: Code[10]; Colour_P: Code[35]; Summary_P: Decimal)
    var
        ColoursAssi_LT: Record "BET FN Colours Assigned";
    begin
        TempInventoryMatrix_GT.Init();
        TempInventoryMatrix_GT."Item No." := Item2_GT."No.";
        TempInventoryMatrix_GT.Colour := Colour_P;
        TempInventoryMatrix_GT."Size Run" := SizeRun_P;
        TempInventoryMatrix_GT."Location Code" := CopyStr(LocationCode_G, 1, MaxStrLen(TempInventoryMatrix_GT."Location Code"));
        TempInventoryMatrix_GT."Line Type" := TempInventoryMatrix_GT."Line Type"::Purchase;
        if not ColoursAssi_LT.Get(Item2_GT."No.", Colour_P) then
            ColoursAssi_LT.Init();
        TempInventoryMatrix_GT.Text := CopyStr(Colour_P + ' ' + ColoursAssi_LT."Colour Description", 1, 50);
        lfd_G := lfd_G + 100;
        TempInventoryMatrix_GT."Line No." := lfd_G;
        if E_G[1] <> 0 then
            TempInventoryMatrix_GT."Field 1" := Format(E_G[1]);
        if E_G[2] <> 0 then
            TempInventoryMatrix_GT."Field 2" := Format(E_G[2]);
        if E_G[3] <> 0 then
            TempInventoryMatrix_GT."Field 3" := Format(E_G[3]);
        if E_G[4] <> 0 then
            TempInventoryMatrix_GT."Field 4" := Format(E_G[4]);
        if E_G[5] <> 0 then
            TempInventoryMatrix_GT."Field 5" := Format(E_G[5]);
        if E_G[6] <> 0 then
            TempInventoryMatrix_GT."Field 6" := Format(E_G[6]);
        if E_G[7] <> 0 then
            TempInventoryMatrix_GT."Field 7" := Format(E_G[7]);
        if E_G[8] <> 0 then
            TempInventoryMatrix_GT."Field 8" := Format(E_G[8]);
        if E_G[9] <> 0 then
            TempInventoryMatrix_GT."Field 9" := Format(E_G[9]);
        if E_G[10] <> 0 then
            TempInventoryMatrix_GT."Field 10" := Format(E_G[10]);
        if E_G[11] <> 0 then
            TempInventoryMatrix_GT."Field 14" := Format(E_G[11]);
        if E_G[12] <> 0 then
            TempInventoryMatrix_GT."Field 15" := Format(E_G[12]);
        if E_G[13] <> 0 then
            TempInventoryMatrix_GT."Field 16" := Format(E_G[13]);
        if E_G[14] <> 0 then
            TempInventoryMatrix_GT."Field 17" := Format(E_G[14]);
        if E_G[15] <> 0 then
            TempInventoryMatrix_GT."Field 18" := Format(E_G[15]);
        if E_G[16] <> 0 then
            TempInventoryMatrix_GT."Field 19" := Format(E_G[16]);
        if E_G[17] <> 0 then
            TempInventoryMatrix_GT."Field 20" := Format(E_G[17]);
        if E_G[18] <> 0 then
            TempInventoryMatrix_GT."Field 18" := Format(E_G[18]);
        if E_G[19] <> 0 then
            TempInventoryMatrix_GT."Field 19" := Format(E_G[19]);
        if E_G[20] <> 0 then
            TempInventoryMatrix_GT."Field 20" := Format(E_G[20]);
        TempInventoryMatrix_GT."Total Quantity" := Summary_P;
        TempInventoryMatrix_GT.Insert();
    end;

    procedure CreateInventoryLine(Sizerun_P: Code[10]; Colour_P: Code[35]; Summary_P: Decimal)
    var
        ColoursAssi_LT: Record "BET FN Colours Assigned";
    begin
        TempInventoryMatrix_GT.Init();
        TempInventoryMatrix_GT."Item No." := Item2_GT."No.";
        TempInventoryMatrix_GT.Colour := Colour_P;
        TempInventoryMatrix_GT."Size Run" := Sizerun_P;
        TempInventoryMatrix_GT."Location Code" := LocationCode_G;
        TempInventoryMatrix_GT."Line Type" := TempInventoryMatrix_GT."Line Type"::Inventory;
        if not ColoursAssi_LT.Get(Item2_GT."No.", Colour_P) then
            ColoursAssi_LT.Init();
        TempInventoryMatrix_GT.Text := CopyStr(Colour_P + ' ' + ColoursAssi_LT."Colour Description", 1, 50);

        lfd_G := lfd_G + 100;
        TempInventoryMatrix_GT."Line No." := lfd_G;
        if B_G[1] <> 0 then
            TempInventoryMatrix_GT."Field 1" := Format(B_G[1]);
        if B_G[2] <> 0 then
            TempInventoryMatrix_GT."Field 2" := Format(B_G[2]);
        if B_G[3] <> 0 then
            TempInventoryMatrix_GT."Field 3" := Format(B_G[3]);
        if B_G[4] <> 0 then
            TempInventoryMatrix_GT."Field 4" := Format(B_G[4]);
        if B_G[5] <> 0 then
            TempInventoryMatrix_GT."Field 5" := Format(B_G[5]);
        if B_G[6] <> 0 then
            TempInventoryMatrix_GT."Field 6" := Format(B_G[6]);
        if B_G[7] <> 0 then
            TempInventoryMatrix_GT."Field 7" := Format(B_G[7]);
        if B_G[8] <> 0 then
            TempInventoryMatrix_GT."Field 8" := Format(B_G[8]);
        if B_G[9] <> 0 then
            TempInventoryMatrix_GT."Field 9" := Format(B_G[9]);
        if B_G[10] <> 0 then
            TempInventoryMatrix_GT."Field 10" := Format(B_G[10]);
        if B_G[11] <> 0 then
            TempInventoryMatrix_GT."Field 14" := Format(B_G[11]);
        if B_G[12] <> 0 then
            TempInventoryMatrix_GT."Field 15" := Format(B_G[12]);
        if B_G[13] <> 0 then
            TempInventoryMatrix_GT."Field 16" := Format(B_G[13]);
        if B_G[14] <> 0 then
            TempInventoryMatrix_GT."Field 17" := Format(B_G[14]);
        if B_G[15] <> 0 then
            TempInventoryMatrix_GT."Field 18" := Format(B_G[15]);
        if B_G[16] <> 0 then
            TempInventoryMatrix_GT."Field 19" := Format(B_G[16]);
        if B_G[17] <> 0 then
            TempInventoryMatrix_GT."Field 20" := Format(B_G[17]);
        if B_G[18] <> 0 then
            TempInventoryMatrix_GT."Field 18" := Format(B_G[18]);
        if B_G[19] <> 0 then
            TempInventoryMatrix_GT."Field 19" := Format(B_G[19]);
        if B_G[20] <> 0 then
            TempInventoryMatrix_GT."Field 20" := Format(B_G[20]);
        TempInventoryMatrix_GT."Total Quantity" := Summary_P;
        TempInventoryMatrix_GT.Insert();
    end;

    procedure CreateSalesLine(SizeRun_P: Code[10]; Colour_P: Code[35]; Summary_P: Decimal)
    var
        ColoursAssi_LT: Record "BET FN Colours Assigned";
    begin
        TempInventoryMatrix_GT.Init();
        TempInventoryMatrix_GT."Item No." := Item2_GT."No.";
        TempInventoryMatrix_GT.Colour := Colour_P;
        TempInventoryMatrix_GT."Size Run" := SizeRun_P;
        TempInventoryMatrix_GT."Location Code" := LocationCode_G;
        TempInventoryMatrix_GT."Line Type" := TempInventoryMatrix_GT."Line Type"::Sale;
        if not ColoursAssi_LT.Get(Item2_GT."No.", Colour_P) then
            ColoursAssi_LT.Init();
        TempInventoryMatrix_GT.Text := CopyStr(Colour_P + ' ' + ColoursAssi_LT."Colour Description", 1, 50);

        lfd_G := lfd_G + 100;
        TempInventoryMatrix_GT."Line No." := lfd_G;
        if V_G[1] <> 0 then
            TempInventoryMatrix_GT."Field 1" := Format(V_G[1]);
        if V_G[2] <> 0 then
            TempInventoryMatrix_GT."Field 2" := Format(V_G[2]);
        if V_G[3] <> 0 then
            TempInventoryMatrix_GT."Field 3" := Format(V_G[3]);
        if V_G[4] <> 0 then
            TempInventoryMatrix_GT."Field 4" := Format(V_G[4]);
        if V_G[5] <> 0 then
            TempInventoryMatrix_GT."Field 5" := Format(V_G[5]);
        if V_G[6] <> 0 then
            TempInventoryMatrix_GT."Field 6" := Format(V_G[6]);
        if V_G[7] <> 0 then
            TempInventoryMatrix_GT."Field 7" := Format(V_G[7]);
        if V_G[8] <> 0 then
            TempInventoryMatrix_GT."Field 8" := Format(V_G[8]);
        if V_G[9] <> 0 then
            TempInventoryMatrix_GT."Field 9" := Format(V_G[9]);
        if V_G[10] <> 0 then
            TempInventoryMatrix_GT."Field 10" := Format(V_G[10]);
        if V_G[11] <> 0 then
            TempInventoryMatrix_GT."Field 14" := Format(V_G[11]);
        if V_G[12] <> 0 then
            TempInventoryMatrix_GT."Field 15" := Format(V_G[12]);
        if V_G[13] <> 0 then
            TempInventoryMatrix_GT."Field 16" := Format(V_G[13]);
        if V_G[14] <> 0 then
            TempInventoryMatrix_GT."Field 17" := Format(V_G[14]);
        if V_G[15] <> 0 then
            TempInventoryMatrix_GT."Field 18" := Format(V_G[15]);
        if V_G[16] <> 0 then
            TempInventoryMatrix_GT."Field 19" := Format(V_G[16]);
        if V_G[17] <> 0 then
            TempInventoryMatrix_GT."Field 20" := Format(V_G[17]);
        if V_G[18] <> 0 then
            TempInventoryMatrix_GT."Field 18" := Format(V_G[18]);
        if V_G[19] <> 0 then
            TempInventoryMatrix_GT."Field 19" := Format(V_G[19]);
        if V_G[20] <> 0 then
            TempInventoryMatrix_GT."Field 20" := Format(V_G[20]);
        TempInventoryMatrix_GT."Total Quantity" := Summary_P;
        TempInventoryMatrix_GT.Insert();
    end;

    procedure CreateAvailLine(SizeRun_P: Code[10]; Colour_P: Code[35]; Summary_P: Decimal)
    begin
        TempInventoryMatrix_GT.Init();
        TempInventoryMatrix_GT."Item No." := Item2_GT."No.";
        TempInventoryMatrix_GT.Colour := Colour_P;
        TempInventoryMatrix_GT."Size Run" := SizeRun_P;
        TempInventoryMatrix_GT."Location Code" := LocationCode_G;
        TempInventoryMatrix_GT."Line Type" := TempInventoryMatrix_GT."Line Type"::Available;
        if Item_GT.GetFilter("Date Filter") <> '' then
            TempInventoryMatrix_GT.Date := Item_GT.GetRangeMax("Date Filter");
        lfd_G := lfd_G + 100;
        TempInventoryMatrix_GT."Line No." := lfd_G;
        if F_G[1] <> 0 then
            TempInventoryMatrix_GT."Field 1" := Format(F_G[1]);
        if F_G[2] <> 0 then
            TempInventoryMatrix_GT."Field 2" := Format(F_G[2]);
        if F_G[3] <> 0 then
            TempInventoryMatrix_GT."Field 3" := Format(F_G[3]);
        if F_G[4] <> 0 then
            TempInventoryMatrix_GT."Field 4" := Format(F_G[4]);
        if F_G[5] <> 0 then
            TempInventoryMatrix_GT."Field 5" := Format(F_G[5]);
        if F_G[6] <> 0 then
            TempInventoryMatrix_GT."Field 6" := Format(F_G[6]);
        if F_G[7] <> 0 then
            TempInventoryMatrix_GT."Field 7" := Format(F_G[7]);
        if F_G[8] <> 0 then
            TempInventoryMatrix_GT."Field 8" := Format(F_G[8]);
        if F_G[9] <> 0 then
            TempInventoryMatrix_GT."Field 9" := Format(F_G[9]);
        if F_G[10] <> 0 then
            TempInventoryMatrix_GT."Field 10" := Format(F_G[10]);
        if F_G[11] <> 0 then
            TempInventoryMatrix_GT."Field 14" := Format(F_G[11]);
        if F_G[12] <> 0 then
            TempInventoryMatrix_GT."Field 15" := Format(F_G[12]);
        if F_G[13] <> 0 then
            TempInventoryMatrix_GT."Field 16" := Format(F_G[13]);
        if F_G[14] <> 0 then
            TempInventoryMatrix_GT."Field 17" := Format(F_G[14]);
        if F_G[15] <> 0 then
            TempInventoryMatrix_GT."Field 18" := Format(F_G[15]);
        if F_G[16] <> 0 then
            TempInventoryMatrix_GT."Field 19" := Format(F_G[16]);
        if F_G[17] <> 0 then
            TempInventoryMatrix_GT."Field 20" := Format(F_G[17]);
        if F_G[18] <> 0 then
            TempInventoryMatrix_GT."Field 18" := Format(F_G[18]);
        if F_G[19] <> 0 then
            TempInventoryMatrix_GT."Field 19" := Format(F_G[19]);
        if F_G[20] <> 0 then
            TempInventoryMatrix_GT."Field 20" := Format(F_G[20]);
        TempInventoryMatrix_GT."Total Quantity" := Summary_P;
        TempInventoryMatrix_GT.Insert();
    end;

    procedure CreateDisposableLine(SizeRun_P: Code[10]; Colour_P: Code[35]; Summary_P: Decimal)
    var
        DisposableLbl: Label 'disposable', MaxLength = 50;
    begin
        TempInventoryMatrix_GT.Init();
        TempInventoryMatrix_GT."Item No." := Item2_GT."No.";
        TempInventoryMatrix_GT.Colour := Colour_P;
        TempInventoryMatrix_GT."Size Run" := SizeRun_P;
        TempInventoryMatrix_GT."Location Code" := LocationCode_G;
        TempInventoryMatrix_GT."Line Type" := TempInventoryMatrix_GT."Line Type"::"Free Available";
        TempInventoryMatrix_GT.Text := DisposableLbl;

        lfd_G := lfd_G + 100;
        TempInventoryMatrix_GT."Line No." := lfd_G;
        if FT_G[1] <> 0 then
            TempInventoryMatrix_GT."Field 1" := Format(FT_G[1]);
        if FT_G[2] <> 0 then
            TempInventoryMatrix_GT."Field 2" := Format(FT_G[2]);
        if FT_G[3] <> 0 then
            TempInventoryMatrix_GT."Field 3" := Format(FT_G[3]);
        if FT_G[4] <> 0 then
            TempInventoryMatrix_GT."Field 4" := Format(FT_G[4]);
        if FT_G[5] <> 0 then
            TempInventoryMatrix_GT."Field 5" := Format(FT_G[5]);
        if FT_G[6] <> 0 then
            TempInventoryMatrix_GT."Field 6" := Format(FT_G[6]);
        if FT_G[7] <> 0 then
            TempInventoryMatrix_GT."Field 7" := Format(FT_G[7]);
        if FT_G[8] <> 0 then
            TempInventoryMatrix_GT."Field 8" := Format(FT_G[8]);
        if FT_G[9] <> 0 then
            TempInventoryMatrix_GT."Field 9" := Format(FT_G[9]);
        if FT_G[10] <> 0 then
            TempInventoryMatrix_GT."Field 10" := Format(FT_G[10]);
        if FT_G[11] <> 0 then
            TempInventoryMatrix_GT."Field 14" := Format(FT_G[11]);
        if FT_G[12] <> 0 then
            TempInventoryMatrix_GT."Field 15" := Format(FT_G[12]);
        if FT_G[13] <> 0 then
            TempInventoryMatrix_GT."Field 16" := Format(FT_G[13]);
        if FT_G[14] <> 0 then
            TempInventoryMatrix_GT."Field 17" := Format(FT_G[14]);
        if FT_G[15] <> 0 then
            TempInventoryMatrix_GT."Field 18" := Format(FT_G[15]);
        if FT_G[16] <> 0 then
            TempInventoryMatrix_GT."Field 19" := Format(FT_G[16]);
        if FT_G[17] <> 0 then
            TempInventoryMatrix_GT."Field 20" := Format(FT_G[17]);
        if FT_G[18] <> 0 then
            TempInventoryMatrix_GT."Field 18" := Format(FT_G[18]);
        if FT_G[19] <> 0 then
            TempInventoryMatrix_GT."Field 19" := Format(FT_G[19]);
        if FT_G[20] <> 0 then
            TempInventoryMatrix_GT."Field 20" := Format(FT_G[20]);
        TempInventoryMatrix_GT."Total Quantity" := Summary_P;
        TempInventoryMatrix_GT.Insert();
    end;

    procedure CreateOrderLine(PurchLine_PT: Record "Purchase Line")
    var
        ColoursAssi_LT: Record "BET FN Colours Assigned";
    begin
        TempInventoryMatrix_GT.Init();
        TempInventoryMatrix_GT."Item No." := PurchLine_PT."No.";
        TempInventoryMatrix_GT.Colour := PurchLine_PT."BET FN Colour";
        TempInventoryMatrix_GT."Size Run" := PurchLine_PT."BET FN Size Run";
        TempInventoryMatrix_GT."Location Code" := CopyStr(PurchLine_PT."Document No.", 1, MaxStrLen(TempInventoryMatrix_GT."Location Code"));
        TempInventoryMatrix_GT.Date := PurchLine_PT."Expected Receipt Date";
        TempInventoryMatrix_GT."Document No." := PurchLine_PT."Document No.";
        TempInventoryMatrix_GT."Line Type" := TempInventoryMatrix_GT."Line Type"::"Purch. Order";
        if not ColoursAssi_LT.Get(PurchLine_PT."No.", PurchLine_PT."BET FN Colour") then
            ColoursAssi_LT.Init();
        TempInventoryMatrix_GT.Text := CopyStr(PurchLine_PT."BET FN Colour" + ' ' + ColoursAssi_LT."Colour Description", 1, 50);

        lfd_G := lfd_G + 100;
        TempInventoryMatrix_GT."Line No." := lfd_G;
        if O_G[1] <> 0 then
            TempInventoryMatrix_GT."Field 1" := Format(O_G[1]);
        if O_G[2] <> 0 then
            TempInventoryMatrix_GT."Field 2" := Format(O_G[2]);
        if O_G[3] <> 0 then
            TempInventoryMatrix_GT."Field 3" := Format(O_G[3]);
        if O_G[4] <> 0 then
            TempInventoryMatrix_GT."Field 4" := Format(O_G[4]);
        if O_G[5] <> 0 then
            TempInventoryMatrix_GT."Field 5" := Format(O_G[5]);
        if O_G[6] <> 0 then
            TempInventoryMatrix_GT."Field 6" := Format(O_G[6]);
        if O_G[7] <> 0 then
            TempInventoryMatrix_GT."Field 7" := Format(O_G[7]);
        if O_G[8] <> 0 then
            TempInventoryMatrix_GT."Field 8" := Format(O_G[8]);
        if O_G[9] <> 0 then
            TempInventoryMatrix_GT."Field 9" := Format(O_G[9]);
        if O_G[10] <> 0 then
            TempInventoryMatrix_GT."Field 10" := Format(O_G[10]);
        if O_G[11] <> 0 then
            TempInventoryMatrix_GT."Field 14" := Format(O_G[11]);
        if O_G[12] <> 0 then
            TempInventoryMatrix_GT."Field 15" := Format(O_G[12]);
        if O_G[13] <> 0 then
            TempInventoryMatrix_GT."Field 16" := Format(O_G[13]);
        if O_G[14] <> 0 then
            TempInventoryMatrix_GT."Field 17" := Format(O_G[14]);
        if O_G[15] <> 0 then
            TempInventoryMatrix_GT."Field 18" := Format(O_G[15]);
        if O_G[16] <> 0 then
            TempInventoryMatrix_GT."Field 19" := Format(O_G[16]);
        if O_G[17] <> 0 then
            TempInventoryMatrix_GT."Field 20" := Format(O_G[17]);
        if O_G[18] <> 0 then
            TempInventoryMatrix_GT."Field 18" := Format(O_G[18]);
        if O_G[19] <> 0 then
            TempInventoryMatrix_GT."Field 19" := Format(O_G[19]);
        if O_G[20] <> 0 then
            TempInventoryMatrix_GT."Field 20" := Format(O_G[20]);
        TempInventoryMatrix_GT."Total Quantity" := OG_G;
        TempInventoryMatrix_GT.Insert();
    end;

    procedure CreateSalesOrderLine(SalesLine_PT: Record "Sales Line"; SumLine_P: Boolean)
    var
        ColoursAssi_LT: Record "BET FN Colours Assigned";
        Customer_LT: Record Customer;
        SalesHeader_LT: Record "Sales Header";
    begin
        TempInventoryMatrix_GT.Init();
        TempInventoryMatrix_GT."Item No." := SalesLine_PT."No.";
        TempInventoryMatrix_GT.Colour := SalesLine_PT."BET FN Colour";
        TempInventoryMatrix_GT."Size Run" := SalesLine_PT."BET FN Size Run";
        TempInventoryMatrix_GT."Location Code" := CopyStr(SalesLine_PT."Document No.", 1, MaxStrLen(TempInventoryMatrix_GT."Location Code"));
        TempInventoryMatrix_GT.Date := SalesLine_PT."Shipment Date";
        TempInventoryMatrix_GT."Document No." := SalesLine_PT."Document No.";
        TempInventoryMatrix_GT."Line Type" := TempInventoryMatrix_GT."Line Type"::"Sales Order";

        if not ColoursAssi_LT.Get(SalesLine_PT."No.", SalesLine_PT."BET FN Colour") then
            ColoursAssi_LT.Init();
        if SumLine_P then
            TempInventoryMatrix_GT.Text := CopyStr(SalesLine_PT."BET FN Colour" + ' ' + ColoursAssi_LT."Colour Description", 1, 50)
        else
            if SalesLine_PT."Document No." <> '' then begin
                SalesHeader_LT.Get(SalesHeader_LT."Document Type"::Order, SalesLine_PT."Document No.");
                Customer_LT.Get(SalesHeader_LT."Sell-to Customer No.");
                TempInventoryMatrix_GT.Text := CopyStr(Customer_LT."No." + ' ' + Customer_LT.Name, 1, 50);
            end;

        lfd_G := lfd_G + 100;
        TempInventoryMatrix_GT."Line No." := lfd_G;
        if A_G[1] <> 0 then
            TempInventoryMatrix_GT."Field 1" := Format(A_G[1]);
        if A_G[2] <> 0 then
            TempInventoryMatrix_GT."Field 2" := Format(A_G[2]);
        if A_G[3] <> 0 then
            TempInventoryMatrix_GT."Field 3" := Format(A_G[3]);
        if A_G[4] <> 0 then
            TempInventoryMatrix_GT."Field 4" := Format(A_G[4]);
        if A_G[5] <> 0 then
            TempInventoryMatrix_GT."Field 5" := Format(A_G[5]);
        if A_G[6] <> 0 then
            TempInventoryMatrix_GT."Field 6" := Format(A_G[6]);
        if A_G[7] <> 0 then
            TempInventoryMatrix_GT."Field 7" := Format(A_G[7]);
        if A_G[8] <> 0 then
            TempInventoryMatrix_GT."Field 8" := Format(A_G[8]);
        if A_G[9] <> 0 then
            TempInventoryMatrix_GT."Field 9" := Format(A_G[9]);
        if A_G[10] <> 0 then
            TempInventoryMatrix_GT."Field 10" := Format(A_G[10]);
        if A_G[11] <> 0 then
            TempInventoryMatrix_GT."Field 14" := Format(A_G[11]);
        if A_G[12] <> 0 then
            TempInventoryMatrix_GT."Field 15" := Format(A_G[12]);
        if A_G[13] <> 0 then
            TempInventoryMatrix_GT."Field 16" := Format(A_G[13]);
        if A_G[14] <> 0 then
            TempInventoryMatrix_GT."Field 17" := Format(A_G[14]);
        if A_G[15] <> 0 then
            TempInventoryMatrix_GT."Field 18" := Format(A_G[15]);
        if A_G[16] <> 0 then
            TempInventoryMatrix_GT."Field 19" := Format(A_G[16]);
        if A_G[17] <> 0 then
            TempInventoryMatrix_GT."Field 20" := Format(A_G[17]);
        if A_G[18] <> 0 then
            TempInventoryMatrix_GT."Field 18" := Format(A_G[18]);
        if A_G[19] <> 0 then
            TempInventoryMatrix_GT."Field 19" := Format(A_G[19]);
        if A_G[20] <> 0 then
            TempInventoryMatrix_GT."Field 20" := Format(A_G[20]);
        TempInventoryMatrix_GT."Total Quantity" := AG_G;
        TempInventoryMatrix_GT.Insert();
    end;

    procedure StartTempCreation(var Item_PT: Record Item; var InventoryMatrix_PT: Record "BET FN Inventory Matrix")
    begin
        ColoursAssi_GT.SetRange("Item No.", Item_PT."No.");
        if Item_PT.GetFilter("BET FN Colour Filter") <> '' then
            ColoursAssi_GT.SetFilter("Colour Code", Item_PT.GetFilter("BET FN Colour Filter"));

        lfd_G := 0;
        if ColoursAssi_GT.Find('-') then
            repeat
                SizeRunsAssi_GT.SetRange(SizeRunsAssi_GT."Item No.", Item_PT."No.");
                if SizeRunsAssi_GT.Find('-') then
                    repeat
                        GetSizes(SizeRunsAssi_GT."Size Run");
                        CalcQties(Item_PT, CopyStr(Item_PT.GetFilter("Date Filter"), 1, 80));
                    until SizeRunsAssi_GT.Next() = 0;
            until ColoursAssi_GT.Next() = 0;

        InventoryMatrix_PT.Reset();
        InventoryMatrix_PT.DeleteAll();

        TempInventoryMatrix_GT.Reset();
        if TempInventoryMatrix_GT.Find('-') then
            repeat
                InventoryMatrix_PT.Init();
                InventoryMatrix_PT.TransferFields(TempInventoryMatrix_GT);
                InventoryMatrix_PT.Insert();
            until TempInventoryMatrix_GT.Next() = 0;
    end;
}

