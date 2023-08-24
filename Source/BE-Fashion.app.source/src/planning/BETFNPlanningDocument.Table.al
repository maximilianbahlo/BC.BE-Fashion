/// <summary>
/// [planning]
/// Modules: 
/// </summary>
table 5138642 "BET FN Planning Document"
{
    // beterna USC 13.03.2018 #1075 Erweiterung diverser Codefelder im Rahmen des Upgrades auf NAV2018

    Caption = 'Planning Document';
    DrillDownPageID = "BET FN Planning Documents";
    LookupPageID = "BET FN Planning Documents";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No.';

            trigger OnValidate()
            var
                PlanSetup_LT: Record "BET FN Planning Setup";
                NoSeriesMgmt_LC: Codeunit NoSeriesManagement;
            begin
                if "No." <> xRec."No." then begin
                    PlanSetup_LT.Get();
                    NoSeriesMgmt_LC.TestManual(PlanSetup_LT."No. Series");
                    "No." := '';
                end;
            end;
        }
        field(2; Description; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(3; "Purchaser Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Purchaser Code';
            Description = 'beterna USC 13.03.2018 Code10 => Code20';
            TableRelation = "Salesperson/Purchaser".Code WHERE("BET FN Purchaser Yes No" = CONST(true));
        }
        field(4; "Purchaser Name"; Text[50])
        {

            CalcFormula = Lookup("Salesperson/Purchaser".Name WHERE(Code = FIELD("Purchaser Code")));
            Caption = 'Purchaser Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(6; "Planning Version"; Option)
        {
            DataClassification = CustomerContent;
            OptionMembers = Origin,Forecast;
            OptionCaption = 'Origin,Forecast';
        }
        field(10; "Financial Year"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Planning Period';
            Description = '';
            TableRelation = "BET FN Financial Year";

            trigger OnValidate()
            var
                FinancialYear_LT: Record "BET FN Financial Year";
            begin
                if FinancialYear_LT.Get("Financial Year") then begin
                    if "Start Date" = 0D then
                        Validate("Start Date", FinancialYear_LT."Start Date");
                    if "End Date" = 0D then
                        Validate("End Date", FinancialYear_LT."End Date");
                end;
            end;
        }
        field(11; "Planning Type"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Planning Type';
            Description = '';
            TableRelation = "BET FN Planning Type";

            trigger OnValidate()
            var
                PlanDocLevel_LT: Record "BET FN Planning Document Level";
                PlanType_LT: Record "BET FN Planning Type";
                PlanBuffer_LT: Record "BET FN Planning Doc Lvl Buf";
                PLFunctions_LC: Codeunit "BET FN Planning Functions";
                BETFNPlanningDocumentMgt: Codeunit "BET FN Planning Document Mgt";
            // InsertPlanningPeriodFirstErr: Label 'Please insert planning period first.';
            begin
                if "Planning Document Created" <> 0DT then
                    exit;

                if ("Start Date" = 0D) or ("End Date" = 0D) then
                    //Error(Text001_L);
                    exit;

                if PlanType_LT.Get("Planning Type") then begin
                    Validate("Layout Template", PlanType_LT."Layout Template");

                    PlanDocLevel_LT.Reset();
                    PlanDocLevel_LT.SetRange("Planning Document No.", "No.");
                    PlanDocLevel_LT.SetFilter("Planning Document Level Index", '>%1', 0);
                    if not PlanDocLevel_LT.IsEmpty() then begin
                        PlanDocLevel_LT.DeleteAll();       //### bestehende Ebenen löschen
                        PlanDocLevel_LT.SetRange("Planning Document Level Index", 0);
                        PlanDocLevel_LT.FindFirst();
                        PlanDocLevel_LT."Path End" := true;
                        PlanDocLevel_LT.Modify();
                    end;

                    BETFNPlanningDocumentMgt.CreateStructureTemplate(Rec, "Planning Type", true);   //### Ebenen laut Vorlage neu erstellen

                    //### Startebene übernehmen:
                    if "Starting Level" = '' then
                        case PlanType_LT."Starting Level" of
                            1:
                                Validate("Starting Level", PlanType_LT.Level1);
                            2:
                                Validate("Starting Level", PlanType_LT.Level2);
                            3:
                                Validate("Starting Level", PlanType_LT.Level3);
                            4:
                                Validate("Starting Level", PlanType_LT.Level4);
                            5:
                                Validate("Starting Level", PlanType_LT.Level5);
                        end;
                end else
                    //### beim Löschen des Planungstyps: Ebenen wieder entfernen
                    if (xRec."Planning Type" <> '') and ("Planning Type" = '') then begin
                        PlanDocLevel_LT.Reset();
                        PlanDocLevel_LT.SetRange("Planning Document No.", "No.");
                        PlanDocLevel_LT.SetFilter("Planning Document Level Index", '>%1', 0);
                        if not PlanDocLevel_LT.IsEmpty() then begin
                            PlanDocLevel_LT.DeleteAll();       //### bestehende Ebenen löschen
                            PlanDocLevel_LT.SetRange("Planning Document Level Index", 0);
                            PlanDocLevel_LT.FindFirst();
                            PlanDocLevel_LT."Path End" := true;
                            PlanDocLevel_LT.Modify();
                        end;

                        PlanBuffer_LT.Reset();
                        PlanBuffer_LT.SetRange("Planning Document No.", "No.");
                        PlanBuffer_LT.DeleteAll();

                        Validate("Starting Level", '');
                    end;
            end;
        }
        field(12; "Financial Year Ref. Period"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Financial Year';
            Description = 'BEDAV ASH 130723';
            TableRelation = "BET FN Financial Year";

            trigger OnValidate()
            var
                FinancialYear_LT: Record "BET FN Financial Year";
            begin
                if FinancialYear_LT.Get("Financial Year Ref. Period") then begin
                    if "Start Date Ref. Period" = 0D then
                        Validate("Start Date Ref. Period", FinancialYear_LT."Start Date");
                    if "End Date Ref. Period" = 0D then
                        Validate("End Date Ref. Period", FinancialYear_LT."End Date");
                end;
            end;
        }
        field(21; "User ID"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Changed From User';
        }
        field(22; "Owner ID"; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Created From User';

            trigger OnValidate()
            begin
                SetChanged();
            end;
        }
        field(23; "Last Alteration"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Alteration';
        }
        field(24; "Starting Level"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Starting Level';
            Description = 'Ebene beim Öffnen des Belegs (nicht bei autom. Filterung bei Ebenenwechsel!)';
            TableRelation = "BET FN Planning Document Level"."Index Code" WHERE("Planning Document No." = FIELD("No."));
            ValidateTableRelation = false;

            trigger OnValidate()
            begin
                if "Starting Level" <> '' then
                    "Auto Filter On Level Changing" := false;
            end;
        }
        field(100; "Date Unit"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Date Unit';
            Editable = false;
            InitValue = Month;
            OptionCaption = ' ,Day,Week,Month,Quarter,Year';
            OptionMembers = Day,Week,Month,Quarter,Year;

            trigger OnValidate()
            begin
                if "Date Unit" <> xRec."Date Unit" then begin
                    Validate("Start Date");
                    Validate("End Date");
                    Validate("Start Date Ref. Period");
                    Validate("End Date Ref. Period");
                    "No. of Date-Records" := CountDateRecords("Start Date", "End Date");
                    "No. of Ref.-Records" := CountDateRecords("Start Date Ref. Period", "End Date Ref. Period");
                end;
            end;
        }
        field(101; "Start Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Startdatum';

            trigger OnValidate()
            begin
                //### immer auf Monatsersten setzen:
                if "Planning Document Created" = 0DT then begin
                    if "Start Date" <> 0D then
                        "Start Date" := CalcDate('<-CM>', "Start Date");

                    CheckStartEndDate("Start Date", "End Date");

                    "No. of Date-Records" := CountDateRecords("Start Date", "End Date");
                end;

                Validate("Planning Type", "Planning Type");
            end;
        }
        field(102; "End Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'End Date';

            trigger OnValidate()
            begin
                //### immer auf Monatsletzten setzen:
                if "Planning Document Created" = 0DT then begin
                    if "End Date" <> 0D then
                        "End Date" := CalcDate('<+CM>', "End Date");

                    CheckStartEndDate("Start Date", "End Date");

                    "No. of Date-Records" := CountDateRecords("Start Date", "End Date");
                end;

                Validate("Planning Type", "Planning Type");
            end;
        }
        field(103; "No. of Date-Records"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'No. of Date-Records';
        }
        field(104; "Planning Document Created"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Planning Document Created';
        }
        field(105; Status; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Status';
            OptionCaption = 'Open,Released,Finished';
            OptionMembers = Open,Released,Finished;
        }
        field(106; "Planning Values Exported"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Planning Values Exported';
        }
        field(107; "Start Date Ref. Period"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Start Date Reference Period';

            trigger OnValidate()
            begin
                if ("Planning Document Created" = 0DT) and ("Start Date Ref. Period" <> 0D) then begin
                    //### immer auf Monatsersten setzen:
                    "Start Date Ref. Period" := CalcDate('<-CM>', "Start Date Ref. Period");

                    CheckStartEndDate("Start Date Ref. Period", "End Date Ref. Period");

                    "No. of Ref.-Records" := CountDateRecords("Start Date Ref. Period", "End Date Ref. Period");
                end;
            end;
        }
        field(108; "End Date Ref. Period"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'End Date Reference Period';

            trigger OnValidate()
            begin
                if ("Planning Document Created" = 0DT) and ("End Date Ref. Period" <> 0D) then begin
                    //### immer auf Monatsletzten setzen:
                    "End Date Ref. Period" := CalcDate('<+CM>', "End Date Ref. Period");

                    CheckStartEndDate("Start Date Ref. Period", "End Date Ref. Period");

                    "No. of Ref.-Records" := CountDateRecords("Start Date Ref. Period", "End Date Ref. Period");
                end;
            end;
        }
        field(110; "Last Update Control Doc."; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Update Control Doc.';
            Description = 'Zeitstempel Aktualisierung Kontrollbeleg';

            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(120; "Auto Filter On Level Changing"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Auto Filter On Level Changing';
            Description = 'automatisches Filtern beim Wechsel in untere Ebene/Datumsebene';

            trigger OnValidate()
            begin
                if "Auto Filter On Level Changing" then
                    Clear("Starting Level");
            end;
        }
        field(121; "Calculation Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Calculation Type';
            Description = 'BEDAV LINK 120326: Umschaltung zwischen Aufschlags- und Abschlagskalkulation';
            OptionCaption = 'Calculation,Margin';
            OptionMembers = Calculation,Margin;

            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(122; "Show Date Description"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Show Date Description';
            Description = 'BEDAV ASH 130807: Auswahl, ob normales Datum oder ''Monatsname - Jahr'' angezeigt wird';
        }
        field(200; "Related Planning Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Related Planning Document No.';
            Description = 'zugehörige Planungsbelegnummer (für Verknüpfung von Belegen)';
        }
        field(205; "Copy From Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Copy From Document No.';
            Description = 'Originalnummer des akt. (kopierten) Beleges';
        }
        field(206; "Is Copy"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Is Copy';
        }
        field(210; "Fixed Value"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Fixed Value';
            Description = 'OBSOLET in PL6';
            OptionCaption = 'Sales,Purchase,Inventory';
            OptionMembers = Umsatz,WE,Bestand;

            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(321; "Timestamp Planning Values"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Timestamp Planning Values';
        }
        field(322; "Timestamp Reference Values"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Timestamp Reference Values';
        }
        field(500; "Planning Season"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Planungssaison';

            trigger OnLookup()
            var
                Season_LT: Record "BET FN Season";
            begin
                Season_LT.Reset();
                if Season_LT.Find('-') then begin
                    "Date Unit" := "Date Unit"::Month;
                    if Page.RunModal(Page::"BET FN Season", Season_LT) = Action::LookupOK then
                        if "Planning Document Created" = 0DT then
                            Validate("Planning Season", Season_LT.Code);
                end;
            end;

            trigger OnValidate()
            var
                Season_LT: Record "BET FN Season";
                Season2_LT: Record "BET FN Season";
                SeasonDoesNotExistErr: Label 'Season %1 does not exist.', Comment = '%1';
            begin
                if ("Planning Document Created" = 0DT) and
                   ("Planning Season" <> '') then
                    if Season_LT.Get("Planning Season") then begin
                        //if ("Start Date" = 0D) and ("End Date" = 0D) then begin  //### wenn Start-/Endedatum leer, dann von Saison übernehmen
                        Validate("Start Date", Season_LT."Starting Date");
                        Validate("End Date", Season_LT."End Date");
                        //end;
                        if Season2_LT.Get(Season_LT."Season To Compare") then
                            if "Comparing Season" = '' then
                                Validate("Comparing Season", Season2_LT.Code);
                    end else
                        Error(SeasonDoesNotExistErr, "Planning Season");
            end;
        }
        field(501; "Document Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Document Type';
            Description = 'Planungsbeleg,Kontrollbeleg';
            OptionCaption = 'Planning Document,Control Document';
            OptionMembers = "Planning Document","Control Document";

            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';

            trigger OnValidate()
            var
                Season_LT: Record "BET FN Season";
            begin
                case "Document Type" of
                    "Document Type"::"Planning Document":
                        if Season_LT.Get("Comparing Season") then begin
                            "Start Date Ref. Period" := Season_LT."Starting Date";
                            "End Date Ref. Period" := Season_LT."End Date";
                        end;
                    "Document Type"::"Control Document":
                        begin
                            "Start Date Ref. Period" := "Start Date";
                            "End Date Ref. Period" := "End Date";
                        end;
                end;
            end;
        }
        field(503; "Distribution Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Distribution Type';
            OptionCaption = 'Reference Values,Planning Values,Distribution Template';
            OptionMembers = Vergleichswerte,Planwerte,DistributionTemplate;
        }
        field(504; "Comparing Season"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Reference Season';

            trigger OnLookup()
            var
                Season_LT: Record "BET FN Season";
            begin
                Season_LT.Reset();
                if Season_LT.Find('-') then begin
                    "Date Unit" := "Date Unit"::Month;
                    if Page.RunModal(Page::"BET FN Season", Season_LT) = Action::LookupOK then
                        if "Planning Document Created" = 0DT then
                            Validate("Comparing Season", Season_LT.Code);
                end;
            end;

            trigger OnValidate()
            var
                Season_LT: Record "BET FN Season";
                SeasonDoesNotExistErr: Label 'Season %1 does not exist.', Comment = '%1';
            begin
                if ("Planning Document Created" = 0DT) and
                   ("Comparing Season" <> '') then
                    if Season_LT.Get("Comparing Season") then begin
                        if ("Start Date Ref. Period" = 0D) and ("End Date Ref. Period" = 0D) then begin
                            Validate("Start Date Ref. Period", Season_LT."Starting Date");
                            Validate("End Date Ref. Period", Season_LT."End Date");
                        end;
                    end else
                        Error(SeasonDoesNotExistErr, "Comparing Season");
            end;
        }
        field(505; "Use Global Layout"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Use Global Layout';
        }
        field(506; "No. of Ref.-Records"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'No. of Ref.-Records';
        }
        field(508; "Default Dependency Template"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Default Dependency Template';
            Description = 'OBSOLET in PL6';
            TableRelation = "BET FN Dependency Matrix Tmplt";

            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';

            trigger OnValidate()
            var
                MatrixTemplate_LT: Record "BET FN Dependency Matrix Tmplt";
            begin
                if MatrixTemplate_LT.Get("Default Dependency Template") then begin
                    "Sales Value" := MatrixTemplate_LT."Sales Value";
                    "Cost Value" := MatrixTemplate_LT."Cost Value";
                    Quantity := MatrixTemplate_LT.Quantity;
                    "Sales Price" := MatrixTemplate_LT."Sales Price";
                    "Unit Price" := MatrixTemplate_LT."Unit Price";
                    Margin := MatrixTemplate_LT.Margin;
                    "CiP Sales Value" := MatrixTemplate_LT."CiP Sales Value";
                    "CiP Change in Prices" := MatrixTemplate_LT."CiP Change in Prices";
                    "CiP Sales Value incl. CiP" := MatrixTemplate_LT."CiP Sales Value incl. CiP";
                    "Sales Value (Margin)" := MatrixTemplate_LT."Sales Value (Margin)";
                    "Cost Value (Margin)" := MatrixTemplate_LT."Cost Value (Margin)";
                end;
            end;
        }
        field(509; "Layout Template"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Layout Template';
            TableRelation = "BET FN Planning Layout Tmplt";

            trigger OnValidate()
            var
                LayoutTemplate_LT: Record "BET FN Planning Layout Tmplt";
                RRTemplate_L: RecordRef;
                RRDoc_L: RecordRef;
                FRTemplate_L: FieldRef;
                FRDoc_L: FieldRef;
                i_L: Integer;
            begin
                if LayoutTemplate_LT.Get("Layout Template") then begin
                    RRTemplate_L.GetTable(LayoutTemplate_LT);
                    RRDoc_L.GetTable(Rec);
                    for i_L := 12010 to 15000 do
                        if RRTemplate_L.FieldExist(i_L) and RRDoc_L.FieldExist(i_L) then begin
                            FRTemplate_L := RRTemplate_L.Field(i_L);
                            FRDoc_L := RRDoc_L.Field(i_L);
                            FRDoc_L.Value := FRTemplate_L.Value();
                        end;
                    RRDoc_L.SetTable(Rec);
                end;
            end;
        }
        field(660; "Correct Inventory"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Correct Inventory';
            Description = 'OBSOLET in PL6 (belegabh. Neuberechnung d. Limits bei neg. Beständen)';

            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(1000; "Sales Value"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Value';
            Description = 'OBSOLET in PL6';
            OptionCaption = 'Quantity,Sales Price';
            OptionMembers = Quantity,"Sales Price";

            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(1001; "Cost Value"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Cost Value';
            Description = 'OBSOLET in PL6';
            OptionCaption = 'Quantity,Unit Price';
            OptionMembers = Quantity,"Unit Price";

            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(1002; Quantity; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Quantity';
            Description = 'OBSOLET in PL6';
            OptionCaption = 'Prices,Values';
            OptionMembers = Prices,Values;

            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(1003; "Sales Price"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Price';
            Description = 'OBSOLET in PL6';
            OptionCaption = 'Sales Value,Quantity';
            OptionMembers = "Sales Value",Quantity;

            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(1004; "Unit Price"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Unit Price';
            Description = 'OBSOLET in PL6';
            OptionCaption = 'Cost Value,Quantity';
            OptionMembers = "Cost Value",Quantity;

            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(1005; Margin; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Margin';
            Description = 'OBSOLET in PL6';
            OptionCaption = 'Sales Value,Cost Value';
            OptionMembers = "Sales Value","Cost Value";

            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(1006; "CiP Sales Value"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Value';
            Description = 'OBSOLET in PL6';
            OptionCaption = 'Change in Prices,Sales Value incl. CiP';
            OptionMembers = "Change in Prices","Sales Value incl. CiP";

            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(1007; "CiP Change in Prices"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'CiP Change in Prices Value';
            Description = 'OBSOLET in PL6';
            OptionCaption = 'Sales Value,Sales Value incl. CiP';
            OptionMembers = "Sales Value","Sales Value incl. CiP";

            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(1008; "CiP Sales Value incl. CiP"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Value incl. CiP';
            Description = 'OBSOLET in PL6';
            OptionCaption = 'Sales Value,Change in Prices';
            OptionMembers = "Sales Value","Change in Prices";

            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(1009; "Sales Value (Margin)"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Sales Value (Margin)';
            Description = 'OBSOLET in PL6';
            OptionCaption = 'Cost Value,Margin';
            OptionMembers = "Cost Value",Margin;

            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(1010; "Cost Value (Margin)"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Cost Value (Margin)';
            Description = 'OBSOLET in PL6';
            OptionCaption = 'Sales Value,Margin';
            OptionMembers = "Sales Value",Margin;

            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12010; "Plan Sales Amount"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Amount';
            Description = 'Planwerte Layout';

            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12011; "Plan Sal. Am. Difference %"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sal. Am. Difference %';
            Description = 'Planwerte Layout';

            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12012; "Plan Sal. Am. incl. Discount"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sal. Am. incl. Discount';
            Description = 'Planwerte Layout';

            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12013; "Plan Sales Percentage"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Percentage';
            Description = 'Planwerte, BEDAV ASH 160107';

            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12020; "Plan Sales Discount"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Discount';
            Description = 'Planwerte Layout';

            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12021; "Plan Sales Discount %"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Discount %';
            Description = 'Planwerte Layout';

            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12030; "Plan Sales Init. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Init. Inv.';
            Description = 'Planwerte Layout';

            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12031; "Plan Sales Closing Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Closing Inv.';
            Description = 'Planwerte Layout';

            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12032; "Plan Sales Inv. Change"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Inv. Change';
            Description = 'Planwerte Layout';

            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12040; "Plan Gross Sales Pr. Reduction"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Gross Sales Pr. Reduction';
            Description = 'Planwerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12041; "Plan Gross Sales Pr. Red. %"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Gross Sales Pr. Red. %';
            Description = 'Planwerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12050; "Plan Sales Am. Purchase"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Am. Purchase';
            Description = 'Planwerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12060; "Plan Sales Avg. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Sales Avg. Inv.';
            Description = 'Planwerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12110; "Plan Qty. Sale"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Qty. Sale';
            Description = 'Planwerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12111; "Plan Qty. Sale Diff. %"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Qty. Sale Diff. %';
            Description = 'Planwerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12130; "Plan Qty. Init. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Qty. Init. Inv.';
            Description = 'Planwerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12131; "Plan Qty. Closing Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Qty. Closing Inv.';
            Description = 'Planwerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12132; "Plan Qty. Inv. Change"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Qty. Inv. Change';
            Description = 'Planwerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12133; "Plan Qty. Closing Inv. %"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Qty. Closing Inv. %';
            Description = 'Planwerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12150; "Plan Qty. Purchase"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Qty. Purchase';
            Description = 'Planwerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12160; "Plan Qty. Avg. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Qty. Avg. Inv.';
            Description = 'Planwerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12210; "Plan Cost of Sales"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Cost of Sales';
            Description = 'Planwerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12211; "Plan Cost of Sales %"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Cost of Sales %';
            Description = 'Planwerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12230; "Plan Cost Init. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Cost Init. Inv.';
            Description = 'Planwerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12231; "Plan Cost Closing Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Cost Closing Inv.';
            Description = 'Planwerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12232; "Plan Cost Inv. Change"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Cost Inv. Change';
            Description = 'Planwerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12250; "Plan Cost Am. Purchase"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Cost Val. Purchase';
            Description = 'Planwerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12251; "Plan Cost Am. Purch. 1-5"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Cost Am. Purch. 1-5';
            Description = 'Planwerte Layout - 5 separate Spalten für Limitaufteilung';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12260; "Plan Cost Avg. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Cost Avg. Inv.';
            Description = 'Planwerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12310; "Plan S.Price Sales"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan S.Price Sales';
            Description = 'Planwerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12320; "Plan S.Price incl. Discount"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan S.Price incl. Discount';
            Description = 'Planwerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12330; "Plan S.Price Purchase"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan S.Price Purchase';
            Description = 'Planwerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12340; "Plan S.Price Init. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan S.Price Init. Inv.';
            Description = 'Planwerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12350; "Plan S.Price Closing Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan S.Price Closing Inv.';
            Description = 'Planwerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12410; "Plan P.Price Sales"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan P.Price Sales';
            Description = 'Planwerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12430; "Plan P.Price Purchase"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan P.Price Purchase';
            Description = 'Planwerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12440; "Plan P.Price Init. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan P.Price Init. Inv.';
            Description = 'Planwerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12450; "Plan P.Price Closing Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan P.Price Closing Inv.';
            Description = 'Planwerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12510; "Plan Inv. Turnover"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Inv. Turnover';
            Description = 'Planwerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12520; "Plan Calc. Sales %"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Calc. Sales %';
            Description = 'Planwerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12530; "Plan Calc. Sales incl. Disc. %"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Calc. Sales incl. Disc. %';
            Description = 'Planwerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12540; "Plan Calc. Purchase %"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Calc. Purchase %';
            Description = 'Planwerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12550; "Plan Calc. Init. Inv. %"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Calc. Init. Inv. %';
            Description = 'Planwerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(12560; "Plan Calc. Closing Inv. %"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Calc. Closing Inv. %';
            Description = 'Planwerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13010; "Ref. Sales Amount"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Sales Amount';
            Description = 'Vergleichswerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13012; "Ref. Sal. Am. incl. Discount"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Sal. Am. incl. Discount';
            Description = 'Vergleichswerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13013; "Ref. Sales Percentage"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Sales Percentage';
            Description = 'Vergleichswerte, BEDAV ASH 160107';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13020; "Ref. Sal. Am. Discount"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Sal. Am. Discount';
            Description = 'Vergleichswerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13021; "Ref. Sal. Am. Discount %"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Sal. Am. Discount %';
            Description = 'Vergleichswerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13030; "Ref. Sales Init. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Sales Init. Inv.';
            Description = 'Vergleichswerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13031; "Ref. Sales Closing Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Sales Closing Inv.';
            Description = 'Vergleichswerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13032; "Ref. Sales Inv. Change"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Sales Inv. Change';
            Description = 'Vergleichswerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13040; "Ref. Gross Sales Pr. Reduction"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Gross Sales Pr. Reduction';
            Description = 'Vergleichswerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13041; "Ref. Gross Sales Pr. Red. %"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Gross Sales Pr. Red. %';
            Description = 'Vergleichswerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13050; "Ref. Sales Am. Purchase"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Sales Am. Purchase';
            Description = 'Vergleichswerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13060; "Ref. Sales Avg. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Sales Avg. Inv.';
            Description = 'Vergleichswerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13110; "Ref. Qty. Sale"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Qty. Sale';
            Description = 'Vergleichswerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13130; "Ref. Qty. Init. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Qty. Init. Inv.';
            Description = 'Vergleichswerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13131; "Ref. Qty. Closing Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Qty. Closing Inv.';
            Description = 'Vergleichswerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13132; "Ref. Qty. Inv. Change"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Qty. Inv. Change';
            Description = 'Vergleichswerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13133; "Ref. Qty. Closing Inv. %"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Qty. Closing Inv. %';
            Description = 'Vergleichswerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13150; "Ref. Qty. Purchase"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Qty. Purchase';
            Description = 'Vergleichswerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13160; "Ref. Qty. Avg. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Qty. Avg. Inv.';
            Description = 'Vergleichswerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13210; "Ref. Cost of Sales"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Cost of Sales';
            Description = 'Vergleichswerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13230; "Ref. Cost Init. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Cost Init. Inv.';
            Description = 'Vergleichswerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13231; "Ref. Cost Closing Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Cost Closing Inv.';
            Description = 'Vergleichswerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13232; "Ref. Cost Inv. Change"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Cost Inv. Change';
            Description = 'Vergleichswerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13250; "Ref. Cost Am. Purchase"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Cost Val. Purchase';
            Description = 'Vergleichswerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13260; "Ref. Cost Avg. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Cost Avg. Inv.';
            Description = 'Vergleichswerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13310; "Ref. S.Price Sales"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. S.Price Sales';
            Description = 'Vergleichswerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13320; "Ref. S.Price incl. Discount"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. S.Price incl. Discount';
            Description = 'Vergleichswerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13330; "Ref. S.Price Purchase"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. S.Price Purchase';
            Description = 'Vergleichswerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13340; "Ref. S.Price Init. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. S.Price Init. Inv.';
            Description = 'Vergleichswerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13350; "Ref. S.Price Closing Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. S.Price Closing Inv.';
            Description = 'Vergleichswerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13410; "Ref. P.Price Sales"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. P.Price Sales';
            Description = 'Vergleichswerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13430; "Ref. P.Price Purchase"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. P.Price Purchase';
            Description = 'Vergleichswerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13440; "Ref. P.Price Init. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. P.Price Init. Inv.';
            Description = 'Vergleichswerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13450; "Ref. P.Price Closing Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. P.Price Closing Inv.';
            Description = 'Vergleichswerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13510; "Ref. Inv. Turnover"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Inv. Turnover';
            Description = 'Vergleichswerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13520; "Ref. Calc. Sales %"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Calc. Sales %';
            Description = 'Vergleichswerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13530; "Ref. Calc. Sales incl. Disc. %"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Calc. Sales incl. Disc. %';
            Description = 'Vergleichswerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13540; "Ref. Calc. Purchase %"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Calc. Purchase %';
            Description = 'Vergleichswerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13550; "Ref. Calc. Init. Inv. %"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Calc. Init. Inv. %';
            Description = 'Vergleichswerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13560; "Ref. Calc. Closing Inv. %"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Ref. Calc. Closing Inv. %';
            Description = 'Vergleichswerte Layout';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13900; "Actual Sales Amount"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Sales Amount';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13901; "Actual Sal. Am. Discount"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Sal. Am. Discount';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13902; "Actual Sales Init. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Sales Init. Inv.';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13903; "Actual Sales Closing Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Sales Closing Inv.';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13904; "Actual Gross Sales Pr. Red."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Gross Sales Pr. Red.';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13905; "Actual Sales Am. Purchase"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Sales Am. Purchase';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13906; "Actual Qty. Sale"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Qty. Sale';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13907; "Actual Qty. Init. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Qty. Init. Inv.';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13908; "Actual Qty. Closing Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Qty. Closing Inv.';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13909; "Actual Qty. Purchase"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Qty. Purchase';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13910; "Actual Cost of Sales"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Cost of Sales';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13911; "Actual Cost Init. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Cost Init. Inv.';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13912; "Actual Cost Closing Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Cost Closing Inv.';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13913; "Actual Cost Am. Purchase"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Cost Am. Purchase';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(13914; "Actual Sales Amount Net."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Actual Sales Amount';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(14000; "Free Purchase Limit"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Free Purchase Limit';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(14001; "Purch. Order Outst. Qty."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Purch. Order Outst. Qty.';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(14002; "Purch. Order Outst. Amt."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Purch. Order Outst. Amt.';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(14003; "Purch. Order Outst. Amt. Net."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Purch. Order Outst. Amt. Net.';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(14200; "Plan Target Sales Amount"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Sales Amount';
            Description = 'Ursprungswert aus Planungsbeleg (Kontrollbeleg)';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(14201; "Plan Target Discount"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Discount';
            Description = 'Ursprungswert aus Planungsbeleg (Kontrollbeleg)';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(14202; "Plan Target Sales Init. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Sales Init. Inv.';
            Description = 'Ursprungswert aus Planungsbeleg (Kontrollbeleg)';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(14203; "Plan Target Sales Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Sales Inv.';
            Description = 'Ursprungswert aus Planungsbeleg (Kontrollbeleg)';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(14204; "Plan Target G.S.P. Reduction"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target G.S.P. Reduction';
            Description = 'Ursprungswert aus Planungsbeleg (Kontrollbeleg)';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(14205; "Plan Target Sal. Am. Purch."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Sal. Am. Purch.';
            Description = 'Ursprungswert aus Planungsbeleg (Kontrollbeleg)';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(14210; "Plan Target Qty. Sale"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Qty. Turnover';
            Description = 'Ursprungswert aus Planungsbeleg (Kontrollbeleg)';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(14211; "Plan Target Qty. Init. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Qty. Init. Inv.';
            Description = 'Ursprungswert aus Planungsbeleg (Kontrollbeleg)';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(14212; "Plan Target Qty. Closing Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Qty. Closing Inv.';
            Description = 'Ursprungswert aus Planungsbeleg (Kontrollbeleg)';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(14213; "Plan Target Qty. Purchase"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Qty. Purchase';
            Description = 'Ursprungswert aus Planungsbeleg (Kontrollbeleg)';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(14220; "Plan Target Cost of Sales"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Cost of Sales';
            Description = 'Ursprungswert aus Planungsbeleg (Kontrollbeleg)';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(14221; "Plan Target Cost Init. Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Cost Init. Inv.';
            Description = 'Ursprungswert aus Planungsbeleg (Kontrollbeleg)';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(14222; "Plan Target Cost Inv."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Cost Inv.';
            Description = 'Ursprungswert aus Planungsbeleg (Kontrollbeleg)';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
        field(14223; "Plan Target Cost Am. Purch."; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Plan Target Cost Val. Purch.';
            Description = 'Ursprungswert aus Planungsbeleg (Kontrollbeleg)';
            ObsoleteState = Pending;
            ObsoleteTag = '22.3';
            ObsoleteReason = '#19247 Pending removal - field will be removed in future updates';
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        PlanDocLevel_LT: Record "BET FN Planning Document Level";
        PlanView_LT: Record "BET FN Planning View";
        PlanCube_LT: Record "BET FN Planning Value Cube";
        RefCube_LT: Record "BET FN Reference Value Cube";
        LevelBuffer_LT: Record "BET FN Planning Doc Lvl Buf";
        PlanDocDateRef_LT: Record "BET FN Planning Document D Ref";
        PlanningEntry_LT: Record "BET FN Planning Entry (DWH)";
        total_L: Integer;
        i_L: Integer;
        Window_L: Dialog;
        DeletePlanningDocumentLbl: Label 'Delete Planning Document %2\@1@@@@@@@@@@@@@@@@@@@@@', Comment = '%2';
    begin
        total_L := 7;
        i_L := 1;
        Window_L.Open(DeletePlanningDocumentLbl, "No.");

        PlanDocLevel_LT.Reset();
        PlanDocLevel_LT.SetRange("Planning Document No.", "No.");
        PlanDocLevel_LT.DeleteAll();
        Window_L.Update(1, Round(i_L / total_L * 9999, 1));
        i_L += 1;

        PlanView_LT.Reset();
        PlanView_LT.SetCurrentKey("Planning Document No.");
        PlanView_LT.SetRange("Planning Document No.", "No.");
        PlanView_LT.DeleteAll();
        Window_L.Update(1, Round(i_L / total_L * 9999, 1));
        i_L += 1;

        LevelBuffer_LT.Reset();
        LevelBuffer_LT.SetRange("Planning Document No.", "No.");
        LevelBuffer_LT.DeleteAll();
        Window_L.Update(1, Round(i_L / total_L * 9999, 1));
        i_L += 1;

        PlanCube_LT.Reset();
        PlanCube_LT.SetCurrentKey("Planning Document No.");
        PlanCube_LT.SetRange("Planning Document No.", "No.");
        PlanCube_LT.DeleteAll();
        Window_L.Update(1, Round(i_L / total_L * 9999, 1));
        i_L += 1;

        PlanDocDateRef_LT.Reset();
        PlanDocDateRef_LT.SetRange("Planning Document No.", "No.");
        PlanDocDateRef_LT.DeleteAll();
        Window_L.Update(1, Round(i_L / total_L * 9999, 1));
        i_L += 1;

        RefCube_LT.Reset();
        RefCube_LT.SetCurrentKey("Planning Document No.");
        RefCube_LT.SetRange("Planning Document No.", "No.");
        RefCube_LT.DeleteAll();
        Window_L.Update(1, Round(i_L / total_L * 9999, 1));
        i_L += 1;

        PlanningEntry_LT.Reset();
        PlanningEntry_LT.SetRange("Planning Document No.", "No.");
        PlanningEntry_LT.DeleteAll();

        Window_L.Close();
    end;

    trigger OnInsert()
    var
        PlanSetup_LT: Record "BET FN Planning Setup";
        PlanStat_LT: Record "BET FN Planning Statistic";
        PlanDocLevel_LT: Record "BET FN Planning Document Level";
        NoSeriesMgt_LC: Codeunit NoSeriesManagement;
    begin
        //### Nummer aus Nummernserie vergeben
        PlanSetup_LT.FindFirst();
        PlanSetup_LT.TestField("No. Series");
        "No." := NoSeriesMgt_LC.GetNextNo(PlanSetup_LT."No. Series", 0D, true);
        "Use Global Layout" := true;
        "Layout Template" := PlanSetup_LT."Default Layout Template";
        "Owner ID" := UserId();

        //### Gesamtebene einfügen
        PlanDocLevel_LT.Init();
        PlanDocLevel_LT."Planning Document No." := "No.";
        PlanDocLevel_LT."Planning Document Level Index" := 0;
        PlanDocLevel_LT."Index Code" := 'GESAMT';
        PlanDocLevel_LT."Index Description" := 'Gesamt';
        PlanDocLevel_LT."Index Table No." := 0;
        PlanDocLevel_LT."Path End" := true;
        PlanDocLevel_LT."No. of Source-Records" := 0;
        PlanDocLevel_LT."No. of Records" := 1;

        PlanDocLevel_LT."Activate Date Level" := true;
        PlanDocLevel_LT."Timestamp Planning Values" := CreateDateTime(WorkDate(), Time());
        PlanDocLevel_LT."Timestamp Reference Values" := CreateDateTime(WorkDate(), Time());
        PlanDocLevel_LT.Insert();
        if not PlanStat_LT.FindFirst() then begin
            PlanStat_LT.Init();
            PlanStat_LT.Insert();
        end;

        CopyLayoutFromTemplate(PlanDocLevel_LT, "Layout Template");

        "Auto Filter On Level Changing" := PlanSetup_LT."Auto Filter On Level Changing";    //### autom. Filterung bei Ebenenwechsel
    end;

    procedure CountDateRecords(StartDate_P: Date; EndDate_P: Date): Integer
    var
        Date_LT: Record Date;
    begin
        Date_LT.Reset();
        Date_LT.SetRange("Period Type", "Date Unit");
        Date_LT.SetRange("Period Start", StartDate_P, EndDate_P);
        if (StartDate_P = 0D) or (EndDate_P = 0D) then
            exit(0)
        else
            exit(Date_LT.Count());
    end;

    procedure AssistEdit(OldDoc_PT: Record "BET FN Planning Document"): Boolean
    var
        PlanDoc_LT: Record "BET FN Planning Document";
        PlanSetup_LT: Record "BET FN Planning Setup";
        NoSeries_LT: Record "No. Series";
        NoSeriesMgt_LC: Codeunit NoSeriesManagement;
        NoSeriesDoesNotExistErr: Label 'No. series %1 does not exist.', Comment = '%1';
    begin
        PlanDoc_LT := Rec;
        PlanSetup_LT.Get();
        PlanSetup_LT.TestField("No. Series");

        if not NoSeries_LT.Get(PlanSetup_LT."No. Series") then
            Error(NoSeriesDoesNotExistErr, PlanSetup_LT."No. Series");

        if NoSeriesMgt_LC.SelectSeries(PlanSetup_LT."No. Series", OldDoc_PT."No.", PlanDoc_LT."No.")
        then begin
            PlanSetup_LT.Get();
            PlanSetup_LT.TestField("No. Series");
            NoSeriesMgt_LC.SetSeries(PlanDoc_LT."No.");
            Rec := PlanDoc_LT;
            exit(true);
        end;

    end;

    procedure GetIndexField(PlanDocNo_P: Code[20]; IndexCode_P: Code[20]): Integer
    var
        PlanDocLevel_LT: Record "BET FN Planning Document Level";
    begin
        PlanDocLevel_LT.Reset();
        PlanDocLevel_LT.SetRange("Planning Document No.", PlanDocNo_P);
        PlanDocLevel_LT.SetRange("Index Code", IndexCode_P);
        if PlanDocLevel_LT.FindFirst() then begin
            if PlanDocLevel_LT."Index Code 1" = IndexCode_P then
                exit(1);
            if PlanDocLevel_LT."Index Code 2" = IndexCode_P then
                exit(2);
            if PlanDocLevel_LT."Index Code 3" = IndexCode_P then
                exit(3);
            if PlanDocLevel_LT."Index Code 4" = IndexCode_P then
                exit(4);
            if PlanDocLevel_LT."Index Code 5" = IndexCode_P then
                exit(5);
            if PlanDocLevel_LT."Index Code 6" = IndexCode_P then
                exit(6);
        end;
    end;

    [Obsolete('Pending removal', '22.3')]
    procedure QuantityAndSalesValueFixed(): Boolean
    begin
        // exit((Margin = Margin::"Cost Value") and
        //       ("Cost Value" = "Cost Value"::"Unit Price") and
        //       ("Unit Price" = "Unit Price"::"Cost Value") and
        //       ("Cost Value (Margin)" = "Cost Value (Margin)"::Margin)
        //     );
        exit(false);
    end;

    [Obsolete('Pending removal', '22.3')]
    procedure QuantityAndSalesValueCostFixed(): Boolean
    begin
        // exit((Margin = Margin::"Sales Value") and
        //       ("Sales Value" = "Sales Value"::"Sales Price") and
        //       ("Sales Price" = "Sales Price"::"Sales Value") and
        //       ("Sales Value (Margin)" = "Sales Value (Margin)"::Margin)
        //     );
        exit(false);
    end;

    [Obsolete('Pending removal', '22.3')]
    procedure QuantityAndMarginFixed(): Boolean
    begin
        // exit(("Sales Value" = "Sales Value"::"Sales Price") and
        //       ("Cost Value" = "Cost Value"::"Unit Price") and
        //       ("Unit Price" = "Unit Price"::"Cost Value") and
        //       ("Sales Price" = "Sales Price"::"Sales Value") and
        //       ("Cost Value (Margin)" = "Cost Value (Margin)"::"Sales Value") and
        //       ("Sales Value (Margin)" = "Sales Value (Margin)"::"Cost Value")
        //     );
        exit(false);
    end;

    [Obsolete('Pending removal', '22.3')]
    procedure PricesFixed(): Boolean
    begin
        // exit(("Sales Value (Margin)" = "Sales Value (Margin)"::"Cost Value") and
        //       ("Cost Value (Margin)" = "Cost Value (Margin)"::"Sales Value") and
        //       (Quantity = Quantity::Values) and
        //       ("Cost Value" = "Cost Value"::Quantity) and
        //       ("Sales Value" = "Sales Value"::Quantity)
        //     );
        exit(false);
    end;

    [Obsolete('Pending removal', '22.3')]
    procedure ValuesFixed(): Boolean
    begin
        // exit((Quantity = Quantity::Prices) and
        //       ("Sales Price" = "Sales Price"::Quantity) and
        //       ("Unit Price" = "Unit Price"::Quantity)
        //     );
        exit(false);
    end;

    procedure SetChanged()
    begin
        "User ID" := UserId();
        "Last Alteration" := CurrentDateTime();
    end;

    [Obsolete('Pending removal', '22.3')]
    procedure CopyLayoutFromTemplate(var PlanDocLevel_RT: Record "BET FN Planning Document Level"; Layout_P: Code[20])
    var
        LayoutTemplate_LT: Record "BET FN Planning Layout Tmplt";
        RRLayout_L: RecordRef;
        RRLevel_L: RecordRef;
        FRLayout_L: FieldRef;
        FRLevel_L: FieldRef;
        i_L: Integer;
    begin
        // if LayoutTemplate_LT.Get(Layout_P) then begin
        //     RRLayout_L.GetTable(LayoutTemplate_LT);
        //     RRLevel_L.GetTable(PlanDocLevel_RT);

        //     for i_L := 12000 to 15000 do
        //         if RRLayout_L.FieldExist(i_L) and
        //            RRLevel_L.FieldExist(i_L) then begin
        //             FRLayout_L := RRLayout_L.Field(i_L);
        //             FRLevel_L := RRLevel_L.Field(i_L);
        //             FRLevel_L.Value(FRLayout_L.Value());
        //         end;
        //     RRLevel_L.Modify();
        // end;
    end;

    procedure CheckStartEndDate(StartDate_P: Date; EndDate_P: Date)
    var
        EndDateMustBeLaterThanStartDateErr: Label 'End Date must be later than Start Date.';
    begin
        if (StartDate_P <> 0D) and (EndDate_P <> 0D) and (EndDate_P < StartDate_P) then
            Error(EndDateMustBeLaterThanStartDateErr);
    end;
}

