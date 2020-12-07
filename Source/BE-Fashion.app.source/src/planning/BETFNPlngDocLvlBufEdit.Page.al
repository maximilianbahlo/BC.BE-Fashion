/// <summary>
/// [planning]
/// Modules: 
/// </summary>
page 5138647 "BET FN Plng Doc Lvl Buf Edit"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Planning Document Level';
    DeleteAllowed = false;
    Editable = true;
    InsertAllowed = false;
    PageType = List;
    SourceTable = "BET FN Planning Doc Lvl Buf";
    SourceTableView = SORTING("Planning Document No.", "Planning Document Level", "Index Code");

    layout
    {
        area(content)
        {
            repeater(Control1117300000)
            {
                ShowCaption = false;
                field("Planning Document No."; "Planning Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Planning Document No.';
                    Editable = false;
                    Visible = false;
                }
                field("Planning Document Level"; "Planning Document Level")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Planning Document Level.';
                    Editable = false;
                    Visible = false;
                }
                field("Index Code"; "Index Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Index Code.';
                    Editable = false;
                }
                field(Active; Active)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Active.';

                    trigger OnValidate()
                    begin
                        SetActive();
                    end;
                }
                field("Index Description"; "Index Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Index Description.';
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Activate all")
            {
                ApplicationArea = All;
                Caption = 'Activate all';
                Tooltip = 'Activate all';
                Image = Start;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    SetAllActive();
                end;
            }
        }
    }

    trigger OnClosePage()
    var
        LevelBuffer_LT: Record "BET FN Planning Doc Lvl Buf";
        OneElementMustbeActivatedMsg: Label 'At least one element per level must be activated.';
    begin
        LevelBuffer_LT.Reset();
        LevelBuffer_LT.SetRange("Planning Document No.", "Planning Document No.");
        LevelBuffer_LT.SetRange("Planning Document Level", "Planning Document Level");
        LevelBuffer_LT.SetRange(Active, true);
        if LevelBuffer_LT.Count() < 1 then
            Message(OneElementMustbeActivatedMsg);
    end;

    trigger OnInit()
    begin
        WeightEditable_G := true;
    end;

    trigger OnOpenPage()
    var
        PlanDoc_LT: Record "BET FN Planning Document";
        PlanDocLevel_LT: Record "BET FN Planning Document Level";
        DocNo_L: Text[30];
        vert_L: Integer;
        PlanDocNotFoundErr: Label 'Planning Document not found.';
    begin
        FilterGroup := 2;
        if not Evaluate(DocNo_L, GetFilter("Planning Document No.")) then
            exit;
        if not Evaluate(vert_L, GetFilter("Planning Document Level")) then
            exit;
        FilterGroup := 0;

        AllActive_G := false;

        if not PlanDoc_LT.Get(DocNo_L) then
            Error(PlanDocNotFoundErr);

        if vert_L = 0 then
            CurrPage.Editable(false);

        //### Ebene in Fenstercaption anzeigen:
        if PlanDocLevel_LT.Get(DocNo_L, vert_L) then
            CurrPage.Caption(CurrPage.Caption() + ' - ' + PlanDocLevel_LT."Index Description");
    end;

    var
        AllActive_G: Boolean;
        [InDataSet]
        WeightEditable_G: Boolean;

    [Scope('OnPrem')]
    procedure SetActive()
    var
        PlanDocLevel_LT: Record "BET FN Planning Document Level";
        PlanFunctions_LC: Codeunit "BET FN Planning Functions";
    begin
        Percentage := 0;
        Modify();

        PlanFunctions_LC.SetRelatedBufferLines(Rec, Active);

        CheckPercentage(Active);

        //PlanFunctions_LC.CountBufferRecords("Planning Document No.");

        if PlanDocLevel_LT.Get("Planning Document No.", 0) then
            PlanDocLevel_LT.UpdateNoOfRecords(PlanDocLevel_LT);

        CurrPage.Update();
    end;

    [Scope('OnPrem')]
    procedure SetAllActive()
    var
        LevelBuffer_LT: Record "BET FN Planning Doc Lvl Buf";
        PlanDocLevelBuffer_LT: Record "BET FN Planning Doc Lvl Buf";
        PlanFunctions_LC: Codeunit "BET FN Planning Functions";
        Weight_L: Decimal;
    begin
        //### wenn nicht alle aktiv sind: setze nur inaktive aktiv und bearbeite nur diese Zeilen
        //### wenn alle aktiv sind: bearbeite alle Zeilen
        PlanDocLevelBuffer_LT.Reset();
        PlanDocLevelBuffer_LT.CopyFilters(Rec);
        PlanDocLevelBuffer_LT.SetRange("Planning Document No.", "Planning Document No.");
        PlanDocLevelBuffer_LT.SetRange("Planning Document Level", "Planning Document Level");
        PlanDocLevelBuffer_LT.SetRange(Active, false);
        if PlanDocLevelBuffer_LT.FindFirst() then
            AllActive_G := false
        else
            AllActive_G := true;

        PlanDocLevelBuffer_LT.SetRange(Active);
        PlanDocLevelBuffer_LT.ModifyAll(Active, not AllActive_G);

        LevelBuffer_LT.Reset();
        LevelBuffer_LT.SetRange("Planning Document No.", "Planning Document No.");
        LevelBuffer_LT.SetRange("Planning Document Level", "Planning Document Level");

        if LevelBuffer_LT.Find('-') then
            repeat
                PlanFunctions_LC.SetRelatedBufferLines(LevelBuffer_LT, not AllActive_G);
            until LevelBuffer_LT.Next() = 0;

        //### wenn alle deaktiviert werden: Prozentwerte auf 0 setzen
        if AllActive_G then
            LevelBuffer_LT.ModifyAll(Percentage, 0)
        else begin
            //### beim Aktivieren aller Zeilen: Prozente für alle Zeilen berechnen!
            LevelBuffer_LT.Reset();
            LevelBuffer_LT.SetRange("Planning Document No.", "Planning Document No.");
            LevelBuffer_LT.SetRange("Planning Document Level", "Planning Document Level");
            LevelBuffer_LT.CalcSums(Weight);
            Weight_L := LevelBuffer_LT.Weight;
            if LevelBuffer_LT.Find('-') then
                repeat
                    if Weight_L <> 0 then
                        LevelBuffer_LT.Percentage := LevelBuffer_LT.Weight / Weight_L * 100
                    else
                        LevelBuffer_LT.Percentage := 0;
                    LevelBuffer_LT.Modify();
                until LevelBuffer_LT.Next() = 0;
        end;

        PlanFunctions_LC.CountBufferRecords_obsolete("Planning Document No.");
    end;
}

