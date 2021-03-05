/// <summary>
/// [admeas]
/// Modules: 
/// </summary>
table 5138692 "BET FN Admeas Prod Dvlpmt"
{
    // beterna FD 21.06.17  - #859 Umstellung Primärschlüssel
    // beterna FD 22.06.17  - #859 Neue Erfassung
    //                      - TransferTemplate aus Maßtabellenzeile, da ggf. abweichende Maßtabelle von Template (manuelle Änderungen)
    //                      - Freigabe nur bei vollständig beendeten Erfassungen
    //                      - SetTemplateColumn auf Erfassungen geändert, sodass mehrere Messungen z.B. für Vorproduktionsmuster möglich
    // beterna FD 26.06.17  - Übertragung nur der abgeschlossenen Erfassungen
    // beterna FD 25.07.17  - Toleranz aus Vorlage übertragen
    //                      - Deaktivierung Prüfung auf Spaltenüberschriftenvorlage
    // beterna FD 21.08.17  - Prüfung beim Holen des Templates
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 11 No. Series

    Caption = 'Admeas. Prod. Development';
    DrillDownPageID = "BET FN Admeas Prod Dvlpmt Lt";
    LookupPageID = "BET FN Admeas Prod Dvlpmt Lt";

    fields
    {
        field(1; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;

            trigger OnValidate()
            var
                Item_LT: Record Item;
            begin
                if Item_LT.Get("Item No.") then
                    Description := Item_LT.Description;
            end;
        }
        field(2; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));
        }
        field(3; Description; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(4; "Template Name"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Template Name';
            Editable = false;
            TableRelation = "BET FN Admeasurement Template"."Template Name" WHERE("Gradin Size Run" = FIELD("Size Run"));

            trigger OnValidate()
            begin
                TransferTemplate(Rec);
            end;
        }
        field(5; "Template Description"; Text[100])
        {

            CalcFormula = Lookup("BET FN Admeasurement Template".Description WHERE("Template Name" = FIELD("Template Name")));
            Caption = 'Template Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(6; "Gradin Size Run"; Code[10])
        {

            CalcFormula = Lookup("BET FN Admeasurement Template"."Gradin Size Run" WHERE("Template Name" = FIELD("Template Name")));
            Caption = 'Gradin Size Run';
            Editable = false;
            FieldClass = FlowField;
            TableRelation = "BET FN Size Runs Total";
        }
        field(7; "Gradin Reference Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Gradin Reference Size';
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("Gradin Size Run"));

            trigger OnValidate()
            begin
                // beterna FD 21.06.17...
                TestField("Gradin Reference Size");
                UpdateOverwatch(Rec);
                // ...beterna FD 21.06.17
            end;
        }
        field(8; "Template Column Header"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Template Column Header';
            Editable = false;
            TableRelation = "BET FN Admeasurement Col Tmplt".Code;

            trigger OnValidate()
            begin
                SetTemplateColumn(Rec);
            end;
        }
        field(9; Status; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Status';
            Editable = false;
            OptionCaption = 'Open,Released';
            OptionMembers = Open,Released;
        }
        field(10; "No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No.';
            Description = 'beterna FD 21.06.17';

            trigger OnValidate()
            begin
                // beterna FD 21.06.17...
                if "No." <> xRec."No." then begin
                    NoSeriesMgt_GC.TestManual(GetNoSeriesCode());
                    "No. Series" := '';
                end;
                // ...beterna FD 21.06.17
            end;
        }
        field(11; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. Series';
            Description = 'beterna FD 21.06.17, beterna CLI 15.08.19 #1334 Code10 > Code20';
            TableRelation = "No. Series";
        }
        field(12; "Admeasurement Scale No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Admeasurement Scale No.';
            Description = 'beterna FD 21.06.17';
            TableRelation = "BET FN Admeasurement Scale"."No." WHERE("Item No." = FIELD("Item No."),
                                                               "Size Run" = FIELD("Size Run"));

            trigger OnValidate()
            var
                AdmScale_LT: Record "BET FN Admeasurement Scale";
                AdmTempl_LT: Record "BET FN Admeasurement Template";
                // AdmTemplColumnHead_LT: Record "Admeas. Column Template";
                AlreadyLinkedErr: Label '%1 %2 ist bereits mit %3 verknüpft.\Bitte legen Sie eine neue %4 an.', Comment = '%1: TableCaption(), %2: "No.", %3: xRec."Admeasurement Scale No.", %4: TableCaption()';
            begin
                // beterna FD 21.06.17...
                if ("Admeasurement Scale No." <> xRec."Admeasurement Scale No.") and
                   (xRec."Admeasurement Scale No." <> '')
                then
                    Error(AlreadyLinkedErr, TableCaption(), "No.", xRec."Admeasurement Scale No.", TableCaption());

                AdmScale_LT.Get("Admeasurement Scale No.");
                AdmScale_LT.TestField("Template Name");
                AdmTempl_LT.Get(AdmScale_LT."Template Name");
                //AdmTempl_LT.TestField(AdmTempl_LT."Template Column Header");  // beterna FD 25.07.17
                //AdmTemplColumnHead_LT.Get(AdmTempl_LT."Template Column Header");  // beterna FD 25.07.17
                "Gradin Reference Size" := AdmTempl_LT."Gradin Reference Size";
                Validate("Template Column Header", AdmTempl_LT."Template Column Header");
                Validate("Template Name", AdmScale_LT."Template Name");
                // ...beterna FD 21.06.17
            end;
        }
        field(13; "Last Date/Time Modified"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Last Date/Time Modified';
            Description = 'beterna FD 21.06.17';
        }
        field(14; "Last Modified by User"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Last Modified by User';
            Description = 'beterna FD 21.06.17';
        }
        field(15; "Creation Date/Time"; DateTime)
        {
            DataClassification = CustomerContent;
            Caption = 'Creation Date/Time';
            Description = 'beterna FD 21.06.17';
        }
        field(16; "Created by User"; Code[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Created by User';
            Description = 'beterna FD 21.06.17';
        }
        field(17; "No. of Recordings"; Integer)
        {

            CalcFormula = Count("BET FN Admeas Prod Rcdg Hdr" WHERE("Admeas. Prod. Dev. Doc. No." = FIELD("No.")));
            Caption = 'No. of Recordings';
            Description = 'beterna FD 22.06.17';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
        key(Key2; "Item No.", "Size Run")
        {
            MaintainSIFTIndex = false;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        AdmScaleProdDevLine_LT: Record "BET FN Admeas Prod Dvlpmt Ln";
        AdmScaleProdText_LT: Record "BET FN Admeas Prod Dvlpmt Txt";
        AdmScaleProdRecHeader_LT: Record "BET FN Admeas Prod Rcdg Hdr";
    begin
        AdmScaleProdDevLine_LT.Reset();
        AdmScaleProdDevLine_LT.SetRange("Document No.", "No.");  // beterna FD 21.06.17
        if not AdmScaleProdDevLine_LT.IsEmpty() then  // beterna FD 21.06.17
            AdmScaleProdDevLine_LT.DeleteAll();

        AdmScaleProdText_LT.Reset();
        AdmScaleProdText_LT.SetRange("Document No.", "No.");  // beterna FD 21.06.17
        if not AdmScaleProdText_LT.IsEmpty() then  // beterna FD 21.06.17
            AdmScaleProdText_LT.DeleteAll();

        // beterna FD 21.06.17...
        AdmScaleProdRecHeader_LT.Reset();
        AdmScaleProdRecHeader_LT.SetRange("Admeas. Prod. Dev. Doc. No.", "No.");
        if not AdmScaleProdRecHeader_LT.IsEmpty() then
            AdmScaleProdRecHeader_LT.DeleteAll(true);
        // ...beterna FD 21.06.17
    end;

    trigger OnInsert()
    begin
        // beterna FD 21.06.17...
        if "No." = '' then
            NoSeriesMgt_GC.InitSeries(GetNoSeriesCode(), xRec."No. Series", 0D, "No.", "No. Series");

        "Creation Date/Time" := CurrentDateTime();
        "Created by User" := CopyStr(UserId(), 1, 50);
        // ...beterna FD 21.06.17
    end;

    trigger OnModify()
    begin
        // beterna FD 21.06.17...
        "Last Date/Time Modified" := CurrentDateTime();
        "Last Modified by User" := CopyStr(UserId(), 1, 50);
        // ...beterna FD 21.06.17
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

    var
        PDMSetup_GT: Record "BET FN PDM Setup";
        NoSeriesMgt_GC: Codeunit NoSeriesManagement;

    [Scope('OnPrem')]
    procedure AssistEdit(): Boolean
    begin
        // beterna FD 21.06.17
        if NoSeriesMgt_GC.SelectSeries(GetNoSeriesCode(), xRec."No. Series", "No. Series") then begin
            NoSeriesMgt_GC.SetSeries("No.");
            exit(true);
        end;
    end;

    [Scope('OnPrem')]
    procedure TestNoSeries()
    begin
        // beterna FD 21.06.17
        PDMSetup_GT.Get();
        PDMSetup_GT.TestField("Prod. Admeasurement Scale Nos.");
    end;

    [Scope('OnPrem')]
    procedure GetNoSeriesCode(): Code[20]
    begin
        // beterna FD 21.06.17
        TestNoSeries();
        exit(PDMSetup_GT."Prod. Admeasurement Scale Nos.");
    end;

    [Scope('OnPrem')]
    procedure CreateAdmeasurement(Item_LP: Record Item)
    var
        AdmeasProdDev_LT: Record "BET FN Admeas Prod Dvlpmt";
        AdmScale_LT: Record "BET FN Admeasurement Scale";
        AdmTempl_LT: Record "BET FN Admeasurement Template";
        SizeRunsAssi_LT: Record "BET FN Size Runs Assigned";
    // AdmTemplColumnHead_LT: Record "Admeas. Column Template";
    begin
        Item_LP.TestField("No.");
        SizeRunsAssi_LT.Reset();
        SizeRunsAssi_LT.SetRange("Item No.", Item_LP."No.");
        if SizeRunsAssi_LT.Find('-') then
            repeat
                AdmeasProdDev_LT.Reset();
                AdmeasProdDev_LT.SetCurrentKey("Item No.", "Size Run");
                AdmeasProdDev_LT.SetRange("Item No.", SizeRunsAssi_LT."Item No.");
                AdmeasProdDev_LT.SetRange("Size Run", SizeRunsAssi_LT."Size Run");
                if not AdmeasProdDev_LT.FindSet(true, false) then begin  // beterna FD 21.06.17
                    AdmeasProdDev_LT.Reset();
                    AdmeasProdDev_LT.Init();  // beterna FD 21.08.17
                    AdmeasProdDev_LT."No." := '';  // beterna FD 21.06.17
                    AdmeasProdDev_LT.Validate("Item No.", SizeRunsAssi_LT."Item No.");
                    AdmeasProdDev_LT.Validate("Size Run", SizeRunsAssi_LT."Size Run");
                    // Holen der Spaltenvorlage aus dem Template...
                    // beterna FD 21.06.17...
                    AdmScale_LT.Reset();
                    AdmScale_LT.SetCurrentKey("Item No.", "Size Run");
                    AdmScale_LT.SetRange("Item No.", SizeRunsAssi_LT."Item No.");
                    AdmScale_LT.SetRange("Size Run", SizeRunsAssi_LT."Size Run");
                    AdmScale_LT.SetRange("Active Version", true);
                    if AdmScale_LT.FindFirst() then begin  // beterna FD 21.08.17
                        AdmeasProdDev_LT."Admeasurement Scale No." := AdmScale_LT."No.";
                        // ...beterna FD 21.06.17
                        AdmScale_LT.TestField(AdmScale_LT."Template Name");
                        AdmTempl_LT.Get(AdmScale_LT."Template Name");
                        //AdmTempl_LT.TestField(AdmTempl_LT."Template Column Header");  // beterna FD 25.07.17
                        AdmeasProdDev_LT."Gradin Reference Size" := AdmTempl_LT."Gradin Reference Size";  // beterna FD 21.06.17
                        AdmeasProdDev_LT.Insert(true);  // beterna FD 21.06.17
                                                        //AdmTemplColumnHead_LT.Get(AdmTempl_LT."Template Column Header");  // beterna FD 25.07.17
                                                        //AdmeasProdDev_LT.Validate("Template Column Header",AdmTempl_LT."Template Column Header");  // beterna FD 25.07.17
                        AdmeasProdDev_LT.Validate("Template Name", AdmScale_LT."Template Name");
                        AdmeasProdDev_LT.Modify();
                    end;  // beterna FD 21.08.17
                end;
            until SizeRunsAssi_LT.Next() = 0;
    end;

    [Scope('OnPrem')]
    procedure CreateNewAdmeasurement(ItemNo_P: Code[20]; SizeRun_P: Code[10]): Code[20]
    var
        AdmeasProdDev_LT: Record "BET FN Admeas Prod Dvlpmt";
    begin
        // beterna FD 21.06.17
        if (ItemNo_P = '') or
           (SizeRun_P = '')
        then
            exit;

        AdmeasProdDev_LT.Init();
        AdmeasProdDev_LT."No." := '';
        AdmeasProdDev_LT.Validate("Item No.", ItemNo_P);
        AdmeasProdDev_LT.Validate("Size Run", SizeRun_P);
        AdmeasProdDev_LT.Insert(true);

        exit(AdmeasProdDev_LT."No.");
    end;

    [Scope('OnPrem')]
    procedure CreateNewRecording(AdmeasProdDev_PT: Record "BET FN Admeas Prod Dvlpmt"; Confirm_P: Boolean)
    var
        AdmeasProdRecordingHeader_LT: Record "BET FN Admeas Prod Rcdg Hdr";
    begin
        // beterna FD 22.06.17
        if AdmeasProdRecordingHeader_LT.CreateNewRecording(AdmeasProdDev_PT, AdmeasProdRecordingHeader_LT, Confirm_P) then begin
            if Confirm_P then begin
                AdmeasProdRecordingHeader_LT.SetRecFilter();
                Page.Run(Page::"BET FN Admeasurement Prod Rcdg", AdmeasProdRecordingHeader_LT);
            end;
        end;
    end;

    [Scope('OnPrem')]
    procedure TransferTemplate(var AdmeasProdDev_PT: Record "BET FN Admeas Prod Dvlpmt")
    var
        AdmeasProdDevLine_LT: Record "BET FN Admeas Prod Dvlpmt Ln";
        AdmeasScaleLine_LT: Record "BET FN Admeasurement Scale Ln";
        RecordRef_L: RecordRef;
        FieldRef_L: FieldRef;
        value_l: Code[20];
        i: Integer;
        L_NextCounter: Integer;
        ColumNo_L: Integer;
    begin
        AdmeasProdDev_PT.TestField("Admeasurement Scale No.");  // beterna FD 21.06.17

        ColumNo_L := 0;
        AdmeasScaleLine_LT.Reset();
        AdmeasScaleLine_LT.SetRange("Document No.", AdmeasProdDev_PT."Admeasurement Scale No.");  // beterna FD 21.06.17
        AdmeasScaleLine_LT.SetRange("Item No.", AdmeasProdDev_PT."Item No.");
        AdmeasScaleLine_LT.SetRange("Size Run", AdmeasProdDev_PT."Size Run");
        AdmeasScaleLine_LT.SetRange("Line Type", AdmeasScaleLine_LT."Line Type"::Size);
        if AdmeasScaleLine_LT.Find('-') then begin
            Clear(RecordRef_L);
            RecordRef_L.GetTable(AdmeasScaleLine_LT);
            for i := AdmeasScaleLine_LT.FieldNo("1") to AdmeasScaleLine_LT.FieldNo("20") do begin
                FieldRef_L := RecordRef_L.Field(i);
                value_l := FieldRef_L.Value();
                if UpperCase(value_l) = UpperCase(AdmeasProdDev_PT."Gradin Reference Size") then begin
                    ColumNo_L := i;
                    i := AdmeasScaleLine_LT.FieldNo("20")
                end;
            end;
        end;

        // beterna FD 22.06.17...
        AdmeasScaleLine_LT.SetRange("Line Type", AdmeasScaleLine_LT."Line Type"::Admeasurement);
        if not AdmeasScaleLine_LT.Find('-')
          or (ColumNo_L = 0)  // beterna FD 21.08.17
        then
            exit;

        AdmeasProdDevLine_LT.Reset();
        AdmeasProdDevLine_LT.SetRange("Document No.", AdmeasProdDev_PT."No.");
        AdmeasProdDevLine_LT.SetRange("Item No.", AdmeasProdDev_PT."Item No.");
        AdmeasProdDevLine_LT.SetRange("Size Run", AdmeasProdDev_PT."Size Run");
        AdmeasProdDevLine_LT.SetRange("Line Type", AdmeasProdDevLine_LT."Line Type"::Admeasurement);
        AdmeasProdDevLine_LT.DeleteAll();

        L_NextCounter := 10000;

        repeat
            AdmeasProdDevLine_LT.Init();
            AdmeasProdDevLine_LT."Document No." := AdmeasProdDev_PT."No.";
            AdmeasProdDevLine_LT.Validate("Item No.", AdmeasProdDev_PT."Item No.");
            AdmeasProdDevLine_LT.Validate("Size Run", AdmeasProdDev_PT."Size Run");
            AdmeasProdDevLine_LT.Validate("Line Type", AdmeasProdDevLine_LT."Line Type"::Admeasurement);
            AdmeasProdDevLine_LT."Line No." := L_NextCounter;
            L_NextCounter += 10000;
            AdmeasProdDevLine_LT."Admeasurement Code" := AdmeasScaleLine_LT."Admeasurement Code";
            AdmeasProdDevLine_LT.Description := AdmeasScaleLine_LT.Description;
            AdmeasProdDevLine_LT."Template Name" := AdmeasScaleLine_LT."Template Name";
            AdmeasProdDevLine_LT."Template Line No." := AdmeasScaleLine_LT."Template Line No.";
            AdmeasProdDevLine_LT.Tolerance := AdmeasScaleLine_LT.Tolerance;  // beterna FD 25.07.17

            Clear(RecordRef_L);
            RecordRef_L.GetTable(AdmeasScaleLine_LT);
            FieldRef_L := RecordRef_L.Field(ColumNo_L);
            value_l := FieldRef_L.Value();
            if Evaluate(AdmeasProdDevLine_LT."Default Value", value_l) then;

            AdmeasProdDevLine_LT."Admeas. Scale No." := AdmeasScaleLine_LT."Document No.";
            AdmeasProdDevLine_LT."Admeas. Scale Line No." := AdmeasScaleLine_LT."Line No.";
            AdmeasProdDevLine_LT.Insert();
        until AdmeasScaleLine_LT.Next() = 0;
        // ...beterna FD 22.06.17
    end;

    [Scope('OnPrem')]
    procedure SetTemplateColumn(var AdmeasProdDev_PT: Record "BET FN Admeas Prod Dvlpmt")
    var
        AdmeasProdDevLine_LT: Record "BET FN Admeas Prod Dvlpmt Ln";
        AdmeasProdRecordingHeader_LT: Record "BET FN Admeas Prod Rcdg Hdr";
        LT_RecRef: RecordRef;
        LT_FieldRef: FieldRef;
        i: Integer;
    begin
        if AdmeasProdDevLine_LT.Get(AdmeasProdDev_PT."No.", AdmeasProdDevLine_LT."Line Type"::Size, 10000) then
            // beterna FD 21.06.17
            AdmeasProdDevLine_LT.Delete();
        // beterna FD 22.06.17...
        AdmeasProdRecordingHeader_LT.Reset();
        AdmeasProdRecordingHeader_LT.SetRange("Admeas. Prod. Dev. Doc. No.", AdmeasProdDev_PT."No.");
        AdmeasProdRecordingHeader_LT.SetRange(Status, AdmeasProdRecordingHeader_LT.Status::Finished);
        // beterna FD 26.06.17
        if not AdmeasProdRecordingHeader_LT.Find('-') then
            exit;

        AdmeasProdDevLine_LT.Reset();
        AdmeasProdDevLine_LT."Document No." := AdmeasProdDev_PT."No.";
        AdmeasProdDevLine_LT.Validate("Item No.", AdmeasProdDev_PT."Item No.");
        AdmeasProdDevLine_LT.Validate("Size Run", AdmeasProdDev_PT."Size Run");
        AdmeasProdDevLine_LT."Line Type" := AdmeasProdDevLine_LT."Line Type"::Size;
        AdmeasProdDevLine_LT."Line No." := 10000;
        AdmeasProdDevLine_LT.Insert(true);

        Clear(LT_RecRef);
        AdmeasProdDevLine_LT.SetRecFilter();
        LT_RecRef.GetTable(AdmeasProdDevLine_LT);
        i := 100;

        repeat
            i += 1;
            LT_FieldRef := LT_RecRef.Field(i);
            LT_FieldRef.Value := Format(AdmeasProdRecordingHeader_LT."Recording No.");
        until (AdmeasProdRecordingHeader_LT.Next() = 0) or (i > 221);

        LT_RecRef.Modify();

    end;

    [Scope('OnPrem')]
    procedure SetStatus(var LP_AdmeasurementScale: Record "BET FN Admeas Prod Dvlpmt"; P_Status: Option Open,Released)
    var
        CannotBeReleasedErr: Label '%1 %2 cannot be released, because of existing open recordings.', Comment = '%1, %2';
    begin
        // beterna FD 22.06.17...
        if P_Status = P_Status::Released then begin
            if not CheckOpenRecordings(LP_AdmeasurementScale) then
                Error(CannotBeReleasedErr, TableCaption(), LP_AdmeasurementScale."No.");
        end;
        // ...beterna FD 22.06.17

        LP_AdmeasurementScale.Validate(Status, P_Status);
    end;

    [Scope('OnPrem')]
    procedure CopyValuesOnSameRecord(AdmeasProdDevelop_LP: Record "BET FN Admeas Prod Dvlpmt")
    var
        AdmeasScaleProdDevLine_LT: Record "BET FN Admeas Prod Dvlpmt Ln";
        AdmeasScaleProdDevLine2_LT: Record "BET FN Admeas Prod Dvlpmt Ln";
        CopyValues_LP: Page "BET FN Copy Values";
        RecRef_L: RecordRef;
        FieldRef_L: FieldRef;
        FromColumn_L: Code[20];
        ToColumn_L: Code[20];
        i: Integer;
        j: Integer;
        k: Integer;
        Value_L: Code[20];
    begin
        if AdmeasProdDevelop_LP."Template Column Header" = '' then
            exit;

        Clear(CopyValues_LP);
        CopyValues_LP.LookupMode(true);
        CopyValues_LP.TransferTemplateColumnHeader(AdmeasProdDevelop_LP."Template Column Header");
        if CopyValues_LP.RunModal() = Action::LookupOK then begin
            CopyValues_LP.GetTemplateColumnLines(FromColumn_L, ToColumn_L);
            if (FromColumn_L = '') or (ToColumn_L = '') then
                exit;
        end else
            exit;

        if not AdmeasScaleProdDevLine_LT.Get(AdmeasProdDevelop_LP."No.", AdmeasScaleProdDevLine_LT."Line Type"::Size, 10000) then
            // beterna FD 21.06.17
            exit;

        j := 0;
        k := 0;
        Clear(RecRef_L);
        RecRef_L.GetTable(AdmeasScaleProdDevLine_LT);
        for i := 101 to 120 do begin
            FieldRef_L := RecRef_L.Field(i);
            Value_L := FieldRef_L.Value();
            if Value_L = FromColumn_L then
                j := i;
            if Value_L = ToColumn_L then
                k := i;
        end;

        if (j = 0) or (k = 0) then
            exit;

        AdmeasScaleProdDevLine2_LT.Reset();
        AdmeasScaleProdDevLine2_LT.SetRange("Document No.", AdmeasProdDevelop_LP."No.");
        // beterna FD 21.06.17
        AdmeasScaleProdDevLine2_LT.SetRange("Line Type", AdmeasScaleProdDevLine2_LT."Line Type"::Admeasurement);
        if AdmeasScaleProdDevLine2_LT.Find('-') then
            repeat
                Clear(RecRef_L);
                RecRef_L.GetTable(AdmeasScaleProdDevLine2_LT);
                FieldRef_L := RecRef_L.Field(j);
                Value_L := FieldRef_L.Value();

                FieldRef_L := RecRef_L.Field(k);
                FieldRef_L.Validate(Value_L);

                RecRef_L.Modify();
            until AdmeasScaleProdDevLine2_LT.Next() = 0;

    end;

    local procedure CheckOpenRecordings(AdmeasProdDevelopment_PT: Record "BET FN Admeas Prod Dvlpmt"): Boolean
    var
        AdmeasProdRecordingHeader_LT: Record "BET FN Admeas Prod Rcdg Hdr";
    begin
        AdmeasProdRecordingHeader_LT.Reset();
        AdmeasProdRecordingHeader_LT.SetRange("Admeas. Prod. Dev. Doc. No.", AdmeasProdDevelopment_PT."No.");
        AdmeasProdRecordingHeader_LT.SetRange(Status, AdmeasProdRecordingHeader_LT.Status::Open);
        if not AdmeasProdRecordingHeader_LT.IsEmpty() then
            exit(false);

        exit(true);
    end;

    [Scope('OnPrem')]
    procedure UpdateOverwatch(var AdmeasProdDevelopment_PT: Record "BET FN Admeas Prod Dvlpmt")
    begin
        // beterna FD 22.06.17
        TransferTemplate(AdmeasProdDevelopment_PT);
        SetTemplateColumn(AdmeasProdDevelopment_PT);
        GetValues(AdmeasProdDevelopment_PT);
    end;

    local procedure GetValues(var AdmeasProdDevelopment_PT: Record "BET FN Admeas Prod Dvlpmt")
    var
        SizeLine_LT: Record "BET FN Admeas Prod Dvlpmt Ln";
        MeasureLine_LT: Record "BET FN Admeas Prod Dvlpmt Ln";
        AdmeasProdRecordingLine_LT: Record "BET FN Admeas Prod Rcdg Ln";
        RecRefSize_LRR: RecordRef;
        RecRefMeasure_LRR: RecordRef;
        RecRefRecValue_LRR: RecordRef;
        FieldRef_LFR: FieldRef;
        FieldNo_L: Integer;
        SizeIndex_L: Integer;
        IntBuffer_L: Integer;
        ColumnNo_L: Integer;
        DecBuffer_L: Decimal;
    begin
        // beterna FD 22.06.17
        AdmeasProdDevelopment_PT.TestField("Gradin Reference Size");

        SizeLine_LT.Reset();
        SizeLine_LT.SetRange("Document No.", AdmeasProdDevelopment_PT."No.");
        SizeLine_LT.SetRange("Line Type", SizeLine_LT."Line Type"::Size);
        if not SizeLine_LT.FindFirst() then
            exit;

        RecRefSize_LRR.GetTable(SizeLine_LT);

        MeasureLine_LT.Reset();
        MeasureLine_LT.SetRange("Document No.", AdmeasProdDevelopment_PT."No.");
        MeasureLine_LT.SetRange("Line Type", MeasureLine_LT."Line Type"::Admeasurement);
        if MeasureLine_LT.FindSet(true, false) then begin
            repeat
                RecRefMeasure_LRR.GetTable(MeasureLine_LT);
                Clear(FieldNo_L);
                for FieldNo_L := MeasureLine_LT.FieldNo("1") to MeasureLine_LT.FieldNo("20") do begin
                    Clear(IntBuffer_L);
                    if not Evaluate(IntBuffer_L, Format(RecRefSize_LRR.Field(FieldNo_L))) then
                        IntBuffer_L := 0;

                    Clear(ColumnNo_L);
                    AdmeasProdRecordingLine_LT.Reset();
                    AdmeasProdRecordingLine_LT.SetRange("Admeas. Prod. Dev. Doc. No.", AdmeasProdDevelopment_PT."No.");
                    AdmeasProdRecordingLine_LT.SetRange("Recording No.", IntBuffer_L);
                    AdmeasProdRecordingLine_LT.SetRange("Line Type", AdmeasProdRecordingLine_LT."Line Type"::Size);
                    if AdmeasProdRecordingLine_LT.FindFirst() then begin
                        Clear(RecRefRecValue_LRR);
                        RecRefRecValue_LRR.GetTable(AdmeasProdRecordingLine_LT);
                        Clear(SizeIndex_L);
                        for SizeIndex_L := AdmeasProdRecordingLine_LT.FieldNo("Size 1") to AdmeasProdRecordingLine_LT.FieldNo("Size 20") do begin
                            if Format(RecRefRecValue_LRR.Field(SizeIndex_L)) = AdmeasProdDevelopment_PT."Gradin Reference Size" then begin
                                ColumnNo_L := SizeIndex_L;
                                SizeIndex_L := AdmeasProdRecordingLine_LT.FieldNo("Size 20")
                            end;
                        end;
                    end;

                    if ColumnNo_L <> 0 then begin
                        AdmeasProdRecordingLine_LT.Reset();
                        AdmeasProdRecordingLine_LT.SetRange("Admeas. Prod. Dev. Doc. No.", AdmeasProdDevelopment_PT."No.");
                        AdmeasProdRecordingLine_LT.SetRange("Recording No.", IntBuffer_L);
                        AdmeasProdRecordingLine_LT.SetRange("Line Type", AdmeasProdRecordingLine_LT."Line Type"::Admeasurement);
                        AdmeasProdRecordingLine_LT.SetRange("Admeas. Scale No.", MeasureLine_LT."Admeas. Scale No.");
                        AdmeasProdRecordingLine_LT.SetRange("Admeas. Scale Line No.", MeasureLine_LT."Admeas. Scale Line No.");
                        if AdmeasProdRecordingLine_LT.FindFirst() then begin
                            Clear(RecRefRecValue_LRR);
                            RecRefRecValue_LRR.GetTable(AdmeasProdRecordingLine_LT);

                            //Gemessener Wert
                            FieldRef_LFR := RecRefMeasure_LRR.Field(FieldNo_L);
                            FieldRef_LFR.Value := Format(RecRefRecValue_LRR.Field(ColumnNo_L));

                            //Differenz
                            FieldRef_LFR := RecRefMeasure_LRR.Field(FieldNo_L + 100);
                            if not Evaluate(DecBuffer_L, Format(RecRefRecValue_LRR.Field(ColumnNo_L + 100))) then
                                DecBuffer_L := 0;
                            FieldRef_LFR.Value := DecBuffer_L;
                        end;
                    end;
                end;

                RecRefMeasure_LRR.SetTable(MeasureLine_LT);
                MeasureLine_LT.Modify();
            until MeasureLine_LT.Next() = 0;
        end;
    end;
}

