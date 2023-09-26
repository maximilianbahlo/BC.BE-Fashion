/// <summary>
/// [admeas]
/// Modules: 
/// </summary>
table 5138689 "BET FN Admeasurement Scale"
{
    // BEDAV DAN 15.04.2014 Anpassung für [fashion-documents]
    // beterna FD 21.06.17  - #859 Umstellung Primärschlüssel
    //                      - Versionierung von Maßtabellen
    //                      - CreateNewVersion
    // beterna FD 23.06.17  - Code Redesign, Übertragung von Größen
    // beterna FD 26.06.17  - Prüfung, dass Template zu Artikel passt
    // beterna FD 25.07.17  - Übertragung Toleranz aus Vorlage
    // beterna CLI 15.08.19 #1334 Code10 > Code20 Feld 10 No. Series

    Caption = 'Admeasurement Scale';
    DrillDownPageID = "BET FN Admeasurement Scale Lt";
    LookupPageID = "BET FN Admeasurement Scale Lt";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;

            trigger OnValidate()
            begin
                if Item_GT.Get("Item No.") then
                    Description := Item_GT.Description;
            end;
        }
        field(2; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));
        }
        field(3; Description; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
            Description = 'beterna FD 21.06.17 Length 30->50';
        }
        field(4; "Template Name"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Template Name';
            TableRelation = "BET FN Admeasurement Template"."Template Name" WHERE("Gradin Size Run" = FIELD("Size Run"));

            trigger OnValidate()
            begin
                TransferTemplate(Rec);
            end;
        }
        field(5; "Template Description"; Text[50])
        {

            CalcFormula = Lookup("BET FN Admeasurement Template".Description WHERE("Template Name" = FIELD("Template Name")));
            Caption = 'Template Description';
            Description = 'beterna FD 21.06.17 Length 30->50';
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

            CalcFormula = Lookup("BET FN Admeasurement Template"."Gradin Reference Size" WHERE("Template Name" = FIELD("Template Name")));
            Caption = 'Gradin Reference Size';
            Editable = false;
            FieldClass = FlowField;
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("Gradin Size Run"));
        }
        field(8; Status; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Status';
            Editable = false;
            OptionCaption = 'Open,Released';
            OptionMembers = Open,Released;
        }
        field(9; "No."; Code[20])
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
        field(10; "No. Series"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No. Series';
            Description = 'beterna FD 21.06.17, beterna CLI 15.08.19 #1334 Code10 > Code20';
            TableRelation = "No. Series";
        }
        field(11; "Active Version"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Active Version';
            Description = 'beterna FD 21.06.17';
        }
        field(12; "Version No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Version No.';
            Description = 'beterna FD 21.06.17';
            Editable = false;
            MinValue = 1;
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
        field(17; Picture; BLOB)
        {
            DataClassification = CustomerContent;
            Caption = 'Picture';
            Description = 'BEDAV USC 30.08.13';
            SubType = Bitmap;
        }
    }

    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
        key(Key2; "Item No.", "Size Run", "Version No.")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        AdmeasScale_LT: Record "BET FN Admeasurement Scale";
        FashionDocumentMgt_LC: Codeunit "BET FN Fashion Document Mgt";
        RecRef_LRR: RecordRef;
    begin
        TestStatusOpen();
        AdmScaleLine_GT.Reset();
        AdmScaleLine_GT.SetRange("Document No.", "No.");  // beterna FD 21.06.17
        if AdmScaleLine_GT.Find('-') then
            AdmScaleLine_GT.DeleteAll();

        AdmScaleText_GT.Reset();
        AdmScaleText_GT.SetRange("Document No.", "No.");  // beterna FD 21.06.17
        if AdmScaleText_GT.Find('-') then
            AdmScaleText_GT.DeleteAll();

        RecRef_LRR.GetTable(Rec);
        FashionDocumentMgt_LC.RemoveDocumentsEx(RecRef_LRR, false);

        // beterna FD 23.06.17...
        if "Active Version" then begin
            AdmeasScale_LT.Reset();
            AdmeasScale_LT.SetCurrentKey("Item No.", "Size Run", "Version No.");
            AdmeasScale_LT.SetRange("Item No.", "Item No.");
            AdmeasScale_LT.SetRange("Size Run", "Size Run");
            AdmeasScale_LT.SetFilter("No.", '<>%1', "No.");
            AdmeasScale_LT.LockTable();
            if AdmeasScale_LT.FindLast() then begin
                AdmeasScale_LT."Active Version" := true;
                AdmeasScale_LT.Modify();
            end;
        end;
        // ...beterna FD 23.06.17
    end;

    trigger OnInsert()
    var
        AdmeasScale_LT: Record "BET FN Admeasurement Scale";
    begin
        // beterna FD 21.06.17...
        if "No." = '' then
            NoSeriesMgt_GC.InitSeries(GetNoSeriesCode(), xRec."No. Series", 0D, "No.", "No. Series");

        AdmeasScale_LT.Reset();
        AdmeasScale_LT.SetCurrentKey("Item No.", "Size Run", "Version No.");
        AdmeasScale_LT.SetRange("Item No.", "Item No.");
        AdmeasScale_LT.SetRange("Size Run", "Size Run");
        if AdmeasScale_LT.FindLast() then
            "Version No." := AdmeasScale_LT."Version No." + 1
        else
            "Version No." := 1;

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
        AdmScaleLine_GT: Record "BET FN Admeasurement Scale Ln";
        AdmScaleText_GT: Record "BET FN Admeasurement Scale Txt";
        Item_GT: Record Item;
        NoSeriesMgt_GC: Codeunit NoSeriesManagement;
        StatusCheckSuspended: Boolean;

    procedure AssistEdit(): Boolean
    begin
        // beterna FD 21.06.17
        if NoSeriesMgt_GC.SelectSeries(GetNoSeriesCode(), xRec."No. Series", "No. Series") then begin
            NoSeriesMgt_GC.SetSeries("No.");
            exit(true);
        end;
    end;

    procedure TestStatusOpen()
    begin
        OnBeforeTestStatusOpen(Rec, xRec, CurrFieldNo);

        if StatusCheckSuspended then
            exit;

        TestField(Status, Status::Open);

        OnAfterTestStatusOpen(Rec);
    end;

    procedure TestNoSeries()
    begin
        // beterna FD 21.06.17
        PDMSetup_GT.Get();
        PDMSetup_GT.TestField("Admeasurement Scale Nos.");
    end;

    procedure GetNoSeriesCode(): Code[20]
    begin
        // beterna FD 21.06.17
        TestNoSeries();
        exit(PDMSetup_GT."Admeasurement Scale Nos.");
    end;

    procedure CreateAdmeasurement(Item_PT: Record Item)
    var
        AdmeasurementHeader_LT: Record "BET FN Admeasurement Scale";
        SizeRunsAss_LT: Record "BET FN Size Runs Assigned";
    begin
        Item_PT.TestField("No.");
        SizeRunsAss_LT.Reset();
        SizeRunsAss_LT.SetRange("Item No.", Item_PT."No.");
        if SizeRunsAss_LT.Find('-') then
            repeat
                // beterna FD 21.06.17...
                AdmeasurementHeader_LT.Reset();
                AdmeasurementHeader_LT.SetCurrentKey("Item No.", "Size Run");
                AdmeasurementHeader_LT.SetRange("Item No.", SizeRunsAss_LT."Item No.");
                AdmeasurementHeader_LT.SetRange("Size Run", SizeRunsAss_LT."Size Run");
                if not AdmeasurementHeader_LT.FindSet(true) then begin
                    AdmeasurementHeader_LT.Reset();
                    AdmeasurementHeader_LT.Init();
                    AdmeasurementHeader_LT."No." := '';
                    AdmeasurementHeader_LT.Validate("Item No.", SizeRunsAss_LT."Item No.");
                    AdmeasurementHeader_LT.Validate("Size Run", SizeRunsAss_LT."Size Run");
                    AdmeasurementHeader_LT."Active Version" := true;
                    AdmeasurementHeader_LT.Insert(true);
                end;
            // ...beterna FD 21.06.17
            until SizeRunsAss_LT.Next() = 0;
    end;

    procedure CreateNewVersion(var OldAdmeasurementHeader_LT: Record "BET FN Admeasurement Scale")
    var
        AdmeasurementHeader_LT: Record "BET FN Admeasurement Scale";
        AdmeasurementLine_LT: Record "BET FN Admeasurement Scale Ln";
        OldAdmeasurementLine_LT: Record "BET FN Admeasurement Scale Ln";
        AdmeasurementScaleText_LT: Record "BET FN Admeasurement Scale Txt";
        OldAdmeasurementScaleText_LT: Record "BET FN Admeasurement Scale Txt";
        DoYouWantToCreateNewActiveVersionQst: Label 'Do you really want to create a new active version of %1 %2 %3?', Comment = '%1, %2, %3';
        VersionIsCurrentlyActiveVersionMsg: Label 'Version %1 of %2 %3 %4 ist the currently the active version.', Comment = '%1, %2, %3, %4';
    begin
        // beterna FD 21.06.17
        OldAdmeasurementHeader_LT.TestField("Active Version", true);  // beterna FD 23.06.17

        if not Confirm(DoYouWantToCreateNewActiveVersionQst, false, OldAdmeasurementHeader_LT.TableCaption(), OldAdmeasurementHeader_LT."Item No.", OldAdmeasurementHeader_LT."Size Run") then
            exit;

        AdmeasurementHeader_LT.Init();
        AdmeasurementHeader_LT.TransferFields(OldAdmeasurementHeader_LT);
        AdmeasurementHeader_LT."No." := '';
        AdmeasurementHeader_LT."Last Date/Time Modified" := 0DT;
        AdmeasurementHeader_LT."Last Modified by User" := '';
        AdmeasurementHeader_LT.Insert(true);

        OldAdmeasurementLine_LT.Reset();
        OldAdmeasurementLine_LT.SetRange("Document No.", OldAdmeasurementHeader_LT."No.");
        if OldAdmeasurementLine_LT.Find('-') then
            repeat
                AdmeasurementLine_LT.Init();
                AdmeasurementLine_LT.TransferFields(OldAdmeasurementLine_LT);
                AdmeasurementLine_LT."Document No." := AdmeasurementHeader_LT."No.";
                AdmeasurementLine_LT.Insert();
            until OldAdmeasurementLine_LT.Next() = 0;

        OldAdmeasurementScaleText_LT.Reset();
        OldAdmeasurementScaleText_LT.SetRange("Document No.", OldAdmeasurementHeader_LT."No.");
        if OldAdmeasurementScaleText_LT.Find('-') then
            repeat
                AdmeasurementScaleText_LT.Init();
                AdmeasurementScaleText_LT.TransferFields(OldAdmeasurementScaleText_LT);
                AdmeasurementScaleText_LT."Document No." := AdmeasurementHeader_LT."No.";
                AdmeasurementScaleText_LT.Insert();
            until OldAdmeasurementScaleText_LT.Next() = 0;

        OldAdmeasurementHeader_LT."Active Version" := false;
        OldAdmeasurementHeader_LT.Modify();

        OldAdmeasurementHeader_LT.Get(AdmeasurementHeader_LT."No."); //Neuen Datensatz auf Karte anzeigen
        Message(VersionIsCurrentlyActiveVersionMsg, AdmeasurementHeader_LT."Version No.", OldAdmeasurementHeader_LT.TableCaption(), OldAdmeasurementHeader_LT."Item No.", OldAdmeasurementHeader_LT."Size Run");
    end;

    procedure TransferTemplate(var AdmeasureHeader_PT: Record "BET FN Admeasurement Scale")
    var
        AdmeasureLine_LT: Record "BET FN Admeasurement Scale Ln";
        AdmeasurementTemplate_LT: Record "BET FN Admeasurement Template";
        AdmeasureTemplateLine_LT: Record "BET FN Admeasurement Tmplt Ln";
        AdmeasureTemplateLineSize_LT: Record "BET FN Admeasurement Tmplt Ln";
        ItemVariant_LT: Record "Item Variant";
        RecRefTemplate_LRR: RecordRef;
        RecRefSize_LRR: RecordRef;
        RecRef_LRR: RecordRef;
        FieldRef_LFR: FieldRef;
        CodeBuffer_L: Code[10];
        NextCounter_L: Integer;
        FieldIndex_L: Integer;
        i: Integer;
        TemplateNotSuitableErr: Label 'Template is not suitable. %1 %2 for item %3 does not exist.', Comment = '%1, %2, %3';
        DeleteAndReplaceLinesQst: Label 'Admeasurement Scale Lines already exist. Do you want to delete and replace them by the template?';
    begin
        if AdmeasureHeader_PT."Template Name" = '' then
            exit;

        // beterna FD 26.06.17...
        AdmeasurementTemplate_LT.Get(AdmeasureHeader_PT."Template Name");
        AdmeasurementTemplate_LT.TestField("Gradin Size Run");
        AdmeasurementTemplate_LT.TestField("Gradin Reference Size");

        ItemVariant_LT.Reset();
        ItemVariant_LT.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
        ItemVariant_LT.SetRange("Item No.", AdmeasureHeader_PT."Item No.");
        ItemVariant_LT.SetRange("BET FN Size Run", AdmeasurementTemplate_LT."Gradin Size Run");
        ItemVariant_LT.SetRange("BET FN Size", AdmeasurementTemplate_LT."Gradin Reference Size");
        if ItemVariant_LT.IsEmpty() then
            Error(TemplateNotSuitableErr, AdmeasurementTemplate_LT.FieldCaption("Gradin Reference Size"), AdmeasurementTemplate_LT."Gradin Reference Size", AdmeasureHeader_PT."Item No.");
        // ...beterna FD 26.06.17

        AdmeasureTemplateLine_LT.Reset();
        AdmeasureTemplateLine_LT.SetRange("Template Name", AdmeasureHeader_PT."Template Name");
        if not AdmeasureTemplateLine_LT.Find('-') then begin
            if Confirm(DeleteAndReplaceLinesQst) then begin
                AdmeasureLine_LT.Reset();
                AdmeasureLine_LT.SetRange("Document No.", AdmeasureHeader_PT."No.");
                AdmeasureLine_LT.DeleteAll();
            end;
            exit;
        end;

        // ...beterna FD 23.06.17
        AdmeasureTemplateLineSize_LT.Reset();
        AdmeasureTemplateLineSize_LT.SetRange("Template Name", AdmeasureHeader_PT."Template Name");
        AdmeasureTemplateLineSize_LT.SetRange("Line Type", AdmeasureTemplateLineSize_LT."Line Type"::Size);
        if not AdmeasureTemplateLineSize_LT.FindFirst() then begin
            if Confirm(DeleteAndReplaceLinesQst) then begin
                AdmeasureLine_LT.Reset();
                AdmeasureLine_LT.SetRange("Document No.", AdmeasureHeader_PT."No.");
                AdmeasureLine_LT.DeleteAll();
            end;
            exit;
        end;

        RecRefSize_LRR.GetTable(AdmeasureTemplateLineSize_LT);
        // ...beterna FD 23.06.17

        AdmeasureLine_LT.Reset();
        AdmeasureLine_LT.SetRange("Document No.", AdmeasureHeader_PT."No.");  // beterna FD 21.06.17
        AdmeasureLine_LT.SetRange("Line Type", AdmeasureLine_LT."Line Type"::Admeasurement);
        if not AdmeasureLine_LT.IsEmpty() then
            if Confirm(DeleteAndReplaceLinesQst) then begin
                AdmeasureLine_LT.SetRange("Line Type");  // beterna FD 23.06.17
                AdmeasureLine_LT.DeleteAll();
            end else
                exit;

        NextCounter_L := 10000;

        repeat
            Clear(AdmeasureLine_LT);
            AdmeasureLine_LT.Reset();
            AdmeasureLine_LT."Document No." := AdmeasureHeader_PT."No.";  // beterna FD 21.06.17
            AdmeasureLine_LT.Validate("Item No.", AdmeasureHeader_PT."Item No.");
            AdmeasureLine_LT.Validate("Size Run", AdmeasureHeader_PT."Size Run");
            AdmeasureLine_LT.Validate("Line Type", AdmeasureTemplateLine_LT."Line Type");  // beterna FD 23.06.17
            AdmeasureLine_LT."Line No." := NextCounter_L;
            NextCounter_L := NextCounter_L + 10000;
            AdmeasureLine_LT."Admeasurement Code" := AdmeasureTemplateLine_LT."Admeasurement Code";
            AdmeasureLine_LT.Description := AdmeasureTemplateLine_LT."Admeasurement Description";
            AdmeasureLine_LT."Template Name" := AdmeasureTemplateLine_LT."Template Name";
            AdmeasureLine_LT."Template Line No." := AdmeasureTemplateLine_LT."Line No.";
            AdmeasureLine_LT.Tolerance := AdmeasureTemplateLine_LT.Tolerance;  // beterna FD 25.07.17
            AdmeasureLine_LT.Insert();

            // beterna FD 23.06.17...
            RecRefTemplate_LRR.GetTable(AdmeasureTemplateLine_LT);
            RecRef_LRR.GetTable(AdmeasureLine_LT);
            i := AdmeasureLine_LT.FieldNo("1");
            Clear(FieldIndex_L);
            for FieldIndex_L := AdmeasureTemplateLine_LT.FieldNo("Gradin Size 1") to AdmeasureTemplateLine_LT.FieldNo("Gradin Size 20") do begin
                CodeBuffer_L := Format(RecRefSize_LRR.Field(FieldIndex_L));
                if CodeBuffer_L <> '' then begin
                    ItemVariant_LT.Reset();
                    ItemVariant_LT.SetRange("Item No.", AdmeasureHeader_PT."Item No.");
                    ItemVariant_LT.SetRange("BET FN Size Run", AdmeasureHeader_PT."Size Run");
                    ItemVariant_LT.SetRange("BET FN Size", CodeBuffer_L);
                    if not ItemVariant_LT.IsEmpty() then
                        if RecRef_LRR.FieldExist(i) then begin
                            FieldRef_LFR := RecRef_LRR.Field(i);
                            FieldRef_LFR.Validate(Format(RecRefTemplate_LRR.Field(FieldIndex_L)));
                            i += 1;
                        end;
                end;
            end;
            RecRef_LRR.SetTable(AdmeasureLine_LT);
            // ...beterna FD 23.06.17

            AdmeasureLine_LT.Modify();
        until AdmeasureTemplateLine_LT.Next() = 0;
    end;

    procedure SetStatus(var AdmeasurementScale_PT: Record "BET FN Admeasurement Scale"; Status_P: Option Open,Released)
    begin
        AdmeasurementScale_PT.Validate(Status, Status_P);
    end;

    procedure GetSuspendedStatusCheck(): Boolean
    begin
        exit(StatusCheckSuspended);
    end;

    procedure SuspendStatusCheck(Suspend: Boolean)
    begin
        StatusCheckSuspended := Suspend;
    end;

    [IntegrationEvent(TRUE, false)]
    local procedure OnBeforeTestStatusOpen(var BETFNAdmeasurementScale: Record "BET FN Admeasurement Scale"; xBETFNAdmeasurementScale: Record "BET FN Admeasurement Scale"; CallingFieldNo: Integer)
    begin
    end;

    [IntegrationEvent(TRUE, false)]
    local procedure OnAfterTestStatusOpen(var BETFNAdmeasurementScale: Record "BET FN Admeasurement Scale")
    begin
    end;
}
