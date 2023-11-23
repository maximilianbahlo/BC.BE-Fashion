/// <summary>
/// [analysis-view]
/// Modules: 
/// </summary>
codeunit 5079250 "BET FN Item Update Analy View"
{
    Permissions = tabledata "BET FN Fashion Analysis View" = rm,
                  tabledata "Analysis View Filter" = r,
                  tabledata "BET FN Fashion Analy View Ent" = rimd;
    TableNo = "BET FN Fashion Analysis View";

    trigger OnRun()
    var
        ConfirmManagement: Codeunit "Confirm Management";
    begin
        MaxNumber_G := 2147483647;
        if Rec.Code <> '' then
            if ConfirmManagement.GetResponse(StrSubstNo(UpdateQst, Rec.TableCaption(), Rec.Code), true) then begin
                Rec.Modify();
                UpdateOne(Rec, 2, true);
            end;
    end;

    var
        TempAnalysisViewFilter_GT: Record "Analysis View Filter" temporary;
        AnalysisView_GT: Record "BET FN Fashion Analysis View";
        AnalysisViewEntry_GT: Record "BET FN Fashion Analy View Ent";
        TempAnalysisViewEntry_GT: Record "BET FN Fashion Analy View Ent" temporary;
        ItemAnalysisViewText_GT: Record "BET FN Fashion Ansis View Txt";
        TempDimBuf_GT: Record "Dimension Buffer" temporary;
        ValueEntry_GT: Record "Value Entry";
        FilterIsInitialized_G: Boolean;
        ShowProgressWindow_G: Boolean;
        PrevCalculatedPostingDate_G: Date;
        PrevPostingDate_G: Date;
        StartTime_G: DateTime;
        Window_G: Dialog;
        LedgEntryDimEntryNo_G: Integer;
        MaxNumber_G: Integer;
        NoOfEntries_G: Integer;
        WinLastEntryNo_G: Integer;
        WinPrevEntryNo_G: Integer;
        WinTotalCounter_G: Integer;
        WinUpdateCounter_G: Integer;
        AnalysisViewLbl: Label 'Analysis View     #1############################\\', Comment = '%1';
        AverageSpeedLbl: Label 'Average Speed     #5########\', Comment = '%5';
        EntriesLbl: Label 'Entries                     #7########\', Comment = '%7';
        ProgressTxt: Label '#6############### @3@@@@@@@@@@@@@@@@@@@@@@@@@@@@\\', Comment = '%6 %3';
        SpeedLbl: Label 'Speed: (Entries/s)#4########\', Comment = '%4';
        SummarizingLbl: Label 'Summarizing';
        TimeLbl: Label 'Time                      #8########\', Comment = '%8';
        UpdateQst: Label 'Do you want to update %1 %2?', Comment = '%1 %2';
        UpdatingDatabaseLbl: Label 'Updating Database';
        UpdatingTableLbl: Label 'Updating table    #2############################\', Comment = '%2';
        WinTime0_G: Time;
        WinTime1_G: Time;
        WinTime2_G: Time;

    local procedure CalculatePeriodStart(PostingDate_P: Date; DateCompression_P: Integer): Date
    var
        AccountingPeriod_LT: Record "Accounting Period";
    begin
        if PostingDate_P = ClosingDate(PostingDate_P) then
            exit(PostingDate_P);

        case DateCompression_P of
            AnalysisView_GT."Date Compression"::Week:
                PostingDate_P := CalcDate('<CW+1D-1W>', PostingDate_P);
            AnalysisView_GT."Date Compression"::Month:
                PostingDate_P := CalcDate('<CM+1D-1M>', PostingDate_P);
            AnalysisView_GT."Date Compression"::Quarter:
                PostingDate_P := CalcDate('<CQ+1D-1Q>', PostingDate_P);
            AnalysisView_GT."Date Compression"::Year:
                PostingDate_P := CalcDate('<CY+1D-1Y>', PostingDate_P);
            AnalysisView_GT."Date Compression"::Period:
                begin
                    if PostingDate_P <> PrevPostingDate_G then begin
                        PrevPostingDate_G := PostingDate_P;
                        AccountingPeriod_LT.SetRange("Starting Date", 0D, PostingDate_P);
                        if AccountingPeriod_LT.Find('+') then
                            PrevCalculatedPostingDate_G := AccountingPeriod_LT."Starting Date"
                        else
                            PrevCalculatedPostingDate_G := PostingDate_P;
                    end;
                    PostingDate_P := PrevCalculatedPostingDate_G;
                end;
        end;
        exit(PostingDate_P);
    end;

    local procedure FilterIncludesBlanks(var TheFilter_P: Code[250]): Boolean
    var
        TempDimBuf2_LT: Record "Dimension Buffer" temporary;
    begin
        TempDimBuf2_LT.Init();
        TempDimBuf2_LT.Insert();
        TempDimBuf2_LT.SetFilter(TempDimBuf2_LT."Dimension Code", TheFilter_P);
        exit(not TempDimBuf2_LT.IsEmpty());

    end;

    local procedure FindNextLedgerEntryNo(ActualEntryNo_P: Integer)
    var
        AnalysisViewFilter_LT: Record "Analysis View Filter";
        Found_L: Boolean;
    begin
        if not FilterIsInitialized_G then begin
            LedgEntryDimEntryNo_G := 0;
            TempAnalysisViewFilter_GT.DeleteAll();
            TempDimBuf_GT.DeleteAll();
            AnalysisViewFilter_LT.SetRange("Analysis View Code", AnalysisView_GT.Code);
            AnalysisViewFilter_LT.SetFilter("Dimension Value Filter", '<>%1', '');
            if AnalysisViewFilter_LT.Find('-') then
                repeat
                    TempAnalysisViewFilter_GT.Init();
                    TempAnalysisViewFilter_GT."Dimension Code" := AnalysisViewFilter_LT."Dimension Code";
                    TempAnalysisViewFilter_GT."Dimension Value Filter" := AnalysisViewFilter_LT."Dimension Value Filter";
                    TempAnalysisViewFilter_GT.Insert();
                    TempDimBuf_GT.Init();
                    TempDimBuf_GT."Dimension Code" := AnalysisViewFilter_LT."Dimension Code";
                    if FilterIncludesBlanks(AnalysisViewFilter_LT."Dimension Value Filter") then
                        TempDimBuf_GT."Dimension Value Code" := '*';
                    TempDimBuf_GT.Insert();
                until AnalysisViewFilter_LT.Next() = 0
            else
                LedgEntryDimEntryNo_G := MaxNumber_G;  // No filters are set
            FilterIsInitialized_G := true;
        end;
        // Synchronize TempDimBuf_GT with ActualEntryNo_L and check for match
        if LedgEntryDimEntryNo_G < ActualEntryNo_P then begin
            Found_L := false;
            LedgEntryDimEntryNo_G := ActualEntryNo_P;
            while (not Found_L) and (LedgEntryDimEntryNo_G > 0) do begin
                Found_L := true;
                if TempDimBuf_GT.Find('-') then
                    repeat
                        if TempDimBuf_GT."Line No." < LedgEntryDimEntryNo_G then begin
                            TempAnalysisViewFilter_GT.Get('', TempDimBuf_GT."Dimension Code");
                            TempDimBuf_GT.Modify();
                        end;
                        Found_L :=
                          Found_L and
                          ((TempDimBuf_GT."Line No." = LedgEntryDimEntryNo_G) or
                          (TempDimBuf_GT."Dimension Value Code" = '*') and
                          (TempDimBuf_GT."Line No." >= LedgEntryDimEntryNo_G));

                        if TempDimBuf_GT."Dimension Value Code" = '*' then begin
                            if (TempDimBuf_GT."Line No." = MaxNumber_G) or
                               (LedgEntryDimEntryNo_G > 0) and (TempDimBuf_GT."Line No." < LedgEntryDimEntryNo_G)
                            then
                                LedgEntryDimEntryNo_G := LedgEntryDimEntryNo_G + 1;
                        end else
                            if (TempDimBuf_GT."Line No." = 0) or
                               (LedgEntryDimEntryNo_G > 0) and (TempDimBuf_GT."Line No." > LedgEntryDimEntryNo_G)
                            then
                                LedgEntryDimEntryNo_G := TempDimBuf_GT."Line No.";
                    until (TempDimBuf_GT.Next() = 0) or (LedgEntryDimEntryNo_G = 0);
            end;
        end;
    end;

    local procedure FlushAnalysisViewEntry()
    begin
        if ShowProgressWindow_G then
            Window_G.Update(6, UpdatingDatabaseLbl);
        if TempAnalysisViewEntry_GT.Find('-') then
            repeat
                AnalysisViewEntry_GT.Init();
                AnalysisViewEntry_GT := TempAnalysisViewEntry_GT;
                if not AnalysisViewEntry_GT.Insert() then begin
                    AnalysisViewEntry_GT.Find();
                    AnalysisViewEntry_GT.Amount :=
                      AnalysisViewEntry_GT.Amount + TempAnalysisViewEntry_GT.Amount;
                    AnalysisViewEntry_GT.Modify();
                end;
            until TempAnalysisViewEntry_GT.Next() = 0;
        TempAnalysisViewEntry_GT.DeleteAll();
        NoOfEntries_G := 0;
        if ShowProgressWindow_G then
            Window_G.Update(6, SummarizingLbl);
    end;

    local procedure InitWindow()
    begin
        Window_G.Open(
          AnalysisViewLbl +
          UpdatingTableLbl +
          ProgressTxt +
          SpeedLbl +
          AverageSpeedLbl +
          EntriesLbl +
          TimeLbl);
        Window_G.Update(6, SummarizingLbl);

        StartTime_G := CurrentDateTime();
    end;

    procedure Update(var NewAnalysisView_PT: Record "BET FN Fashion Analysis View"; Which_P: Option "Ledger Entries","Budget Entries",Both; ShowWindow_P: Boolean)
    begin
        MaxNumber_G := 2147483647;
        NewAnalysisView_PT.TestField(Blocked, false);
        UpdateOne(NewAnalysisView_PT, Which_P, ShowWindow_P);
    end;

    procedure UpdateAll(Which_P: Option "Ledger Entries","Budget Entries",Both; DirectlyFromPosting_P: Boolean)
    var
        AnalysisView2_LT: Record "BET FN Fashion Analysis View";
    begin
        MaxNumber_G := 2147483647;
        AnalysisView2_LT.SetRange(Blocked, false);
        if DirectlyFromPosting_P then
            AnalysisView2_LT.SetRange("Update on Posting", true);

        AnalysisView2_LT.LockTable();
        if AnalysisView2_LT.Find('-') then
            repeat
                UpdateOne(AnalysisView2_LT, Which_P, not DirectlyFromPosting_P);
            until AnalysisView2_LT.Next() = 0;
    end;

    local procedure UpdateAnalysisViewEntry(DimValue1_P: Code[20]; DimValue2_P: Code[20]; DimValue3_P: Code[20]; DimValue4_P: Code[20])
    var
        ValueEntry_LT: Record "Value Entry";
        ValueEntryRecRef_LTR: RecordRef;
        PostingDate_L: Date;
        PostingDateVJ_L: Date;
        tempDec_L: Decimal;
        EntryNo_L: Integer;
        tempInt_L: Integer;
    begin
        PostingDate_L := ValueEntry_GT."Posting Date";
        if PostingDate_L < AnalysisView_GT."Starting Date" then begin
            PostingDate_L := AnalysisView_GT."Starting Date" - 1;
            EntryNo_L := 0;
        end else begin
            PostingDate_L := CalculatePeriodStart(PostingDate_L, AnalysisView_GT."Date Compression");
            if PostingDate_L < AnalysisView_GT."Starting Date" then
                PostingDate_L := AnalysisView_GT."Starting Date";
            if (AnalysisView_GT."Date Compression" = AnalysisView_GT."Date Compression"::None) then
                EntryNo_L := ValueEntry_GT."Entry No."
            else
                EntryNo_L := 0;
        end;

        TempAnalysisViewEntry_GT."Analysis View Code" := AnalysisView_GT.Code;
        TempAnalysisViewEntry_GT."Posting Date" := PostingDate_L;
        TempAnalysisViewEntry_GT."Dimension 1 Value Code" := DimValue1_P;
        TempAnalysisViewEntry_GT."Dimension 2 Value Code" := DimValue2_P;
        TempAnalysisViewEntry_GT."Dimension 3 Value Code" := DimValue3_P;
        TempAnalysisViewEntry_GT."Dimension 4 Value Code" := DimValue4_P;
        TempAnalysisViewEntry_GT."Entry No." := EntryNo_L;

        ItemAnalysisViewText_GT.Reset();
        if ItemAnalysisViewText_GT.Find('-') then begin
            PostingDateVJ_L := ValueEntry_GT."Posting Date";
            PostingDateVJ_L := CalcDate('<-1Y>', PostingDateVJ_L);
            repeat
                if ItemAnalysisViewText_GT.Vorjahresvergleichswert = true then
                    TempAnalysisViewEntry_GT."Posting Date" := CalcDate('<+1Y>', PostingDate_L)
                else
                    TempAnalysisViewEntry_GT."Posting Date" := PostingDate_L;

                if (ValueEntry_GT."Item Ledger Entry Type" = ItemAnalysisViewText_GT."Item Ledger Entry Type") or
                 (ItemAnalysisViewText_GT."Item Ledger Entry Type" = ItemAnalysisViewText_GT."Item Ledger Entry Type"::" ")
                then begin
                    TempAnalysisViewEntry_GT."Item Entry Type" := ItemAnalysisViewText_GT."Item Analysis View Code";

                    Clear(tempInt_L);
                    tempInt_L := ItemAnalysisViewText_GT."Value Entry Fieldnumber";

                    ValueEntry_LT.Reset();
                    ValueEntry_LT.SetRange("Entry No.", ValueEntry_GT."Entry No.");
                    if ValueEntry_LT.Find('-') then;
                    ValueEntryRecRef_LTR.GetTable(ValueEntry_LT);
                    Clear(tempDec_L);
                    if Evaluate(tempDec_L, Format(ValueEntryRecRef_LTR.Field(ItemAnalysisViewText_GT."Value Entry Fieldnumber"))) then;

                    if TempAnalysisViewEntry_GT.Find() then begin
                        if not ItemAnalysisViewText_GT.Vorjahresvergleichswert then begin
                            TempAnalysisViewEntry_GT.Amount := TempAnalysisViewEntry_GT.Amount + tempDec_L;
                            TempAnalysisViewEntry_GT.Modify();
                        end;
                    end else begin
                        TempAnalysisViewEntry_GT.Amount := tempDec_L;
                        if (TempAnalysisViewEntry_GT.Amount <> 0) and (TempAnalysisViewEntry_GT."Posting Date" <= WorkDate()) then begin
                            TempAnalysisViewEntry_GT.Init();
                            TempAnalysisViewEntry_GT.Insert();
                            NoOfEntries_G := NoOfEntries_G + 1;
                        end;
                    end;
                end;
            until ItemAnalysisViewText_GT.Next() = 0;
        end;

        if NoOfEntries_G >= 10000 then
            FlushAnalysisViewEntry();
    end;

    local procedure UpdateOne(var NewAnalysisView_PT: Record "BET FN Fashion Analysis View"; Which_P: Option "Ledger Entries","Budget Entries",Both; ShowWindow_P: Boolean)
    var
        LastEntryNo_L: Integer;
    begin
        AnalysisView_GT := NewAnalysisView_PT;
        AnalysisView_GT.TestField(Blocked, false);
        ShowProgressWindow_G := ShowWindow_P;
        if ShowProgressWindow_G then
            InitWindow();

        if Which_P in [Which_P::"Ledger Entries", Which_P::Both] then begin
            ValueEntry_GT.Reset();
            ValueEntry_GT.SetRange("Entry No.", AnalysisView_GT."Last Entry No." + 1, MaxNumber_G);
            if ValueEntry_GT.Find('+') then begin
                LastEntryNo_L := ValueEntry_GT."Entry No.";
                if ShowProgressWindow_G then
                    UpdateWindowHeader(Database::"Analysis View Entry", ValueEntry_GT."Entry No.");
                ValueEntry_GT.SetRange("Entry No.", AnalysisView_GT."Last Entry No." + 1, LastEntryNo_L);
                // UpdateEntries;
                AnalysisView_GT."Last Entry No." := LastEntryNo_L;
            end;
        end;

        AnalysisView_GT."Last Date Updated" := Today();
        AnalysisView_GT.Modify();

        if ShowProgressWindow_G then
            Window_G.Close();
    end;

    local procedure UpdateWindowCounter(EntryNo_P: Integer)
    begin
        WinUpdateCounter_G := WinUpdateCounter_G + 1;
        WinTime2_G := Time();
        if (WinTime2_G > WinTime1_G + 1000) or (EntryNo_P = WinLastEntryNo_G) then begin
            if WinLastEntryNo_G <> 0 then
                Window_G.Update(3, 100 * (100 * EntryNo_P div WinLastEntryNo_G));
            WinPrevEntryNo_G := EntryNo_P;
            WinTotalCounter_G := WinTotalCounter_G + WinUpdateCounter_G;
            if WinTime2_G <> WinTime1_G then
                Window_G.Update(4, Round(WinUpdateCounter_G * (1000 / (WinTime2_G - WinTime1_G)), 1));
            if WinTime2_G <> WinTime0_G then
                Window_G.Update(5, Round(WinTotalCounter_G * (1000 / (WinTime2_G - WinTime0_G)), 1));
            Window_G.Update(7, WinTotalCounter_G);
            Window_G.Update(8, Round(((CurrentDateTime() - StartTime_G) / 1000) / 60));
            WinTime1_G := WinTime2_G;
            WinUpdateCounter_G := 0;
        end;
    end;

    local procedure UpdateWindowHeader(TableID_P: Integer; EntryNo_P: Integer)
    var
        Object_LT: Record AllObjWithCaption;
    begin
        WinLastEntryNo_G := EntryNo_P;
        WinPrevEntryNo_G := 0;
        WinTotalCounter_G := 0;
        Object_LT.Get(Object_LT."Object Type"::Table, '', TableID_P);
        Window_G.Update(1, AnalysisView_GT.Code);
        Window_G.Update(2, Object_LT."Object Name");
        Window_G.Update(3, 0);
        Window_G.Update(4, 0);
        Window_G.Update(5, 0);
        WinTime0_G := Time();
        WinTime1_G := WinTime0_G;
        WinTime2_G := WinTime0_G;
    end;
}

