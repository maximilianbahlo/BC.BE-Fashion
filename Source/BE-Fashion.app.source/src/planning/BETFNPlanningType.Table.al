/// <summary>
/// [planning]
/// Modules: 
/// </summary>
table 5138648 "BET FN Planning Type"
{
    Caption = 'Planning Type';
    DrillDownPageID = "BET FN Planning Type";
    LookupPageID = "BET FN Planning Type";

    fields
    {
        field(1; "Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
        }
        field(2; Description; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Beschreibung';
        }
        field(5; "Write Planning Entries"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Schreibe Planungsposten';
        }
        field(6; "Layout Template"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Layoutvorlage';
            TableRelation = "BET FN Planning Layout Tmplt";
        }
        field(7; "Company Plan"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Company Plan';
            Description = 'Kennzeichen für Umsatzplanung';
        }
        field(8; "Purchase Plan"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Purchase Plan';
            Description = 'Kennzeichen für Einkaufsplanung';
        }
        field(10; Level1; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Ebene 1';
            TableRelation = "BET FN Planning Level" WHERE(Activated = CONST(true));

            trigger OnValidate()
            begin
                if Level1 <> '' then begin
                    if not PlanLevel_GT.Get(Level1) or
                      (not PlanLevel_GT.Activated) then
                        Error(LevelNotAvailableErr, Level1);
                    CheckLevel1();
                end;
            end;
        }
        field(11; Level2; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Ebene 2';
            TableRelation = "BET FN Planning Level" WHERE(Activated = CONST(true));

            trigger OnValidate()
            begin
                if Level2 <> '' then begin
                    if not PlanLevel_GT.Get(Level2) or
                      (not PlanLevel_GT.Activated) then
                        Error(LevelNotAvailableErr, Level2);
                    CheckLevel2();
                end;
            end;
        }
        field(12; Level3; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Ebene 3';
            TableRelation = "BET FN Planning Level" WHERE(Activated = CONST(true));

            trigger OnValidate()
            begin
                if Level3 <> '' then begin
                    if not PlanLevel_GT.Get(Level3) or
                      (not PlanLevel_GT.Activated) then
                        Error(LevelNotAvailableErr, Level3);
                    CheckLevel3();
                end;
            end;
        }
        field(13; Level4; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Ebene 4';
            TableRelation = "BET FN Planning Level" WHERE(Activated = CONST(true));

            trigger OnValidate()
            begin
                if Level4 <> '' then begin
                    if not PlanLevel_GT.Get(Level4) or
                      (not PlanLevel_GT.Activated) then
                        Error(LevelNotAvailableErr, Level4);
                    CheckLevel4();
                end;
            end;
        }
        field(14; Level5; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Ebene 5';
            TableRelation = "BET FN Planning Level" WHERE(Activated = CONST(true));

            trigger OnValidate()
            begin
                if Level5 <> '' then begin
                    if not PlanLevel_GT.Get(Level5) or
                      (not PlanLevel_GT.Activated) then
                        Error(LevelNotAvailableErr, Level5);
                    CheckLevel5();
                end;
            end;
        }
        field(15; Level6; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Ebene 6';

            trigger OnValidate()
            begin
                if Level6 <> '' then begin
                    if not PlanLevel_GT.Get(Level6) or
                      (not PlanLevel_GT.Activated) then
                        Error(LevelNotAvailableErr, Level6);
                    CheckLevel6();
                end;
            end;
        }
        field(18; "Use Date Level"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Use Date Level';
            Description = 'Datumsebene optional';
        }
        field(20; "Starting Level"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Starting Level';
            Description = 'Einstieg bei Öffnen des Belegs';
            OptionCaption = ' ,Ebene 1,Ebene 2,Ebene 3,Ebene 4,Ebene 5';
            OptionMembers = Level0,Level1,Level2,Level3,Level4,Level5;

            trigger OnValidate()
            begin
                CheckStartingLevel();
            end;
        }
        field(120; "Auto Filter On Level Changing"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Auto Filter On Level Changing';
            Description = 'automatisches Filtern beim Wechsel in untere Ebene/Datumsebene';
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
            MaintainSIFTIndex = false;
        }
    }

    fieldgroups
    {
    }

    var
        PlanLevel_GT: Record "BET FN Planning Level";
        LevelNotAvailableErr: Label 'Ebene %1 steht nicht zur Verfügung.', Comment = '%1';
        LevelAlreadyInUseErr: Label 'Ebene %1 wird bereits verwendet.', Comment = '%1';
        InsertLevelErr: Label 'Bitte Ebenen beginnend bei 1 angeben.  ';

    [Scope('OnPrem')]
    procedure CheckLevel1()
    begin
        if (Level1 = Level2) or
           (Level1 = Level3) or
           (Level1 = Level4) or
           (Level1 = Level5) or
           (Level1 = Level6) then
            Error(LevelAlreadyInUseErr, Level1);
    end;

    [Scope('OnPrem')]
    procedure CheckLevel2()
    begin
        if (Level2 = Level1) or
           (Level2 = Level3) or
           (Level2 = Level4) or
           (Level2 = Level5) or
           (Level2 = Level6) then
            Error(LevelAlreadyInUseErr, Level2);

        if Level1 = '' then
            Error(InsertLevelErr);
    end;

    [Scope('OnPrem')]
    procedure CheckLevel3()
    begin
        if (Level3 = Level1) or
           (Level3 = Level2) or
           (Level3 = Level4) or
           (Level3 = Level5) or
           (Level3 = Level6) then
            Error(LevelAlreadyInUseErr, Level3);

        if (Level1 = '') or
           (Level2 = '') then
            Error(InsertLevelErr);
    end;

    [Scope('OnPrem')]
    procedure CheckLevel4()
    begin
        if (Level4 = Level1) or
           (Level4 = Level2) or
           (Level4 = Level3) or
           (Level4 = Level5) or
           (Level4 = Level6) then
            Error(LevelAlreadyInUseErr, Level4);

        if (Level1 = '') or
           (Level2 = '') or
           (Level3 = '') then
            Error(InsertLevelErr);
    end;

    [Scope('OnPrem')]
    procedure CheckLevel5()
    begin
        if (Level5 = Level1) or
           (Level5 = Level2) or
           (Level5 = Level3) or
           (Level5 = Level4) or
           (Level5 = Level6) then
            Error(LevelAlreadyInUseErr, Level5);

        if (Level1 = '') or
           (Level2 = '') or
           (Level3 = '') or
           (Level4 = '') then
            Error(InsertLevelErr);
    end;

    [Scope('OnPrem')]
    procedure CheckLevel6()
    begin
        if (Level6 = Level1) or
           (Level6 = Level2) or
           (Level6 = Level3) or
           (Level6 = Level4) or
           (Level6 = Level5) then
            Error(LevelAlreadyInUseErr, Level6);

        if (Level1 = '') or
           (Level2 = '') or
           (Level3 = '') or
           (Level4 = '') or
           (Level5 = '') then
            Error(InsertLevelErr);
    end;

    [Scope('OnPrem')]
    procedure CheckStartingLevel()
    var
        LevelHasNotBeenDefinedErr: Label 'Level %1 has not been defined.', Comment = '%1';
    begin
        case "Starting Level" of
            0:
                ;
            1:
                if Level1 = '' then
                    Error(LevelHasNotBeenDefinedErr, "Starting Level");
            2:
                if Level2 = '' then
                    Error(LevelHasNotBeenDefinedErr, "Starting Level");
            3:
                if Level3 = '' then
                    Error(LevelHasNotBeenDefinedErr, "Starting Level");
            4:
                if Level4 = '' then
                    Error(LevelHasNotBeenDefinedErr, "Starting Level");
            5:
                if Level5 = '' then
                    Error(LevelHasNotBeenDefinedErr, "Starting Level");
        end;
    end;
}

