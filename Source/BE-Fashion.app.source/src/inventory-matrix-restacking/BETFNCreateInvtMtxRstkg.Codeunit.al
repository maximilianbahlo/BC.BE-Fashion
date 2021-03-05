/// <summary>
/// [inventory-matrix-restacking]
/// Modules: 
/// </summary>
codeunit 5407726 "BET FN Create Invt Mtx Rstkg"
{
    // TODO:
    // CreateRestackingLinesForLocations weitere Zeilenarten ergänzen
    // CreateEmptyLine Prüfen ob notwendig
    // 
    // beterna MTH 15.02.17 Anp. wenn mehr als 20 Größen pro GG


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
    procedure SetDefaultFilterOnMatrix(var Item_PT: Record Item; var InventoryMatrix_PT: Record "BET FN Inventory Matrix"; CalcSales_P: Boolean; CalcPurch_P: Boolean)
    begin
        //Setzt Filter auf eine Inventory Matrix Line
        Clear(InventoryMatrix_PT);
        InventoryMatrix_PT."Show Invenory" := true;
        InventoryMatrix_PT."Show Sale" := CalcSales_P;
        InventoryMatrix_PT."Show Purchase" := false;
        InventoryMatrix_PT."Show Sales Order" := false;
        InventoryMatrix_PT."Show Purch. Order" := CalcPurch_P;
        InventoryMatrix_PT."Show Keep in Stock" := false;
        InventoryMatrix_PT."Show Whse. Shipment" := false;
        InventoryMatrix_PT.SetFilter("Item No. Filter", Item_PT."No.");
        InventoryMatrix_PT.SetFilter("Colour Filter", Item_PT.GetFilter("BET FN Colour Filter"));
        InventoryMatrix_PT.SetFilter("Size Run Filter", Item_PT.GetFilter("BET FN Size Run Filter"));
        InventoryMatrix_PT.SetFilter("Date Filter Purchase Order", Item_PT.GetFilter("Date Filter"));
        InventoryMatrix_PT.SetFilter("Company Filter", CompanyName());
    end;

    [Scope('OnPrem')]
    procedure StartTempCreation(var InventoryMatrixFilter_PT: Record "BET FN Inventory Matrix"; var InventoryMatrixRestacking_PT: Record "BET FN Inventory Matrix Rstkg") NoOfSizes: Integer
    var
        TempInventoryMatrix_LTT: Record "BET FN Inventory Matrix" temporary;
        ColoursAssigned_LT: Record "BET FN Colours Assigned";
        SizeRunsAssigned_LT: Record "BET FN Size Runs Assigned";
        Location_LT: Record Location;
        SizesAssigned_LT: Record "BET FN Sizes Assigned";
        CreateInventoryMatrix_LC: Codeunit "BET FN Create Inventory Matrix";
        IntegerBuffer_L: Integer;
        MaxSizes_L: Integer;
    begin
        //Berechnen der Mengen über Bestandsanzeige Matrix mit Filtern der übergebenen Inventory Matrix
        CreateInventoryMatrix_LC.SetItemsWithInventoryOnly(InventoryMatrixFilter_PT."Items with Inventory only");
        CreateInventoryMatrix_LC.StartCreateMatrix(InventoryMatrixFilter_PT,  //tmp. für die erstellten Zeilen
                                                   TempInventoryMatrix_LTT,  //Übergabe der Flow-Filter
                                                   InventoryMatrixFilter_PT."Show Invenory", InventoryMatrixFilter_PT."Show Sale", InventoryMatrixFilter_PT."Show Purchase",
                                                   InventoryMatrixFilter_PT."Show Sales Order", InventoryMatrixFilter_PT."Show Purch. Order", InventoryMatrixFilter_PT."Show Keep in Stock",
                                                   InventoryMatrixFilter_PT."Show Whse. Shipment");


        InventoryMatrixRestacking_PT.Reset();
        InventoryMatrixRestacking_PT.DeleteAll();

        //Hole Daten und sortiere nach Anforderung
        ColoursAssigned_LT.SetFilter("Item No.", InventoryMatrixFilter_PT.GetFilter("Item No. Filter"));
        ColoursAssigned_LT.SetFilter("Colour Code", InventoryMatrixFilter_PT.GetFilter("Colour Filter"));
        if ColoursAssigned_LT.FindSet(false, false) then begin
            repeat
                InventoryMatrixFilter_PT."Item No." := ColoursAssigned_LT."Item No.";
                InventoryMatrixFilter_PT.Colour := ColoursAssigned_LT."Colour Code";
                SizeRunsAssigned_LT.SetFilter("Item No.", InventoryMatrixFilter_PT.GetFilter("Item No. Filter"));
                SizeRunsAssigned_LT.SetFilter("Size Run", InventoryMatrixFilter_PT.GetFilter("Size Run Filter"));
                if SizeRunsAssigned_LT.FindSet(false, false) then begin
                    repeat
                        InventoryMatrixFilter_PT."Size Run" := SizeRunsAssigned_LT."Size Run";
                        InventoryMatrixFilter_PT."Location Code" := '';
                        FillVariants(InventoryMatrixFilter_PT);

                        //0. Größenzeile
                        InventoryMatrixFilter_PT."Line Type" := InventoryMatrixFilter_PT."Line Type"::Size;
                        CreateRestackingLine(InventoryMatrixFilter_PT, TempInventoryMatrix_LTT, InventoryMatrixRestacking_PT);
                        InventoryMatrixFilter_PT."Size Line No." := InventoryMatrixFilter_PT."Line No.";

                        //1. Group as a Whole
                        CreateRestackingLinesForLocations(InventoryMatrixFilter_PT, TempInventoryMatrix_LTT, InventoryMatrixRestacking_PT);

                        //2. Main Warehouse
                        Location_LT.Reset();
                        Location_LT.SetRange("BET FN Main Warehouse", true);
                        Location_LT.SetRange("Use As In-Transit", false);
                        Location_LT.SetRange("BET FN Advice Location", false);
                        if Location_LT.FindSet(false, false) then begin
                            repeat
                                InventoryMatrixFilter_PT."Location Code" := Location_LT.Code;
                                CreateRestackingLinesForLocations(InventoryMatrixFilter_PT, TempInventoryMatrix_LTT, InventoryMatrixRestacking_PT);
                            until Location_LT.Next() = 0;
                        end;
                        //CreateEmptyLine(InventoryMatrixFilter_PT,InventoryMatrixRestacking_PT);

                        //3. Shops
                        Location_LT.Reset();
                        Location_LT.SetCurrentKey("BET FN Ranking", "BET FN Sequence");
                        Location_LT.SetRange("BET FN Active", true);
                        Location_LT.SetRange("BET FN Shop", true);
                        Location_LT.SetRange("Use As In-Transit", false);
                        if Location_LT.FindSet(false, false) then begin
                            repeat
                                InventoryMatrixFilter_PT."Location Code" := Location_LT.Code;
                                CreateRestackingLinesForLocations(InventoryMatrixFilter_PT, TempInventoryMatrix_LTT, InventoryMatrixRestacking_PT);
                            //CreateEmptyLine(InventoryMatrixFilter_PT,InventoryMatrixRestacking_PT);
                            until Location_LT.Next() = 0;
                        end;
                    //CreateEmptyLine(InventoryMatrixFilter_PT,InventoryMatrixRestacking_PT);
                    until SizeRunsAssigned_LT.Next() = 0;
                end;
            until ColoursAssigned_LT.Next() = 0;
        end;

        //Hole Max. Anzahl Größen
        if SizeRunsAssigned_LT.FindSet(false, false) then begin
            repeat
                SizesAssigned_LT.Reset();
                SizesAssigned_LT.SetRange("Size Run", SizeRunsAssigned_LT."Size Run");
                IntegerBuffer_L := SizesAssigned_LT.Count();
                if IntegerBuffer_L > MaxSizes_L then
                    MaxSizes_L := IntegerBuffer_L;
            until SizeRunsAssigned_LT.Next() = 0;
        end;
        exit(MaxSizes_L);
    end;

    local procedure CreateRestackingLinesForLocations(var InventoryMatrixFilter_PT: Record "BET FN Inventory Matrix"; var InventoryMatrix_PT: Record "BET FN Inventory Matrix"; var InventoryMatrixRestacking_PT: Record "BET FN Inventory Matrix Rstkg")
    begin
        if InventoryMatrixFilter_PT."Show Invenory" then begin
            InventoryMatrixFilter_PT."Line Type" := InventoryMatrixFilter_PT."Line Type"::Inventory;
            CreateRestackingLine(InventoryMatrixFilter_PT, InventoryMatrix_PT, InventoryMatrixRestacking_PT);
        end;

        if InventoryMatrixFilter_PT."Show Sale" then begin
            InventoryMatrixFilter_PT."Line Type" := InventoryMatrixFilter_PT."Line Type"::Sale;
            CreateRestackingLine(InventoryMatrixFilter_PT, InventoryMatrix_PT, InventoryMatrixRestacking_PT);
        end;

        if InventoryMatrixFilter_PT."Show Purch. Order" then begin
            InventoryMatrixFilter_PT."Line Type" := InventoryMatrixFilter_PT."Line Type"::"Purch. Order";
            CreateRestackingLine(InventoryMatrixFilter_PT, InventoryMatrix_PT, InventoryMatrixRestacking_PT);
        end;
    end;

    [Scope('OnPrem')]
    procedure CreateRestackingLine(var InventoryMatrixFilter_PT: Record "BET FN Inventory Matrix"; var InventoryMatrix_PT: Record "BET FN Inventory Matrix"; var InventoryMatrixRestacking_PT: Record "BET FN Inventory Matrix Rstkg")
    var
        MatrixFilter_LRR: RecordRef;
        MatrixValue_LRR: RecordRef;
        MatrixRestack_LRR: RecordRef;
        MatrixRestack_LFR: FieldRef;
        i_L: Integer;
    begin
        InventoryMatrix_PT.Reset();
        InventoryMatrix_PT.SetRange("Item No.", InventoryMatrixFilter_PT."Item No.");
        InventoryMatrix_PT.SetRange("Size Run", InventoryMatrixFilter_PT."Size Run");
        if not (InventoryMatrixFilter_PT."Line Type" = InventoryMatrixFilter_PT."Line Type"::Size) then begin
            InventoryMatrix_PT.SetRange(Colour, InventoryMatrixFilter_PT.Colour);
            InventoryMatrix_PT.SetRange("Location Code", InventoryMatrixFilter_PT."Location Code");
        end;
        InventoryMatrix_PT.SetRange("Line Type", InventoryMatrixFilter_PT."Line Type");

        if not InventoryMatrix_PT.FindFirst() then
            exit;

        //Fixe Felder
        InventoryMatrixRestacking_PT.Init();
        InventoryMatrixRestacking_PT."Item No." := InventoryMatrixFilter_PT."Item No.";
        InventoryMatrixRestacking_PT.Colour := InventoryMatrixFilter_PT.Colour;
        InventoryMatrixRestacking_PT."Size Run" := InventoryMatrixFilter_PT."Size Run";
        InventoryMatrixFilter_PT."Line No." += 100;
        InventoryMatrixRestacking_PT."Line No." := InventoryMatrixFilter_PT."Line No.";
        InventoryMatrixRestacking_PT.Text := InventoryMatrix_PT.Text;  //Übernahme aus Matrixrechnung, kann weiter unten übersteuert werden
        InventoryMatrixRestacking_PT."Location Code" := InventoryMatrixFilter_PT."Location Code";
        if InventoryMatrixFilter_PT."Line Type" = InventoryMatrixFilter_PT."Line Type"::Size then
            InventoryMatrixRestacking_PT."Size Line No." := InventoryMatrixRestacking_PT."Line No."
        else
            InventoryMatrixRestacking_PT."Size Line No." := InventoryMatrixFilter_PT."Size Line No.";

        //Variable Felder
        case InventoryMatrix_PT."Line Type" of
            InventoryMatrix_PT."Line Type"::Available:
                begin
                    InventoryMatrixRestacking_PT."Line Type" := InventoryMatrixRestacking_PT."Line Type"::Available;
                end;
            InventoryMatrix_PT."Line Type"::"Free Available":
                begin
                    InventoryMatrixRestacking_PT."Line Type" := InventoryMatrixRestacking_PT."Line Type"::"Free Available";
                end;
            InventoryMatrix_PT."Line Type"::Inventory:
                begin
                    InventoryMatrixRestacking_PT."Line Type" := InventoryMatrixRestacking_PT."Line Type"::Inventory;
                end;
            InventoryMatrix_PT."Line Type"::"Purch. Order":
                begin
                    InventoryMatrixRestacking_PT."Line Type" := InventoryMatrixRestacking_PT."Line Type"::"Purch. Order";
                end;
            InventoryMatrix_PT."Line Type"::Purchase:
                begin
                    InventoryMatrixRestacking_PT."Line Type" := InventoryMatrixRestacking_PT."Line Type"::Purchase;
                end;
            InventoryMatrix_PT."Line Type"::Sale:
                begin
                    InventoryMatrixRestacking_PT."Line Type" := InventoryMatrixRestacking_PT."Line Type"::Sale;
                end;
            InventoryMatrix_PT."Line Type"::"Sales Order":
                begin
                    InventoryMatrixRestacking_PT."Line Type" := InventoryMatrixRestacking_PT."Line Type"::"Sales Order";
                end;
            InventoryMatrix_PT."Line Type"::Size:
                begin
                    InventoryMatrixRestacking_PT."Line Type" := InventoryMatrixRestacking_PT."Line Type"::Size;
                    InventoryMatrixRestacking_PT.Text := InventoryMatrixFilter_PT."Size Run";
                end;
            InventoryMatrix_PT."Line Type"::Transit:
                begin
                    InventoryMatrixRestacking_PT."Line Type" := InventoryMatrixRestacking_PT."Line Type"::Transit;
                end;
            else
                exit;
        end;

        //Varianten, Mengen und Platzhalter wenn Variante für Größe nicht vorhanden
        MatrixFilter_LRR.GetTable(InventoryMatrixFilter_PT);
        MatrixValue_LRR.GetTable(InventoryMatrix_PT);
        MatrixRestack_LRR.GetTable(InventoryMatrixRestacking_PT);
        for i_L := InventoryMatrix_PT.FieldNo("Field 1") to InventoryMatrix_PT.FieldNo("Field 20") do begin
            MatrixRestack_LFR := MatrixRestack_LRR.Field(300 + i_L);
            MatrixRestack_LFR.Value(MatrixFilter_LRR.Field(i_L));
            MatrixRestack_LFR := MatrixRestack_LRR.Field(i_L);
            if (Format(MatrixFilter_LRR.Field(i_L)) = '') and (InventoryMatrixFilter_PT."Line Type" <> InventoryMatrixFilter_PT."Line Type"::Size) then
                MatrixRestack_LFR.Value('---')
            else
                MatrixRestack_LFR.Value(MatrixValue_LRR.Field(i_L));
        end;
        MatrixRestack_LRR.SetTable(InventoryMatrixRestacking_PT);

        InventoryMatrixRestacking_PT."Total Quantity" := InventoryMatrix_PT."Total Quantity";

        InventoryMatrixRestacking_PT.Insert();
    end;

    [Scope('OnPrem')]
    procedure CreateEmptyLine(var InventoryMatrixFilter_PT: Record "BET FN Inventory Matrix"; var InventoryMatrixRestacking_PT: Record "BET FN Inventory Matrix Rstkg")
    begin
        InventoryMatrixRestacking_PT.Init();
        InventoryMatrixRestacking_PT."Item No." := InventoryMatrixFilter_PT."Item No.";
        InventoryMatrixRestacking_PT.Colour := InventoryMatrixFilter_PT.Colour;
        InventoryMatrixRestacking_PT."Line Type" := InventoryMatrixRestacking_PT."Line Type"::" ";
        InventoryMatrixRestacking_PT."Location Code" := '';
        InventoryMatrixFilter_PT."Line No." += 100;
        InventoryMatrixRestacking_PT."Line No." := InventoryMatrixFilter_PT."Line No.";
        InventoryMatrixRestacking_PT.Insert();
    end;

    local procedure FillVariants(var InventoryMatrix_PT: Record "BET FN Inventory Matrix")
    var
        SizesAssigned_LT: Record "BET FN Sizes Assigned";
        ItemVariant_LT: Record "Item Variant";
        Matrix_LRR: RecordRef;
        Matrix_LFR: FieldRef;
        i_L: Integer;
    begin
        ItemVariant_LT.Reset();
        ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
        ItemVariant_LT.SetRange("Item No.", InventoryMatrix_PT."Item No.");
        ItemVariant_LT.SetRange("BET FN Size Run", InventoryMatrix_PT."Size Run");
        ItemVariant_LT.SetRange("BET FN Colour", InventoryMatrix_PT.Colour);

        i_L += InventoryMatrix_PT.FieldNo("Field 1");
        Matrix_LRR.GetTable(InventoryMatrix_PT);

        SizesAssigned_LT.SetCurrentKey("Size Run", Sequence, Size);
        SizesAssigned_LT.SetRange("Size Run", InventoryMatrix_PT."Size Run");
        if SizesAssigned_LT.FindSet() then begin
            repeat
                ItemVariant_LT.SetRange("BET FN Size", SizesAssigned_LT.Size);
                if ItemVariant_LT.FindFirst() then begin
                    Matrix_LFR := Matrix_LRR.Field(i_L);
                    Matrix_LFR.Value(ItemVariant_LT.Code);
                end;
                i_L += 1;
            until (SizesAssigned_LT.Next() = 0) or (i_L = InventoryMatrix_PT.FieldNo("Field 20"));   //beterna MTH 15.02.17  OR (i_L = 20)
        end;

        while i_L <= InventoryMatrix_PT.FieldNo("Field 20") do begin
            Matrix_LFR := Matrix_LRR.Field(i_L);
            Matrix_LFR.Value('');
            i_L += 1;
        end;
        Matrix_LRR.SetTable(InventoryMatrix_PT);
    end;

    [Scope('OnPrem')]
    procedure CheckForTransactions(var Item_PT: Record Item): Boolean
    var
        ItemLedgerEntry_LT: Record "Item Ledger Entry";
    begin
        ItemLedgerEntry_LT.Reset();
        ItemLedgerEntry_LT.SetCurrentKey("Item No.");
        ItemLedgerEntry_LT.SetRange("Item No.", Item_PT."No.");
        ItemLedgerEntry_LT.SetFilter("BET FN Size Run", Item_PT.GetFilter("BET FN Size Run Filter")); //BEDAV LOS 31.03.10 SETRANGE -> SETFILTER
        ItemLedgerEntry_LT.SetRange("BET FN Colour", Item_PT.GetFilter("BET FN Colour Filter"));
        ItemLedgerEntry_LT.SetRange(Open, true);
        ItemLedgerEntry_LT.SetRange(Positive, true);
        exit(not ItemLedgerEntry_LT.IsEmpty());
    end;

    [Scope('OnPrem')]
    procedure GetVariantCode(ItemNo_P: Code[20]; ColourCode_P: Code[35]; SizeRunCode_P: Code[10]; SizeCode_P: Code[10]): Code[10]
    var
        ItemVariant_LT: Record "Item Variant";
    begin
        ItemVariant_LT.Reset();
        ItemVariant_LT.SetRange("Item No.", ItemNo_P);
        ItemVariant_LT.SetRange("BET FN Colour", ColourCode_P);
        ItemVariant_LT.SetRange("BET FN Size Run", SizeRunCode_P);
        ItemVariant_LT.SetRange("BET FN Size", SizeCode_P);
        if ItemVariant_LT.FindFirst() then
            exit(ItemVariant_LT.Code)
        else
            exit('');
    end;

    [Scope('OnPrem')]
    procedure ItemColumnHasValues(var InventoryMatrix_RP: Record "BET FN Inventory Matrix"; ColumNo_LP: Integer): Boolean
    var
        InventoryMatrix_LT: Record "BET FN Inventory Matrix";
        RecordRef_L: RecordRef;
        FieldRef_L: FieldRef;
        Value_L: Code[20];
    begin
        //RM 07.09.07 von CU 5079330 hierher kompiert und angepasst
        //01 BEDAV FL 09.05.2007 BEGIN...
        InventoryMatrix_LT := InventoryMatrix_RP;
        Clear(RecordRef_L);
        InventoryMatrix_RP.SetFilter(InventoryMatrix_RP."Line Type", '<>%1', InventoryMatrix_RP."Line Type"::Size);
        if InventoryMatrix_RP.Find('-') then
            repeat
                RecordRef_L.GetTable(InventoryMatrix_RP);
                FieldRef_L := RecordRef_L.Field(ColumNo_LP);
                Value_L := FieldRef_L.Value();
                if Value_L <> '' then begin
                    InventoryMatrix_RP := InventoryMatrix_LT;
                    exit(true);
                end;
            until InventoryMatrix_RP.Next() = 0;

        InventoryMatrix_RP := InventoryMatrix_LT;
        exit(false);

        //...BEDAV ENDE
    end;
}

