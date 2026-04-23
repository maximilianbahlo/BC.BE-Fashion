/// <summary>
/// [inventory-valuation]
/// Modules:
/// </summary>
table 5594083 "BET FN Inventory Val. Buffer"
{
    // version FN,LB

    Caption = 'Inventory Valuation Buffer';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Brand" = r,
                      tabledata "BET FN Colour" = r,
                      tabledata "BET FN Division" = r,
                      tabledata "BET FN Inventory Val. Buffer" = r,
                      tabledata "BET FN Inventory Val. Header" = r,
                      tabledata "BET FN Main Waregroup" = r,
                      tabledata "BET FN Season" = r,
                      tabledata "Inventory Posting Group" = r,
                      tabledata "Item" = r,
                      tabledata "Item Category" = r,
                      tabledata "Location" = r;

    fields
    {
        field(10; "Group 1"; Code[20])
        {
            Caption = 'Group 1';
        }
        field(11; "Group 2"; Code[20])
        {
            Caption = 'Group 2';
        }
        field(12; "Group 3"; Code[20])
        {
            Caption = 'Group 3';
        }
        field(13; "Group 4"; Code[20])
        {
            Caption = 'Group 4';
        }
        field(14; "Group 5"; Code[20])
        {
            Caption = 'Group 5';
        }
        field(15; "Group 6"; Code[20])
        {
            Caption = 'Group 6';
        }
        field(20; Inventory; Decimal)
        {
            Caption = 'Inventory';
            ToolTip = 'Specifies the Inventory.';
        }
        field(21; "Inventory Amount"; Decimal)
        {
            Caption = 'Inventory Amount';
            ToolTip = 'Specifies the Inventory Amount.';
        }
        field(22; "Depreciation Amount"; Decimal)
        {
            Caption = 'Depreciation Amount';
            ToolTip = 'Specifies the Depreciation Amount.';
        }
        field(23; "Revaluation Amount"; Decimal)
        {
            Caption = 'Revaluation Amount';
            DecimalPlaces = 2 : 2;
        }
        // field(100; "Source Doc. Type"; Option)
        field(100; "Source Doc. Type"; Enum "BET FN Invt Val Buf SrcDoc Typ")
        {
            Caption = 'Source Doc. Type';
            ToolTip = 'Specifies the Doc. Type.';
            // OptionCaption = 'Inventory Valuation';
            // OptionMembers = "Inventory Valuation";

            trigger OnValidate()
            begin
                if "Source Doc. Type" <> xRec."Source Doc. Type" then
                    "Source Doc. No." := '';
            end;
        }
        field(101; "Source Doc. No."; Code[20])
        {
            Caption = 'Source Doc. No.';
            NotBlank = true;
            TableRelation = if ("Source Doc. Type" = const("Inventory Valuation")) "BET FN Inventory Val. Header";
            ValidateTableRelation = true;
            ToolTip = 'Specifies the Doc. No.';
        }
        field(200; "Total Inventory"; Decimal)
        {
            Caption = 'Total Inventory';
            ToolTip = 'Specifies the Total Inventory.';
        }
        field(201; "Total Inventory Amount"; Decimal)
        {
            Caption = 'Total Inventory Amount';
            ToolTip = 'Specifies the Total Inventory Amount.';
        }
        field(202; "Total Depreciation Amount"; Decimal)
        {
            Caption = 'Total Depreciation Amount';
            ToolTip = 'Specifies the Total Depreciation Amount.';
        }
        field(203; "Total Revaluation Amount"; Decimal)
        {
            Caption = 'Total Revaluation Amount';
            DecimalPlaces = 2 : 2;
        }
        field(1002; Indentation; Integer)
        {
            Caption = 'Indentation';
        }
        field(1003; Leveltext; Text[100])
        {
            Caption = 'Level';
            ToolTip = 'Specifies the Level.';
        }
        field(1004; "Depreciation %"; Decimal)
        {
            BlankZero = true;
            Caption = 'Depreciation %';
            DecimalPlaces = 0 : 2;
            ToolTip = 'Specifies the Depreciation %.';
        }
    }

    keys
    {
        key(Key1; "Group 1", "Group 2", "Group 3", "Group 4", "Group 5", "Group 6")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    var
        InventoryValHeader_GT: Record "BET FN Inventory Val. Header";

    procedure FillTempTable(var SumBuffer_PTT: Record "BET FN Inventory Val. Buffer" temporary; var Buffer_PTT: Record "BET FN Inventory Val. Buffer" temporary; var Grouping_P: array[6] of Option " ",Document,Season,Date,Location,Division,"Main Waregroup","Item Category",Item,Colour,Brand,InventoryPostingGroup; ShowDialog_P: Boolean)
    var
        SaveFilters_LT: Record "BET FN Inventory Val. Buffer";
    begin
        ClearSumBuffer(SumBuffer_PTT);

        SaveFilters_LT.CopyFilters(Buffer_PTT);
        Buffer_PTT.Reset();
        Buffer_PTT.DeleteAll();
        Buffer_PTT.CopyFilters(SaveFilters_LT);

        case SumBuffer_PTT."Source Doc. Type" of
            "Source Doc. Type"::"Inventory Valuation":
                begin
                    InventoryValHeader_GT.Get(SumBuffer_PTT."Source Doc. No.");
                    Query_InvValuation(SumBuffer_PTT, Buffer_PTT, Grouping_P, ShowDialog_P);
                end;
        end;

        Buffer_PTT.Reset();
        Buffer_PTT.CopyFilters(SaveFilters_LT);
        if Buffer_PTT.FindSet() then;
    end;

    local procedure GetEmpty(Input_P: Text): Text
    var
        Empty_Txt: Label '<EMPTY>';
    begin
        if Input_P = '' then
            exit(Empty_Txt)
        else
            exit(Input_P);
    end;

    procedure CheckGrouping(var Grouping_P: array[6] of Option " ",Document,Season,Date,Location,Division,"Main Waregroup","Item Category",Item,Colour,Brand,InventoryPostingGroup)
    var
        x: Integer;
        y: Integer;
    begin
        for x := 1 to ArrayLen(Grouping_P) do
            for y := x + 1 to ArrayLen(Grouping_P) do
                if Grouping_P[x] = Grouping_P[y] then
                    Grouping_P[y] := Grouping_P::" ";

        if CompressGrouping(Grouping_P) = 0 then
            GetDefaultGrouping(Grouping_P);
    end;

    procedure CompressGrouping(var Grouping_P: array[6] of Option " ",Document,Season,Date,Location,Division,"Main Waregroup","Item Category",Item,Colour,Brand,InventoryPostingGroup) return: Integer
    var
        Loop_L: Integer;
    begin
        for Loop_L := 1 to ArrayLen(Grouping_P) do
            if Grouping_P[Loop_L] = Grouping_P::" " then
                Grouping_P[Loop_L] := GetNextGroup(Grouping_P, Loop_L + 1);

        for Loop_L := 1 to ArrayLen(Grouping_P) do
            if Grouping_P[Loop_L] <> Grouping_P::" " then
                return += 1;
    end;

    local procedure GetNextGroup(var Grouping_P: array[6] of Option " ",Document,Season,Date,Location,Division,"Main Waregroup","Item Category",Item,Colour,Brand,InventoryPostingGroup; Level_P: Integer) return: Integer
    begin
        if Level_P > ArrayLen(Grouping_P) then
            exit(0);

        if Grouping_P[Level_P] = Grouping_P::" " then
            Grouping_P[Level_P] := GetNextGroup(Grouping_P, Level_P + 1);

        return := Grouping_P[Level_P];
        Grouping_P[Level_P] := Grouping_P::" ";
    end;

    procedure GetDefaultGrouping(var Grouping_P: array[6] of Option " ",Document,Season,Date,Location,Division,"Main Waregroup","Item Category",Item,Colour,Brand,InventoryPostingGroup)
    begin
        Clear(Grouping_P);
        Grouping_P[1] := Grouping_P::Season;
        Grouping_P[2] := Grouping_P::InventoryPostingGroup;
        Grouping_P[3] := Grouping_P::" ";
        Grouping_P[4] := Grouping_P::" ";
        Grouping_P[5] := Grouping_P::" ";
        Grouping_P[6] := Grouping_P::" ";
    end;

    procedure ClearSumBuffer(var SumBuffer_PTT: Record "BET FN Inventory Val. Buffer" temporary)
    begin
        SumBuffer_PTT."Total Inventory" := 0;
        SumBuffer_PTT."Total Inventory Amount" := 0;
        SumBuffer_PTT."Total Depreciation Amount" := 0;
        SumBuffer_PTT."Total Revaluation Amount" := 0;
    end;

    local procedure AddSumBuffer(var SumBuffer_PTT: Record "BET FN Inventory Val. Buffer" temporary; Inventory_P: Decimal; InventoryAmount_P: Decimal; DepreciationAmount_P: Decimal; ReveluationAmount_P: Decimal)
    begin
        SumBuffer_PTT."Total Inventory" += Inventory_P;
        SumBuffer_PTT."Total Inventory Amount" += InventoryAmount_P;
        SumBuffer_PTT."Total Depreciation Amount" += DepreciationAmount_P;
        SumBuffer_PTT."Total Revaluation Amount" += ReveluationAmount_P;
    end;

    procedure Query_InvValuation(var SumBuffer_PTT: Record "BET FN Inventory Val. Buffer" temporary; var Buffer_PTT: Record "BET FN Inventory Val. Buffer" temporary; var Grouping_P: array[6] of Option " ",Document,Season,Date,Location,Division,"Main Waregroup","Item Category",Item,Colour,Brand,InventoryPostingGroup; ShowDialog_P: Boolean)
    var
        DialogMgt_LC: Codeunit "BET FN Dialog Mgt";
        BETFNInventoryValBuffer_LQ: Query "BET FN Inventory Val. Buffer";
        CalcGroupingValues_Lbl: Label 'Calculate Grouping Values...';
    begin
        BETFNInventoryValBuffer_LQ.SetRange(DocumentNo_Filter, SumBuffer_PTT."Source Doc. No.");
        if BETFNInventoryValBuffer_LQ.Open() then begin
            if ShowDialog_P then
                DialogMgt_LC.OpenQueryDialog(CalcGroupingValues_Lbl);

            CheckGrouping(Grouping_P);
            while BETFNInventoryValBuffer_LQ.Read() do begin
                WriteEntry_InvValuation(BETFNInventoryValBuffer_LQ, Buffer_PTT, Grouping_P, SumBuffer_PTT);

                if ShowDialog_P then
                    DialogMgt_LC.UpdateQueryDialogAsDonut(100);
            end;
            if ShowDialog_P then
                DialogMgt_LC.CloseQueryDialog();
        end;
    end;

    local procedure WriteEntry_InvValuation(InventoryValBuffer_PQ: Query "BET FN Inventory Val. Buffer"; var Buffer_PTT: Record "BET FN Inventory Val. Buffer" temporary; Grouping_P: array[6] of Option " ",Document,Season,Date,Location,Division,"Main Waregroup","Item Category",Item,Colour,Brand,InventoryPostingGroup; var SumBuffer_PTT: Record "BET FN Inventory Val. Buffer" temporary)
    var
        Brand_LT: Record "BET FN Brand";
        Colour_LT: Record "BET FN Colour";
        Division_LT: Record "BET FN Division";
        MainWaregroup_LT: Record "BET FN Main Waregroup";
        Season_LT: Record "BET FN Season";
        InventoryPostingGroup_LT: Record "Inventory Posting Group";
        Item_LT: Record Item;
        ItemCategory_LT: Record "Item Category";
        Location_LT: Record Location;
        Groups_L: array[6] of Code[20];
        ItemNo_L: Code[20];
        Loop_L: Integer;
        Document_Lbl: Label 'Document %1', Comment = '%1 = No. of Loops';
        ReceiptDate_Lbl: Label 'Receipt Date';
        String_Txt: Label '%1 %2 %3', Comment = '%1 = Caption_L, %2 = Groups_L, %3 = Description_L';
        Caption_L: Text;
        Descr_L: array[6] of Text;
        Description_L: Text;
    begin
        ItemNo_L := InventoryValBuffer_PQ.Item_No_2;
        if ItemNo_L = '' then
            ItemNo_L := InventoryValBuffer_PQ.Item_No;

        // Gruppierung erstellen
        for Loop_L := 1 to ArrayLen(Grouping_P) do
            case Grouping_P[Loop_L] of
                Grouping_P::" ":
                    Groups_L[Loop_L] := '';
                Grouping_P::Document:
                    Groups_L[Loop_L] := CopyStr(GetEmpty(SumBuffer_PTT."Source Doc. No."), 1, 20);
                Grouping_P::Season:
                    Groups_L[Loop_L] := CopyStr(GetEmpty(InventoryValBuffer_PQ.Source_Season), 1, 20);
                Grouping_P::Date:
                    case InventoryValHeader_GT."Aging Type" of
                        InventoryValHeader_GT."Aging Type"::"First Receipt Date":
                            Groups_L[Loop_L] := CopyStr(GetEmpty(Format(InventoryValBuffer_PQ.First_Receipt_Date)), 1, 20);
                        InventoryValHeader_GT."Aging Type"::"Last Receipt Date":
                            Groups_L[Loop_L] := CopyStr(GetEmpty(Format(InventoryValBuffer_PQ.Last_Receipt_Date)), 1, 20);
                        else
                            Groups_L[Loop_L] := CopyStr(GetEmpty(Format(InventoryValBuffer_PQ.First_Receipt_Date)), 1, 20);
                    end;
                Grouping_P::Location:
                    Groups_L[Loop_L] := CopyStr(GetEmpty(InventoryValBuffer_PQ.Location), 1, 20);
                Grouping_P::Division:
                    Groups_L[Loop_L] := CopyStr(GetEmpty(InventoryValBuffer_PQ.Division), 1, 20);
                Grouping_P::"Main Waregroup":
                    Groups_L[Loop_L] := CopyStr(GetEmpty(InventoryValBuffer_PQ.Main_Waregroup), 1, 20);
                Grouping_P::"Item Category":
                    Groups_L[Loop_L] := CopyStr(GetEmpty(InventoryValBuffer_PQ.Item_Category_Code), 1, 20);
                Grouping_P::Item:
                    Groups_L[Loop_L] := CopyStr(GetEmpty(ItemNo_L), 1, 20);
                Grouping_P::Colour:
                    Groups_L[Loop_L] := CopyStr(GetEmpty(InventoryValBuffer_PQ.Colour), 1, 20);
                Grouping_P::Brand:
                    Groups_L[Loop_L] := CopyStr(GetEmpty(InventoryValBuffer_PQ.Brand), 1, 20);
                Grouping_P::InventoryPostingGroup:
                    Groups_L[Loop_L] := CopyStr(GetEmpty(InventoryValBuffer_PQ.Inventory_Posting_Group), 1, 20);
            end;

        // Beschreibungen erstellen
        for Loop_L := 1 to ArrayLen(Grouping_P) do begin
            Caption_L := '';
            Description_L := '';

            case Grouping_P[Loop_L] of
                Grouping_P::" ":
                    Descr_L[Loop_L] := '';
                Grouping_P::Document:
                    Descr_L[Loop_L] := StrSubstNo(Document_Lbl, Groups_L[Loop_L]); // Beleg Summenzeile
                Grouping_P::Season:
                    Caption_L := Season_LT.TableCaption();
                Grouping_P::Date:
                    Caption_L := ReceiptDate_Lbl;
                Grouping_P::Location:
                    Caption_L := Location_LT.TableCaption();
                Grouping_P::Division:
                    begin
                        Caption_L := Division_LT.TableCaption();
                        Description_L := InventoryValBuffer_PQ.Division_Description;
                    end;
                Grouping_P::"Main Waregroup":
                    begin
                        Caption_L := MainWaregroup_LT.TableCaption();
                        Description_L := InventoryValBuffer_PQ.Main_Waregroup_Description;
                    end;
                Grouping_P::"Item Category":
                    begin
                        Caption_L := ItemCategory_LT.TableCaption();
                        Description_L := InventoryValBuffer_PQ.Category_Description;
                    end;
                Grouping_P::Item:
                    begin
                        Caption_L := Item_LT.TableCaption();
                        Description_L := InventoryValBuffer_PQ.Description;
                    end;
                Grouping_P::Colour:
                    begin
                        Caption_L := Colour_LT.TableCaption();
                        Description_L := InventoryValBuffer_PQ.Colour_Description;
                    end;
                Grouping_P::Brand:
                    Caption_L := Brand_LT.TableCaption();
                Grouping_P::InventoryPostingGroup:
                    begin
                        Caption_L := InventoryPostingGroup_LT.TableCaption();
                        Description_L := InventoryValBuffer_PQ.Inventory_Posting_Gr_Descr;
                    end;
            end;

            if not (Grouping_P[Loop_L] in [Grouping_P::" ", Grouping_P::Document]) then
                Descr_L[Loop_L] := CopyStr(StrSubstNo(String_Txt, Caption_L, Groups_L[Loop_L], Description_L), 1, 250);
        end;

        // Zeilen schreiben
        for Loop_L := ArrayLen(Groups_L) downto 1 do begin
            if Loop_L < ArrayLen(Groups_L) then
                Groups_L[Loop_L + 1] := '';
            if Groups_L[Loop_L] <> '' then
                InsEntry_InvValuation(Loop_L, Buffer_PTT, InventoryValBuffer_PQ, Descr_L[Loop_L], Groups_L, SumBuffer_PTT);
        end;
    end;

    local procedure InsEntry_InvValuation(Indentation_P: Integer; var Buffer_PTT: Record "BET FN Inventory Val. Buffer" temporary; InventoryValBuffer_PQ: Query "BET FN Inventory Val. Buffer"; Description_P: Text; Groups_P: array[6] of Code[20]; var SumBuffer_PTT: Record "BET FN Inventory Val. Buffer" temporary)
    begin
        if not Buffer_PTT.Get(Groups_P[1], Groups_P[2], Groups_P[3], Groups_P[4], Groups_P[5], Groups_P[6]) then begin
            Buffer_PTT.Init();
            Buffer_PTT."Group 1" := Groups_P[1];
            Buffer_PTT."Group 2" := Groups_P[2];
            Buffer_PTT."Group 3" := Groups_P[3];
            Buffer_PTT."Group 4" := Groups_P[4];
            Buffer_PTT."Group 5" := Groups_P[5];
            Buffer_PTT."Group 6" := Groups_P[6];
            Buffer_PTT.Indentation := Indentation_P;
            Buffer_PTT.Leveltext := CopyStr(Description_P, 1, 100);
            Buffer_PTT.Insert();
        end;

        Buffer_PTT.Inventory += InventoryValBuffer_PQ.Inventory;
        Buffer_PTT."Inventory Amount" += InventoryValBuffer_PQ.Cost_Amount_Tot_Exp + InventoryValBuffer_PQ.Cost_Amount_Tot_Act;
        Buffer_PTT."Depreciation Amount" += InventoryValBuffer_PQ.Depreciation_Amount;
        if Buffer_PTT."Inventory Amount" > 0 then
            Buffer_PTT."Depreciation %" := Buffer_PTT."Depreciation Amount" / Buffer_PTT."Inventory Amount";
        Buffer_PTT."Revaluation Amount" += InventoryValBuffer_PQ.Revaluation_Amount;
        Buffer_PTT.Modify();

        if Indentation_P = 1 then
            AddSumBuffer(SumBuffer_PTT,
                                      InventoryValBuffer_PQ.Inventory,
                                      InventoryValBuffer_PQ.Cost_Amount_Tot_Exp + InventoryValBuffer_PQ.Cost_Amount_Tot_Act,
                                      InventoryValBuffer_PQ.Depreciation_Amount,
                                      InventoryValBuffer_PQ.Revaluation_Amount);
    end;
}

