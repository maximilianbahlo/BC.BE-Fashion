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
        }
        field(60; "SQL User"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'User for SQL queries';
            Description = 'BEDAV ASH 140317: für Verwendung von Stored Procedures';
        }
        field(61; "SQL PW"; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Password for SQL queries';
            Description = 'BEDAV ASH 140317: für Verwendung von Stored Procedures';
        }
        field(62; "SQL Server"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'EXEC Server';
            Description = 'BEDAV ASH 140317: für Verwendung von Stored Procedures';
        }
        field(63; "SQL Database"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'EXEC Database';
            Description = 'BEDAV ASH 140317: für Verwendung von Stored Procedures';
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
        }
        field(103; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. Series';
            Description = 'Nummernserie';
            TableRelation = "No. Series";
        }
        field(105; "No Future Seasons"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'No Future Seasons';
            Description = 'BEDAV ASH 140821: Berechnung der IST-Werte im OTB: Saisonware zukünftiger Saisons kann ausgeschlossen werden';
        }
        field(106; "Assume Reference Values"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Assume Reference Values';
            Description = 'Übernahme der VJ-Kalkulationen + DS-Preise in Plan';
        }
        field(107; "Dateformula Outst. Orders"; DateFormula)
        {
            DataClassification = CustomerContent;
            Caption = 'Dateformula Outst. Orders';
            Description = 'BEDAV ASH 140826: für Berechnung der Ist-Orders im Kontrollbeleg werden die x letzten Monate zusammengefaßt';
        }
        field(108; "Default Dependency Template"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Default Dependency Template';
            Description = 'OBSOLETE in PL6';
            TableRelation = "BET FN Dependency Matrix Tmplt";
        }
        field(109; "Show Line Information"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Show Line Information';
            Description = 'BEDAV ASH 160122 : bei Verwendung von vielen Spalten und nicht fixierbarer Spalten kann das Infofeld eingeblendet werden (zeigt Infos der akt. Zeile)';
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
            Description = 'BEDAV LINK 110119: automatisches Filtern beim Wechsel in untere Ebene/Datumsebene';
        }
        field(121; "Default Calculation Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Default Calculation Type';
            Description = 'BEDAV LINK 120326: Umschaltung zwischen Aufschlags- und Abschlagskalkulation';
            OptionCaption = 'Calculation,Margin';
            OptionMembers = Calculation,Margin;
        }
        field(122; "Show Fixed Column"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Show Fixed Column';
            Description = 'BEDAV LINK 120502';
        }
        field(150; "Next Update Fash. Stat. Entr."; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Next Update Fash. Stat. Entr.';
            Description = 'für autom. Update der FSE';
            OptionCaption = 'None,Partially,Complete';
            OptionMembers = "None",Partially,Complete;
        }
        field(156; "Calculation RIT"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Calculation RIT';
            Description = 'BEDAV ASH 131121';
            OptionCaption = 'Sale,Purchase,Quantity';
            OptionMembers = Sale,Purchase,Quantity;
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

