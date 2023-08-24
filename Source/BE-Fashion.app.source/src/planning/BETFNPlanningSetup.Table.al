/// <summary>
/// [planning]
/// Modules: 
/// </summary>
table 5138637 "BET FN Planning Setup"
{
    // BEDAV ASH 160122 : bei Verwendung von vielen Spalten und nicht fixierbarer Spalten kann das Infofeld eingeblendet werden (zeigt Infos der akt. Zeile)
    // beterna USC 05.02.18 alle Nummernserie-Felder auf Code20 umgestellt (Upgrade NAV2018)

    Caption = 'Planning Setup';
    DataClassification = CustomerContent;

    fields
    {
        field(1; Index; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line no.';
        }
        field(50; "Last Value Entry in FSE"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Value Entry in FSE';

            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(60; "SQL User"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'User for SQL queries';
            Description = 'für Verwendung von Stored Procedures';

            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(61; "SQL PW"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Password for SQL queries';
            Description = 'für Verwendung von Stored Procedures';

            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(62; "SQL Server"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'EXEC Server';
            Description = 'für Verwendung von Stored Procedures';

            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(63; "SQL Database"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'EXEC Database';
            Description = 'für Verwendung von Stored Procedures';

            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(65; "Last Update FSE"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Update Statistic Entries';
            Description = 'Date of the last update of the statistic entry table';
        }
        field(101; "No. of Records for Warning"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'No. of Records for Warning';
        }
        field(102; "Calc. Start Inventory"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Calculate Start Inventory';
            Description = 'Hochrechnung Anfangsbestand bei Belegaufbau';

            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(103; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. Series';
            Description = 'Nummernserie';
            TableRelation = "No. Series";
        }
        field(104; "Check For Unsaved Lines"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Check For Unsaved Lines';
            Description = 'Prüfung auf ungespeicherte Werte bei Belegfreigabe';
        }
        field(105; "No Future Seasons"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'No Future Seasons';
            Description = 'Berechnung der IST-Werte im OTB: Saisonware zukünftiger Saisons kann ausgeschlossen werden';

            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(106; "Assume Reference Values"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Assume Reference Values';
            Description = 'Übernahme der VJ-Kalkulationen + DS-Preise in Plan';

            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(107; "Dateformula Outst. Orders"; DateFormula)
        {
            DataClassification = CustomerContent;
            Caption = 'Dateformula Outst. Orders';
            Description = 'für Berechnung der Ist-Orders im Kontrollbeleg werden die x letzten Monate zusammengefaßt';
        }
        field(108; "Default Dependency Template"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Default Dependency Template';
            Description = 'OBSOLETE in PL6';
            TableRelation = "BET FN Dependency Matrix Tmplt";

            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(109; "Show Line Information"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Show Line Information';
            Description = 'bei Verwendung von vielen Spalten und nicht fixierbarer Spalten kann das Infofeld eingeblendet werden (zeigt Infos der akt. Zeile)';
        }
        field(110; "Export Table No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Export Table No.';
            Description = 'Export';

            trigger OnLookup()
            var
                Object_LT: Record "AllObjWithCaption";
            begin
                Object_LT.Reset();
                Object_LT.SetRange("Object Type", Object_LT."Object Type"::Table);
                if Page.RunModal(Page::"Table Objects", Object_LT) = Action::LookupOK then
                    "Export Table No." := Object_LT."Object ID";
            end;

            trigger OnValidate()
            var
                Object_LT: Record "AllObjWithCaption";
                IndexTableNotFoundErr: Label 'Index Table not found.';
            begin
                if not Object_LT.Get(Object_LT."Object Type"::Table, '', "Export Table No.") then
                    Error(IndexTableNotFoundErr);
            end;
        }
        field(111; "Date Field in Export Table"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Date Field in Export Table';
            Description = 'Export';

            trigger OnLookup()
            var
                Field_LT: Record "Field";
            begin
                Field_LT.Reset();
                Field_LT.SetRange(TableNo, "Export Table No.");
                if Page.RunModal(Page::"BET FN Fields List", Field_LT) = Action::LookupOK then
                    "Date Field in Export Table" := Field_LT."No.";
            end;
        }
        field(112; "PK Field in Export Table"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'PK Field in Export Table';
            Description = 'Export';

            trigger OnLookup()
            var
                Field_LT: Record "Field";
            begin
                Field_LT.Reset();
                Field_LT.SetRange(TableNo, "Export Table No.");
                if Page.RunModal(Page::"BET FN Fields List", Field_LT) = Action::LookupOK then
                    "PK Field in Export Table" := Field_LT."No.";
            end;
        }
        field(113; "Doc. No. Field in Export Table"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Document No. Field in Export Table';
            Description = 'Export';

            trigger OnLookup()
            var
                Field_LT: Record "Field";
            begin
                Field_LT.Reset();
                Field_LT.SetRange(TableNo, "Export Table No.");
                if Page.RunModal(Page::"BET FN Fields List", Field_LT) = Action::LookupOK then
                    "Doc. No. Field in Export Table" := Field_LT."No.";
            end;
        }
        field(114; "Export Season"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Export Season';
            Description = 'Export';
        }
        field(115; "Season Field in Export Table"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Season Field in Export Table';
            Description = 'Export';

            trigger OnLookup()
            var
                Field_LT: Record "Field";
            begin
                Field_LT.Reset();
                Field_LT.SetRange(TableNo, "Export Table No.");
                if Page.RunModal(Page::"BET FN Fields List", Field_LT) = Action::LookupOK then
                    "Season Field in Export Table" := Field_LT."No.";
            end;
        }
        field(119; "Default Layout Template"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Default Layout Template';
            Description = 'Standardlayouvorlage';
            TableRelation = "BET FN Planning Layout Tmplt";
        }
        field(120; "Auto Filter On Level Changing"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Auto Filter On Level Changing';
            Description = 'automatisches Filtern beim Wechsel in untere Ebene/Datumsebene';
        }
        field(121; "Default Calculation Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Default Calculation Type';
            Description = 'Umschaltung zwischen Aufschlags- und Abschlagskalkulation';
            OptionCaption = 'Calculation,Margin';
            OptionMembers = Calculation,Margin;

            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(122; "Show Fixed Column"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Show Fixed Column';
            Description = '';
        }
        field(123; "Auto Create Forecast"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Auto Create Forecast';
            Description = '';
        }
        field(150; "Next Update Fash. Stat. Entr."; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Next Update Fash. Stat. Entr.';
            Description = 'für autom. Update der FSE';
            OptionCaption = 'None,Partially,Complete';
            OptionMembers = "None",Partially,Complete;

            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(156; "Calculation RIT"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Calculation RIT';
            Description = '';
            OptionCaption = 'Sale,Purchase,Quantity';
            OptionMembers = Sale,Purchase,Quantity;

            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(157; "Use Plan. Dim. Assignments"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Use Plan. Dim. Assignments';
            Description = '';
        }
        field(158; "Create Statistic Entries"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Statistic Entries';
            Description = '';
        }
        field(159; "Create Purchase Statistic"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Create Purchase Statistic';
            Description = '';
        }
        field(200; "OTB Level 1"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'OTB Level 1';
            Description = 'für Limitüberwachung in Einkaufsbestellung';
            TableRelation = "BET FN Planning Level";

            trigger OnValidate()
            var
                LevelAlreadyExistsErr: Label 'Level already exists.';
            begin
                if "OTB Level 1" <> '' then
                    if ("OTB Level 1" = "OTB Level 2") or
                       ("OTB Level 1" = "OTB Level 3") or
                       ("OTB Level 1" = "OTB Level 4") then
                        Error(LevelAlreadyExistsErr);
            end;
        }
        field(201; "OTB Level 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'OTB Level 2';
            Description = 'für Limitüberwachung in Einkaufsbestellung';
            TableRelation = "BET FN Planning Level";

            trigger OnValidate()
            var
                LevelAlreadyExistsErr: Label 'Level already exists.';
                LevelMustNotBeEmptyErr: Label 'Level %1 must not be empty.', Comment = '%1';
            begin
                if "OTB Level 1" = '' then
                    Error(LevelMustNotBeEmptyErr, 1);

                if "OTB Level 2" <> '' then
                    if ("OTB Level 2" = "OTB Level 1") or
                       ("OTB Level 2" = "OTB Level 3") or
                       ("OTB Level 2" = "OTB Level 4") then
                        Error(LevelAlreadyExistsErr);
            end;
        }
        field(202; "OTB Level 3"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'OTB Level 3';
            Description = 'für Limitüberwachung in Einkaufsbestellung';
            TableRelation = "BET FN Planning Level";

            trigger OnValidate()
            var
                LevelAlreadyExistsErr: Label 'Level already exists.';
                LevelMustNotBeEmptyErr: Label 'Level %1 must not be empty.', Comment = '%1';
            begin
                if "OTB Level 2" = '' then
                    Error(LevelMustNotBeEmptyErr, 2);

                if "OTB Level 3" <> '' then
                    if ("OTB Level 3" = "OTB Level 1") or
                       ("OTB Level 3" = "OTB Level 2") or
                       ("OTB Level 3" = "OTB Level 4") then
                        Error(LevelAlreadyExistsErr);
            end;
        }
        field(203; "OTB Level 4"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'OTB Level 4';
            Description = 'für Limitüberwachung in Einkaufsbestellung';
            TableRelation = "BET FN Planning Level";

            trigger OnValidate()
            var
                LevelAlreadyExistsErr: Label 'Level already exists.';
                LevelMustNotBeEmptyErr: Label 'Level %1 must not be empty.', Comment = '%1';
            begin
                if "OTB Level 3" = '' then
                    Error(LevelMustNotBeEmptyErr, 3);

                if "OTB Level 4" <> '' then
                    if ("OTB Level 4" = "OTB Level 1") or
                       ("OTB Level 4" = "OTB Level 2") or
                       ("OTB Level 4" = "OTB Level 3") then
                        Error(LevelAlreadyExistsErr);
            end;
        }
        field(301; "Dimension Assignment 1"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Dimension Assignment 1';
            Description = 'bei Verwendung der Zuordnungstabelle';
            TableRelation = "BET FN Planning Level";
        }
        field(302; "Dimension Assignment 2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Dimension Assignment 2';
            Description = 'bei Verwendung der Zuordnungstabelle';
            TableRelation = "BET FN Planning Level";
        }
        field(303; "Dimension Assignment 3"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Dimension Assignment 3';
            Description = 'bei Verwendung der Zuordnungstabelle';
            TableRelation = "BET FN Planning Level";
        }
        field(304; "Dimension Assignment 4"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Dimension Assignment 4';
            Description = 'bei Verwendung der Zuordnungstabelle';
            TableRelation = "BET FN Planning Level";
        }
    }

    keys
    {
        key(Key1; Index)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

