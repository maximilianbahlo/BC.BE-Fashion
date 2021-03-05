/// <summary>
/// [planning]
/// Modules: 
/// </summary>
codeunit 5138638 "BET FN Export Planning Result"
{
    // //### 070802 : Filter in Hochkommas setzen, wegen Sonderzeichen! (Bsp.: Marken mit '(' !)
    // //### 090702 : Marken mit Hochkomma (Levi's !) gesondert behandeln
    // 
    // BEDAV LINK 110331 : bei Export eines Kontrollbeleges nur die Planzeilen exportieren!


    trigger OnRun()
    begin
    end;

    var
        ExportingPlanningDataLbl: Label 'Exporting Planning data\@1@@@@@@@@@@@@@@@@@@';
        PlanningReceiptLevelNotFoundErr: Label 'Planning receipt level for cube entry %1 not found.', Comment = '%1';

    [Scope('OnPrem')]
    procedure ExportDocument(PlanDoc_PT: Record "BET FN Planning Document")
    var
        PlanSetup_LT: Record "BET FN Planning Setup";
        PlanCube_LT: Record "BET FN Planning Value Cube";
        PlanDocLevel_LT: Record "BET FN Planning Document Level";
        PlanDocLevel2_LT: Record "BET FN Planning Document Level";
        OTBPlanEntry_LT: Record "BET FN Planning Entry (DWH)";
        RR_L: RecordRef;
        Window_L: Dialog;
        Total_L: Integer;
        Counter_L: Integer;
        Found_L: Boolean;
        LastEntry_L: Integer;
    begin
        Window_L.Open(ExportingPlanningDataLbl);

        OTBPlanEntry_LT.Reset();
        OTBPlanEntry_LT.LockTable();
        if OTBPlanEntry_LT.FindLast() then
            LastEntry_L := OTBPlanEntry_LT."Entry No."
        else
            LastEntry_L := 0;

        PlanSetup_LT.FindFirst();
        PlanSetup_LT.TestField("Export Table No.");

        RR_L.Open(PlanSetup_LT."Export Table No.");

        PlanDocLevel_LT.Reset();
        PlanDocLevel_LT.SetCurrentKey("Planning Document No.", "Planning Document Level Index");
        PlanDocLevel_LT.SetRange("Planning Document No.", PlanDoc_PT."No.");

        PlanCube_LT.Reset();
        PlanCube_LT.SetCurrentKey("Planning Document No.", "Index 1", "Index 2", "Index 3", "Index 4", "Index 5", "Index 6", Date);
        PlanCube_LT.SetRange("Planning Document No.", PlanDoc_PT."No.");

        //### BEDAV LINK 110331...
        if PlanDoc_PT."Document Type" = PlanDoc_PT."Document Type"::"Control Document" then begin
            PlanCube_LT.SetRange("Line Type", PlanCube_LT."Line Type"::Plan);
        end;
        //### ...BEDAV LINK 110331

        Total_L := PlanCube_LT.Count();
        Counter_L := 0;

        // ---------- Schleife über Cube-Entries
        if PlanCube_LT.FindSet() then
            repeat
                Counter_L := Counter_L + 1;
                Window_L.Update(1, Round(Counter_L / Total_L * 10000, 1));

                Found_L := false;
                PlanDocLevel2_LT.Reset();
                if PlanDocLevel_LT.Find('+') then
                    repeat
                        if (PlanDocLevel_LT."Activate Date Level" = (PlanCube_LT.Date <> 0D)) then begin
                            PlanDocLevel2_LT.Get(PlanDocLevel_LT."Planning Document No.", PlanDocLevel_LT."Planning Document Level Index");
                            Found_L := true;
                        end;
                    until Found_L or (PlanDocLevel_LT.Next(-1) = 0);
                if not Found_L then
                    Error(PlanningReceiptLevelNotFoundErr, PlanCube_LT."Entry No.");

                // ---------- Setze Indexfilter
                SetFilters(PlanCube_LT, PlanDocLevel2_LT, RR_L);

                // ---------- Prüfe, ob bereits Entry in Exporttabelle existiert
                if RR_L.FindFirst() then begin

                    // ---------- Übertrage Werte
                    TransferValuesToEntry(PlanCube_LT, RR_L, PlanDoc_PT);
                    RR_L.Modify();
                end else begin
                    // ---------- Erzeuge neuen Entry
                    RR_L.Init();
                    LastEntry_L := LastEntry_L + 1;
                    TransferIndexToEntry(PlanCube_LT, PlanDocLevel2_LT, RR_L, LastEntry_L);
                    TransferValuesToEntry(PlanCube_LT, RR_L, PlanDoc_PT);
                    RR_L.Insert();
                end;
            until PlanCube_LT.Next() = 0;
        Window_L.Close();
    end;

    [Scope('OnPrem')]
    procedure SetFilters(PlanCube_PT: Record "BET FN Planning Value Cube"; PlanDocLevel_PT: Record "BET FN Planning Document Level"; var RREntry_P: RecordRef)
    var
        PlanDoc_LT: Record "BET FN Planning Document";
        PlanSetup_LT: Record "BET FN Planning Setup";
        PlanLevel_LT: Record "BET FN Planning Level";
        PL_Functions_LC: Codeunit "BET FN Planning Functions";
        RRCube_L: RecordRef;
        RRLevel_L: RecordRef;
        FREntry_L: FieldRef;
        FRCube_L: FieldRef;
        FRLevel_L: FieldRef;
        Count_L: Integer;
        FilterText_L: Text[1024];
    begin
        // ---------- Übertrage Index auf Setview
        RRCube_L.GetTable(PlanCube_PT);
        RRLevel_L.GetTable(PlanDocLevel_PT);
        for Count_L := 1 to PL_Functions_LC.GetMaxNoOfLevels() do begin
            FRCube_L := RRCube_L.Field(Count_L);
            FRLevel_L := RRLevel_L.Field(Count_L * 10 + 1000);

            // ---------- Prüfe, ob Index belegt ist
            if (Format(FRLevel_L.Value()) <> '') and
               (PlanLevel_LT.Get(Format(FRLevel_L.Value()))) and
               (PlanLevel_LT."Export Field No." <> 0) then begin
                FREntry_L := RREntry_P.Field(PlanLevel_LT."Export Field No.");

                // ---------- Setze Indexfilter
                if Format(FRCube_L.Value()) <> '' then begin
                    FilterText_L := FilterText_L + FREntry_L.Caption() + '=FILTER(' + Format(FRCube_L.Value()) + '),';
                end else
                    FilterText_L := FilterText_L + FREntry_L.Caption() + '=CONST(''''),';
            end;
        end;
        PlanSetup_LT.FindFirst();
        PlanSetup_LT.TestField("Date Field in Export Table");

        // ---------- Datumsfeld
        FREntry_L := RREntry_P.Field(PlanSetup_LT."Date Field in Export Table");
        FRCube_L := RRCube_L.Field(PlanCube_PT.FieldNo(PlanCube_PT.Date));
        if Format(FRCube_L.Value()) <> '' then
            FilterText_L := FilterText_L + FREntry_L.Caption() + '=FILTER(' + Format(FRCube_L.Value()) + '),'
        else
            FilterText_L := FilterText_L + FREntry_L.Caption() + '=FILTER(=''''),';

        // ---------- Saison
        if PlanSetup_LT."Export Season" then begin
            PlanSetup_LT.TestField("Season Field in Export Table");
            FREntry_L := RREntry_P.Field(PlanSetup_LT."Season Field in Export Table");
            PlanDoc_LT.Get(PlanCube_PT."Planning Document No.");
            if PlanDoc_LT."Planning Season" <> '' then
                FilterText_L := FilterText_L + FREntry_L.Caption() + '=FILTER(' + PlanDoc_LT."Planning Season" + '),'
            else
                FilterText_L := FilterText_L + FREntry_L.Caption() + '=FILTER(=''''),';
        end;
        FilterText_L := DelChr(FilterText_L, '>', ',');

        RREntry_P.SetView('WHERE(' + FilterText_L + ')');
    end;

    [Scope('OnPrem')]
    procedure TransferIndexToEntry(PlanCube_PT: Record "BET FN Planning Value Cube"; PlanDocLevel_PT: Record "BET FN Planning Document Level"; var RREntry_P: RecordRef; EntryNo_P: Integer)
    var
        PlanDoc_LT: Record "BET FN Planning Document";
        PlanSetup_LT: Record "BET FN Planning Setup";
        PlanLevel_LT: Record "BET FN Planning Level";
        PlanFunctions_LC: Codeunit "BET FN Planning Functions";
        RRCube_L: RecordRef;
        RRLevel_L: RecordRef;
        FREntry_L: FieldRef;
        FRCube_L: FieldRef;
        FRLevel_L: FieldRef;
        Count_L: Integer;
    begin
        // ---------- Übertrage Indexfelder
        RRCube_L.GetTable(PlanCube_PT);
        RRLevel_L.GetTable(PlanDocLevel_PT);
        for Count_L := 1 to PlanFunctions_LC.GetMaxNoOfLevels() do begin
            FRCube_L := RRCube_L.Field(Count_L);
            FRLevel_L := RRLevel_L.Field(Count_L * 10 + 1000);
            // ---------- Prüfe, ob Index belegt ist
            if (Format(FRLevel_L.Value()) <> '') and
               (PlanLevel_LT.Get(Format(FRLevel_L.Value()))) and
               (PlanLevel_LT."Export Field No." <> 0) then begin
                FREntry_L := RREntry_P.Field(PlanLevel_LT."Export Field No.");
                FREntry_L.Value(FRCube_L.Value());
            end;
        end;
        PlanSetup_LT.FindFirst();
        PlanSetup_LT.TestField("Date Field in Export Table");

        // ---------- Datumsfeld
        FREntry_L := RREntry_P.Field(PlanSetup_LT."Date Field in Export Table");
        FRCube_L := RRCube_L.Field(PlanCube_PT.FieldNo(PlanCube_PT.Date));
        FREntry_L.Value := FRCube_L.Value();

        // ---------- Saison
        if PlanSetup_LT."Export Season" then begin
            PlanSetup_LT.TestField("Season Field in Export Table");
            FREntry_L := RREntry_P.Field(PlanSetup_LT."Season Field in Export Table");
            PlanDoc_LT.Get(PlanCube_PT."Planning Document No.");
            FREntry_L.Value(PlanDoc_LT."Planning Season");
        end;

        // ---------- Primärschlüsselfeld
        FREntry_L := RREntry_P.Field(PlanSetup_LT."PK Field in Export Table");
        FREntry_L.Value(EntryNo_P);
    end;

    [Scope('OnPrem')]
    procedure TransferValuesToEntry(PlanCube_PT: Record "BET FN Planning Value Cube"; var RREntry_P: RecordRef; PlanDoc_PT: Record "BET FN Planning Document")
    var
        PlanSetup_LT: Record "BET FN Planning Setup";
        ExportFieldref_LT: Record "BET FN Planning Export Fld Ref";
        RRCube_L: RecordRef;
        FREntry_L: FieldRef;
        FRCube_L: FieldRef;
        LastField_L: Integer;
        Temp1_L: Decimal;
        Temp2_L: Decimal;
    begin
        // ---------- Übertrage Wertefelder
        RRCube_L.GetTable(PlanCube_PT);
        ExportFieldref_LT.Reset();
        LastField_L := 0;
        if ExportFieldref_LT.Find('-') then
            repeat
                // ---------- Hole Feldzuweisung
                FREntry_L := RREntry_P.Field(ExportFieldref_LT."Export Field No.");
                FRCube_L := RRCube_L.Field(ExportFieldref_LT."Cube Field No.");
                // ---------- Leere Feld vor erster Zuweisung
                if LastField_L <> ExportFieldref_LT."Export Field No." then
                    FREntry_L.Value(0);
                Temp1_L := FREntry_L.Value();
                Temp2_L := FRCube_L.Value();
                // ---------- Addition/Subtraktion bei mehrfacher Zuweisung
                if ExportFieldref_LT."Reverse Sign" then
                    FREntry_L.Value(Temp1_L - Temp2_L)
                else
                    FREntry_L.Value(Temp1_L + Temp2_L);
                LastField_L := ExportFieldref_LT."Export Field No.";
            until ExportFieldref_LT.Next() = 0;
        PlanSetup_LT.FindFirst();
        PlanSetup_LT.TestField("Doc. No. Field in Export Table");
        // ---------- Planungsbelegnr. Speichern
        FREntry_L := RREntry_P.Field(PlanSetup_LT."Doc. No. Field in Export Table");
        FRCube_L := RRCube_L.Field(PlanCube_PT.FieldNo(PlanCube_PT."Planning Document No."));
        FREntry_L.Value(FRCube_L.Value());

        //### Geschäftsjahr speichern:
        FREntry_L := RREntry_P.Field(15);
        FREntry_L.Value(PlanDoc_PT."Financial Year");
    end;
}

