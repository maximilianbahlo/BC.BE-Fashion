/// <summary>
/// [analysis-view]
/// Modules: 
/// </summary>
codeunit 5079250 "BET FN Item Update Analy View"
{
    Access = Public;

    Permissions = tabledata "Analysis View Filter" = r,
                              tabledata "BET FN Fashion Analy View Ent" = rmid,
                              tabledata "BET FN Fashion Analysis View" = rm,
                              tabledata "Value Entry" = r;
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
        AnalysisView_GT: Record "BET FN Fashion Analysis View";
        ValueEntry_GT: Record "Value Entry";
        ShowProgressWindow_G: Boolean;
        Window_G: Dialog;
        MaxNumber_G: Integer;
        AnalysisViewLbl: Label 'Analysis View     #1############################\\', Comment = '%1';
        AverageSpeedLbl: Label 'Average Speed     #5########\', Comment = '%5';
        EntriesLbl: Label 'Entries                     #7########\', Comment = '%7';
        ProgressTxt: Label '#6############### @3@@@@@@@@@@@@@@@@@@@@@@@@@@@@\\', Comment = '%6 %3';
        SpeedLbl: Label 'Speed: (Entries/s)#4########\', Comment = '%4';
        SummarizingLbl: Label 'Summarizing';
        TimeLbl: Label 'Time                      #8########\', Comment = '%8';
        UpdateQst: Label 'Do you want to update %1 %2?', Comment = '%1 %2';
        UpdatingTableLbl: Label 'Updating table    #2############################\', Comment = '%2';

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

        if AnalysisView2_LT.FindSet(true) then
            repeat
                UpdateOne(AnalysisView2_LT, Which_P, not DirectlyFromPosting_P);
            until AnalysisView2_LT.Next() = 0;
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
            if ValueEntry_GT.FindLast() then begin
                LastEntryNo_L := ValueEntry_GT."Entry No.";
                if ShowProgressWindow_G then
                    UpdateWindowHeader();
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

    local procedure UpdateWindowHeader()

    begin
        Window_G.Update(3, 0);
        Window_G.Update(4, 0);
        Window_G.Update(5, 0);

    end;
}

