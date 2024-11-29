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
    DrillDownPageId = "BET FN Admeas Prod Dvlpmt Lt";
    LookupPageId = "BET FN Admeas Prod Dvlpmt Lt";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
            trigger OnValidate()
            var
                Item: Record Item;
            begin
                if Item.Get("Item No.") then
                    Description := Item.Description;
            end;
        }
        field(2; "Size Run"; Code[10])
        {
            Caption = 'Size Run Code';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" where("Item No." = field("Item No."));
            ToolTip = 'Specifies the Size Run.';
        }
        field(3; Description; Text[100])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(4; "Template Name"; Code[10])
        {
            Caption = 'Template Name';
            Editable = false;
            TableRelation = "BET FN Admeasurement Template"."Template Name" where("Gradin Size Run" = field("Size Run"));

            trigger OnValidate()
            begin
                TransferTemplate(Rec);
            end;
        }
        field(5; "Template Description"; Text[100])
        {

            CalcFormula = lookup("BET FN Admeasurement Template".Description where("Template Name" = field("Template Name")));
            Caption = 'Template Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(6; "Gradin Size Run"; Code[10])
        {

            CalcFormula = lookup("BET FN Admeasurement Template"."Gradin Size Run" where("Template Name" = field("Template Name")));
            Caption = 'Gradin Size Run';
            Editable = false;
            FieldClass = FlowField;
            TableRelation = "BET FN Size Runs Total";
            ToolTip = 'Specifies the Gradin Size Run.';
        }
        field(7; "Gradin Reference Size"; Code[10])
        {
            Caption = 'Gradin Reference Size';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Gradin Size Run"));
            ToolTip = 'Specifies the Gradin Reference Size.';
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
            Caption = 'Status';
            Editable = false;
            OptionCaption = 'Open,Released';
            OptionMembers = Open,Released;
            ToolTip = 'Specifies the Status.';
        }
        field(10; "No."; Code[20])
        {
            Caption = 'No.';
            Description = 'beterna FD 21.06.17';
            ToolTip = 'Specifies the No.';
            trigger OnValidate()
            begin
                // beterna FD 21.06.17...
                if "No." <> xRec."No." then begin
                    NoSeries.TestManual(GetNoSeriesCode());
                    "No. Series" := '';
                end;
                // ...beterna FD 21.06.17
            end;
        }
        field(11; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            Description = 'beterna FD 21.06.17, beterna CLI 15.08.19 #1334 Code10 > Code20';
            TableRelation = "No. Series";
        }
        field(12; "Admeasurement Scale No."; Code[20])
        {
            Caption = 'Admeasurement Scale No.';
            Description = 'beterna FD 21.06.17';
            TableRelation = "BET FN Admeasurement Scale"."No." where("Item No." = field("Item No."),
                                                               "Size Run" = field("Size Run"));
            ToolTip = 'Specifies the Admeasurement Scale No.';
            trigger OnValidate()
            var
                BETFNAdmeasurementScale: Record "BET FN Admeasurement Scale";
                BETFNAdmeasurementTemplate: Record "BET FN Admeasurement Template";
                // AdmTemplColumnHead_LT: Record "Admeas. Column Template";
                AlreadyLinkedErr: Label '%1 %2 is already linked with %3.\Please create a new %4.', Comment = '%1: TableCaption(), %2: "No.", %3: xRec."Admeasurement Scale No.", %4: TableCaption()';
            begin
                // beterna FD 21.06.17...
                if ("Admeasurement Scale No." <> xRec."Admeasurement Scale No.") and
                   (xRec."Admeasurement Scale No." <> '')
                then
                    Error(AlreadyLinkedErr, TableCaption(), "No.", xRec."Admeasurement Scale No.", TableCaption());

                BETFNAdmeasurementScale.Get("Admeasurement Scale No.");
                BETFNAdmeasurementScale.TestField("Template Name");
                BETFNAdmeasurementTemplate.Get(BETFNAdmeasurementScale."Template Name");
                //AdmTempl_LT.TestField(AdmTempl_LT."Template Column Header");  // beterna FD 25.07.17
                //AdmTemplColumnHead_LT.Get(AdmTempl_LT."Template Column Header");  // beterna FD 25.07.17
                "Gradin Reference Size" := BETFNAdmeasurementTemplate."Gradin Reference Size";
                Validate("Template Column Header", BETFNAdmeasurementTemplate."Template Column Header");
                Validate("Template Name", BETFNAdmeasurementScale."Template Name");
                // ...beterna FD 21.06.17
            end;
        }
        field(13; "Last Date/Time Modified"; DateTime)
        {
            Caption = 'Last Date/Time Modified';
            Description = 'beterna FD 21.06.17';
            ObsoleteState = Pending;
            ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
            ObsoleteTag = '23.1';
            ToolTip = 'Specifies the timestamp of the last modification.';
        }
        field(14; "Last Modified by User"; Code[50])
        {
            Caption = 'Last Modified by User';
            Description = 'beterna FD 21.06.17';
            ObsoleteState = Pending;
            ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
            ObsoleteTag = '23.1';
            ToolTip = 'Specifies the modifying user.';
        }
        field(15; "Creation Date/Time"; DateTime)
        {
            Caption = 'Creation Date/Time';
            Description = 'beterna FD 21.06.17';
            ObsoleteState = Pending;
            ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
            ObsoleteTag = '23.1';
            ToolTip = 'Specifies the creation date and the creation time.';
        }
        field(16; "Created by User"; Code[50])
        {
            Caption = 'Created by User';
            Description = 'beterna FD 21.06.17';
            ObsoleteState = Pending;
            ObsoleteReason = '#29179 Pending removal - field will be replaced with System field';
            ObsoleteTag = '23.1';
            ToolTip = 'Specifies the creating user.';
        }
        field(17; "No. of Recordings"; Integer)
        {

            CalcFormula = count("BET FN Admeas Prod Rcdg Hdr" where("Admeas. Prod. Dev. Doc. No." = field("No.")));
            Caption = 'No. of Recordings';
            Description = 'beterna FD 22.06.17';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of Recordings.';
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
            MaintainSiftIndex = false;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        BETFNAdmeasProdDvlpmtLn: Record "BET FN Admeas Prod Dvlpmt Ln";
        BETFNAdmeasProdDvlpmtTxt: Record "BET FN Admeas Prod Dvlpmt Txt";
        BETFNAdmeasProdRcdgHdr: Record "BET FN Admeas Prod Rcdg Hdr";
    begin
        BETFNAdmeasProdDvlpmtLn.Reset();
        BETFNAdmeasProdDvlpmtLn.SetRange("Document No.", "No.");  // beterna FD 21.06.17
        if not BETFNAdmeasProdDvlpmtLn.IsEmpty() then  // beterna FD 21.06.17
            BETFNAdmeasProdDvlpmtLn.DeleteAll();

        BETFNAdmeasProdDvlpmtTxt.Reset();
        BETFNAdmeasProdDvlpmtTxt.SetRange("Document No.", "No.");  // beterna FD 21.06.17
        if not BETFNAdmeasProdDvlpmtTxt.IsEmpty() then  // beterna FD 21.06.17
            BETFNAdmeasProdDvlpmtTxt.DeleteAll();

        // beterna FD 21.06.17...
        BETFNAdmeasProdRcdgHdr.Reset();
        BETFNAdmeasProdRcdgHdr.SetRange("Admeas. Prod. Dev. Doc. No.", "No.");
        if not BETFNAdmeasProdRcdgHdr.IsEmpty() then
            BETFNAdmeasProdRcdgHdr.DeleteAll(true);
        // ...beterna FD 21.06.17
    end;

    trigger OnInsert()
    begin
        // beterna FD 21.06.17...
        if "No." = '' then begin
            if NoSeries.AreRelated(GetNoSeriesCode(), xRec."No. Series") then
                "No. Series" := xRec."No. Series"
            else
                "No. Series" := GetNoSeriesCode();
            "No." := NoSeries.GetNextNo("No. Series", WorkDate());
        end;

        // ...beterna FD 21.06.17
    end;


    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

    var
        BETFNPDMSetup: Record "BET FN PDM Setup";
        NoSeries: Codeunit "No. Series";

    /// <summary>
    /// Assist Edit.
    /// </summary>
    /// <returns>Return value of type Boolean.</returns>
    procedure AssistEdit(): Boolean
    begin
        // beterna FD 21.06.17
        if NoSeries.LookupRelatedNoSeries(GetNoSeriesCode(), xRec."No. Series", "No. Series") then begin
            Rec."No." := NoSeries.GetNextNo("No. Series");
            exit(true);
        end;
    end;

    /// <summary>
    /// Test No Series.
    /// </summary>
    procedure TestNoSeries()
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        // beterna FD 21.06.17
        BETFNPDMSetup.Get();
        if BETFNPDMSetup."Prod. Admeasurement Scale Nos." = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN PDM Setup", BETFNPDMSetup.FieldNo("Prod. Admeasurement Scale Nos."));
    end;

    /// <summary>
    /// Get No Series Code.
    /// </summary>
    /// <returns>Return value of type Code[20].</returns>
    procedure GetNoSeriesCode(): Code[20]
    begin
        // beterna FD 21.06.17
        TestNoSeries();
        exit(BETFNPDMSetup."Prod. Admeasurement Scale Nos.");
    end;

    /// <summary>
    /// Create Admeasurement.
    /// </summary>
    /// <param name="Item">Record Item.</param>
    procedure CreateAdmeasurement(Item: Record Item)
    var
        BETFNAdmeasProdDvlpmt: Record "BET FN Admeas Prod Dvlpmt";
        BETFNAdmeasurementScale: Record "BET FN Admeasurement Scale";
        BETFNAdmeasurementTemplate: Record "BET FN Admeasurement Template";
        BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
    // AdmTemplColumnHead_LT: Record "Admeas. Column Template";
    begin
        Item.TestField("No.");
        BETFNSizeRunsAssigned.Reset();
        BETFNSizeRunsAssigned.SetRange("Item No.", Item."No.");
        if BETFNSizeRunsAssigned.Find('-') then
            repeat
                BETFNAdmeasProdDvlpmt.Reset();
                BETFNAdmeasProdDvlpmt.SetCurrentKey("Item No.", "Size Run");
                BETFNAdmeasProdDvlpmt.SetRange("Item No.", BETFNSizeRunsAssigned."Item No.");
                BETFNAdmeasProdDvlpmt.SetRange("Size Run", BETFNSizeRunsAssigned."Size Run");
                if not BETFNAdmeasProdDvlpmt.FindSet(true) then begin  // beterna FD 21.06.17
                    BETFNAdmeasProdDvlpmt.Reset();
                    BETFNAdmeasProdDvlpmt.Init();  // beterna FD 21.08.17
                    BETFNAdmeasProdDvlpmt."No." := '';  // beterna FD 21.06.17
                    BETFNAdmeasProdDvlpmt.Validate("Item No.", BETFNSizeRunsAssigned."Item No.");
                    BETFNAdmeasProdDvlpmt.Validate("Size Run", BETFNSizeRunsAssigned."Size Run");
                    // Holen der Spaltenvorlage aus dem Template...
                    // beterna FD 21.06.17...
                    BETFNAdmeasurementScale.Reset();
                    BETFNAdmeasurementScale.SetCurrentKey("Item No.", "Size Run");
                    BETFNAdmeasurementScale.SetRange("Item No.", BETFNSizeRunsAssigned."Item No.");
                    BETFNAdmeasurementScale.SetRange("Size Run", BETFNSizeRunsAssigned."Size Run");
                    BETFNAdmeasurementScale.SetRange("Active Version", true);
                    if BETFNAdmeasurementScale.FindFirst() then begin  // beterna FD 21.08.17
                        BETFNAdmeasProdDvlpmt."Admeasurement Scale No." := BETFNAdmeasurementScale."No.";
                        // ...beterna FD 21.06.17
                        BETFNAdmeasurementScale.TestField(BETFNAdmeasurementScale."Template Name");
                        BETFNAdmeasurementTemplate.Get(BETFNAdmeasurementScale."Template Name");
                        //AdmTempl_LT.TestField(AdmTempl_LT."Template Column Header");  // beterna FD 25.07.17
                        BETFNAdmeasProdDvlpmt."Gradin Reference Size" := BETFNAdmeasurementTemplate."Gradin Reference Size";  // beterna FD 21.06.17
                        BETFNAdmeasProdDvlpmt.Insert(true);  // beterna FD 21.06.17
                                                             //AdmTemplColumnHead_LT.Get(AdmTempl_LT."Template Column Header");  // beterna FD 25.07.17
                                                             //AdmeasProdDev_LT.Validate("Template Column Header",AdmTempl_LT."Template Column Header");  // beterna FD 25.07.17
                        BETFNAdmeasProdDvlpmt.Validate("Template Name", BETFNAdmeasurementScale."Template Name");
                        BETFNAdmeasProdDvlpmt.Modify();
                    end;  // beterna FD 21.08.17
                end;
            until BETFNSizeRunsAssigned.Next() = 0;
    end;

    /// <summary>
    /// Create new Admeasurement.
    /// </summary>
    /// <param name="ItemNo">Code[20].</param>
    /// <param name="SizeRun">Code[10].</param>
    /// <returns>Return value of type Code[20].</returns>
    procedure CreateNewAdmeasurement(ItemNo: Code[20]; SizeRun: Code[10]): Code[20]
    var
        BETFNAdmeasProdDvlpmt: Record "BET FN Admeas Prod Dvlpmt";
    begin
        // beterna FD 21.06.17
        if (ItemNo = '') or
           (SizeRun = '')
        then
            exit;

        BETFNAdmeasProdDvlpmt.Init();
        BETFNAdmeasProdDvlpmt."No." := '';
        BETFNAdmeasProdDvlpmt.Validate("Item No.", ItemNo);
        BETFNAdmeasProdDvlpmt.Validate("Size Run", SizeRun);
        BETFNAdmeasProdDvlpmt.Insert(true);

        exit(BETFNAdmeasProdDvlpmt."No.");
    end;

    /// <summary>
    /// Create New Recording.
    /// </summary>
    /// <param name="BETFNAdmeasProdDvlpmt">Record "BET FN Admeas Prod Dvlpmt".</param>
    /// <param name="Confirm">Boolean.</param>
    procedure CreateNewRecording(BETFNAdmeasProdDvlpmt: Record "BET FN Admeas Prod Dvlpmt"; Confirm: Boolean)
    var
        BETFNAdmeasProdRcdgHdr: Record "BET FN Admeas Prod Rcdg Hdr";
    begin
        // beterna FD 22.06.17
        if BETFNAdmeasProdRcdgHdr.CreateNewRecording(BETFNAdmeasProdDvlpmt, BETFNAdmeasProdRcdgHdr, Confirm) then
            if Confirm then begin
                BETFNAdmeasProdRcdgHdr.SetRecFilter();
                Page.Run(Page::"BET FN Admeasurement Prod Rcdg", BETFNAdmeasProdRcdgHdr);
            end;
    end;

    /// <summary>
    /// Transfer Template.
    /// </summary>
    /// <param name="BETFNAdmeasProdDvlpmt">VAR Record "BET FN Admeas Prod Dvlpmt".</param>
    procedure TransferTemplate(var BETFNAdmeasProdDvlpmt: Record "BET FN Admeas Prod Dvlpmt")
    var
        BETFNAdmeasProdDvlpmtLn: Record "BET FN Admeas Prod Dvlpmt Ln";
        BETFNAdmeasurementScaleLn: Record "BET FN Admeasurement Scale Ln";
        RecordRef: RecordRef;
        FieldRef: FieldRef;
        Value: Code[20];
        ColumNo: Integer;
        i: Integer;
        NextCounter: Integer;
    begin
        BETFNAdmeasProdDvlpmt.TestField("Admeasurement Scale No.");  // beterna FD 21.06.17

        ColumNo := 0;
        BETFNAdmeasurementScaleLn.Reset();
        BETFNAdmeasurementScaleLn.SetRange("Document No.", BETFNAdmeasProdDvlpmt."Admeasurement Scale No.");  // beterna FD 21.06.17
        BETFNAdmeasurementScaleLn.SetRange("Item No.", BETFNAdmeasProdDvlpmt."Item No.");
        BETFNAdmeasurementScaleLn.SetRange("Size Run", BETFNAdmeasProdDvlpmt."Size Run");
        BETFNAdmeasurementScaleLn.SetRange("Line Type", BETFNAdmeasurementScaleLn."Line Type"::Size);
        if BETFNAdmeasurementScaleLn.Find('-') then begin
            Clear(RecordRef);
            RecordRef.GetTable(BETFNAdmeasurementScaleLn);
            for i := BETFNAdmeasurementScaleLn.FieldNo("1") to BETFNAdmeasurementScaleLn.FieldNo("20") do begin
                FieldRef := RecordRef.Field(i);
                Value := FieldRef.Value();
                if UpperCase(Value) = UpperCase(BETFNAdmeasProdDvlpmt."Gradin Reference Size") then begin
                    ColumNo := i;
                    i := BETFNAdmeasurementScaleLn.FieldNo("20")
                end;
            end;
        end;

        // beterna FD 22.06.17...
        BETFNAdmeasurementScaleLn.SetRange("Line Type", BETFNAdmeasurementScaleLn."Line Type"::Admeasurement);
        if not BETFNAdmeasurementScaleLn.Find('-')
          or (ColumNo = 0)  // beterna FD 21.08.17
        then
            exit;

        BETFNAdmeasProdDvlpmtLn.Reset();
        BETFNAdmeasProdDvlpmtLn.SetRange("Document No.", BETFNAdmeasProdDvlpmt."No.");
        BETFNAdmeasProdDvlpmtLn.SetRange("Item No.", BETFNAdmeasProdDvlpmt."Item No.");
        BETFNAdmeasProdDvlpmtLn.SetRange("Size Run", BETFNAdmeasProdDvlpmt."Size Run");
        BETFNAdmeasProdDvlpmtLn.SetRange("Line Type", BETFNAdmeasProdDvlpmtLn."Line Type"::Admeasurement);
        BETFNAdmeasProdDvlpmtLn.DeleteAll();

        NextCounter := 10000;

        repeat
            BETFNAdmeasProdDvlpmtLn.Init();
            BETFNAdmeasProdDvlpmtLn."Document No." := BETFNAdmeasProdDvlpmt."No.";
            BETFNAdmeasProdDvlpmtLn.Validate("Item No.", BETFNAdmeasProdDvlpmt."Item No.");
            BETFNAdmeasProdDvlpmtLn.Validate("Size Run", BETFNAdmeasProdDvlpmt."Size Run");
            BETFNAdmeasProdDvlpmtLn.Validate("Line Type", BETFNAdmeasProdDvlpmtLn."Line Type"::Admeasurement);
            BETFNAdmeasProdDvlpmtLn."Line No." := NextCounter;
            NextCounter += 10000;
            BETFNAdmeasProdDvlpmtLn."Admeasurement Code" := BETFNAdmeasurementScaleLn."Admeasurement Code";
            BETFNAdmeasProdDvlpmtLn.Description := BETFNAdmeasurementScaleLn.Description;
            BETFNAdmeasProdDvlpmtLn."Template Name" := BETFNAdmeasurementScaleLn."Template Name";
            BETFNAdmeasProdDvlpmtLn."Template Line No." := BETFNAdmeasurementScaleLn."Template Line No.";
            BETFNAdmeasProdDvlpmtLn.Tolerance := BETFNAdmeasurementScaleLn.Tolerance;  // beterna FD 25.07.17

            Clear(RecordRef);
            RecordRef.GetTable(BETFNAdmeasurementScaleLn);
            FieldRef := RecordRef.Field(ColumNo);
            Value := FieldRef.Value();
            if Evaluate(BETFNAdmeasProdDvlpmtLn."Default Value", Value) then;

            BETFNAdmeasProdDvlpmtLn."Admeas. Scale No." := BETFNAdmeasurementScaleLn."Document No.";
            BETFNAdmeasProdDvlpmtLn."Admeas. Scale Line No." := BETFNAdmeasurementScaleLn."Line No.";
            BETFNAdmeasProdDvlpmtLn.Insert();
        until BETFNAdmeasurementScaleLn.Next() = 0;
        // ...beterna FD 22.06.17
    end;

    /// <summary>
    /// Set Template Column.
    /// </summary>
    /// <param name="BETFNAdmeasProdDvlpmt">VAR Record "BET FN Admeas Prod Dvlpmt".</param>
    procedure SetTemplateColumn(var BETFNAdmeasProdDvlpmt: Record "BET FN Admeas Prod Dvlpmt")
    var
        BETFNAdmeasProdDvlpmtLn: Record "BET FN Admeas Prod Dvlpmt Ln";
        BETFNAdmeasProdRcdgHdr: Record "BET FN Admeas Prod Rcdg Hdr";
        RecordRef: RecordRef;
        FieldRef: FieldRef;
        i: Integer;
    begin
        if BETFNAdmeasProdDvlpmtLn.Get(BETFNAdmeasProdDvlpmt."No.", BETFNAdmeasProdDvlpmtLn."Line Type"::Size, 10000) then
            // beterna FD 21.06.17
            BETFNAdmeasProdDvlpmtLn.Delete();
        // beterna FD 22.06.17...
        BETFNAdmeasProdRcdgHdr.Reset();
        BETFNAdmeasProdRcdgHdr.SetRange("Admeas. Prod. Dev. Doc. No.", BETFNAdmeasProdDvlpmt."No.");
        BETFNAdmeasProdRcdgHdr.SetRange(Status, BETFNAdmeasProdRcdgHdr.Status::Finished);
        // beterna FD 26.06.17
        if not BETFNAdmeasProdRcdgHdr.Find('-') then
            exit;

        BETFNAdmeasProdDvlpmtLn.Reset();
        BETFNAdmeasProdDvlpmtLn."Document No." := BETFNAdmeasProdDvlpmt."No.";
        BETFNAdmeasProdDvlpmtLn.Validate("Item No.", BETFNAdmeasProdDvlpmt."Item No.");
        BETFNAdmeasProdDvlpmtLn.Validate("Size Run", BETFNAdmeasProdDvlpmt."Size Run");
        BETFNAdmeasProdDvlpmtLn."Line Type" := BETFNAdmeasProdDvlpmtLn."Line Type"::Size;
        BETFNAdmeasProdDvlpmtLn."Line No." := 10000;
        BETFNAdmeasProdDvlpmtLn.Insert(true);

        Clear(RecordRef);
        BETFNAdmeasProdDvlpmtLn.SetRecFilter();
        RecordRef.GetTable(BETFNAdmeasProdDvlpmtLn);
        i := 100;

        repeat
            i += 1;
            FieldRef := RecordRef.Field(i);
            FieldRef.Value := Format(BETFNAdmeasProdRcdgHdr."Recording No.");
        until (BETFNAdmeasProdRcdgHdr.Next() = 0) or (i > 221);

        RecordRef.Modify();

    end;

    /// <summary>
    /// Set Status.
    /// </summary>
    /// <param name="BETFNAdmeasProdDvlpmt">VAR Record "BET FN Admeas Prod Dvlpmt".</param>
    /// <param name="StatusParam">Option Open,Released.</param>
    procedure SetStatus(var BETFNAdmeasProdDvlpmt: Record "BET FN Admeas Prod Dvlpmt"; StatusParam: Option Open,Released)
    var
        CannotBeReleasedErr: Label '%1 %2 cannot be released, because of existing open recordings.', Comment = '%1, %2';
    begin
        // beterna FD 22.06.17...
        if StatusParam = StatusParam::Released then
            if not CheckOpenRecordings(BETFNAdmeasProdDvlpmt) then
                Error(CannotBeReleasedErr, TableCaption(), BETFNAdmeasProdDvlpmt."No.");
        // ...beterna FD 22.06.17

        BETFNAdmeasProdDvlpmt.Validate(Status, StatusParam);
    end;

    /// <summary>
    /// Copy values on same record.
    /// </summary>
    /// <param name="BETFNAdmeasProdDvlpmt">Record "BET FN Admeas Prod Dvlpmt".</param>
    procedure CopyValuesOnSameRecord(BETFNAdmeasProdDvlpmt: Record "BET FN Admeas Prod Dvlpmt")
    var
        BETFNAdmeasProdDvlpmtLn2: Record "BET FN Admeas Prod Dvlpmt Ln";
        BETFNAdmeasProdDvlpmtLn: Record "BET FN Admeas Prod Dvlpmt Ln";
        CopyValues: Page "BET FN Copy Values";
        RecordRef: RecordRef;
        FieldRef: FieldRef;
        FromColumn: Code[20];
        ToColumn: Code[20];
        Value: Code[20];
        i: Integer;
        j: Integer;
        k: Integer;
    begin
        if BETFNAdmeasProdDvlpmt."Template Column Header" = '' then
            exit;

        Clear(CopyValues);
        CopyValues.LookupMode(true);
        CopyValues.TransferTemplateColumnHeader(BETFNAdmeasProdDvlpmt."Template Column Header");
        if CopyValues.RunModal() = Action::LookupOK then begin
            CopyValues.GetTemplateColumnLines(FromColumn, ToColumn);
            if (FromColumn = '') or (ToColumn = '') then
                exit;
        end else
            exit;

        if not BETFNAdmeasProdDvlpmtLn.Get(BETFNAdmeasProdDvlpmt."No.", BETFNAdmeasProdDvlpmtLn."Line Type"::Size, 10000) then
            // beterna FD 21.06.17
            exit;

        j := 0;
        k := 0;
        Clear(RecordRef);
        RecordRef.GetTable(BETFNAdmeasProdDvlpmtLn);
        for i := 101 to 120 do begin
            FieldRef := RecordRef.Field(i);
            Value := FieldRef.Value();
            if Value = FromColumn then
                j := i;
            if Value = ToColumn then
                k := i;
        end;

        if (j = 0) or (k = 0) then
            exit;

        BETFNAdmeasProdDvlpmtLn2.Reset();
        BETFNAdmeasProdDvlpmtLn2.SetRange("Document No.", BETFNAdmeasProdDvlpmt."No.");
        // beterna FD 21.06.17
        BETFNAdmeasProdDvlpmtLn2.SetRange("Line Type", BETFNAdmeasProdDvlpmtLn2."Line Type"::Admeasurement);
        if BETFNAdmeasProdDvlpmtLn2.Find('-') then
            repeat
                Clear(RecordRef);
                RecordRef.GetTable(BETFNAdmeasProdDvlpmtLn2);
                FieldRef := RecordRef.Field(j);
                Value := FieldRef.Value();

                FieldRef := RecordRef.Field(k);
                FieldRef.Validate(Value);

                RecordRef.Modify();
            until BETFNAdmeasProdDvlpmtLn2.Next() = 0;

    end;

    local procedure CheckOpenRecordings(BETFNAdmeasProdDvlpmt: Record "BET FN Admeas Prod Dvlpmt"): Boolean
    var
        BETFNAdmeasProdRcdgHdr: Record "BET FN Admeas Prod Rcdg Hdr";
    begin
        BETFNAdmeasProdRcdgHdr.Reset();
        BETFNAdmeasProdRcdgHdr.SetRange("Admeas. Prod. Dev. Doc. No.", BETFNAdmeasProdDvlpmt."No.");
        BETFNAdmeasProdRcdgHdr.SetRange(Status, BETFNAdmeasProdRcdgHdr.Status::Open);
        if not BETFNAdmeasProdRcdgHdr.IsEmpty() then
            exit(false);

        exit(true);
    end;

    /// <summary>
    /// Update Overwatch.
    /// </summary>
    /// <param name="BETFNAdmeasProdDvlpmt">VAR Record "BET FN Admeas Prod Dvlpmt".</param>
    procedure UpdateOverwatch(var BETFNAdmeasProdDvlpmt: Record "BET FN Admeas Prod Dvlpmt")
    begin
        // beterna FD 22.06.17
        TransferTemplate(BETFNAdmeasProdDvlpmt);
        SetTemplateColumn(BETFNAdmeasProdDvlpmt);
        GetValues(BETFNAdmeasProdDvlpmt);
    end;



    local procedure GetValues(var BETFNAdmeasProdDvlpmt: Record "BET FN Admeas Prod Dvlpmt")
    var
        BETFNAdmeasProdDvlpmtLnMeasuereLine: Record "BET FN Admeas Prod Dvlpmt Ln";
        BETFNAdmeasProdDvlpmtLnSizeLine: Record "BET FN Admeas Prod Dvlpmt Ln";
        BETFNAdmeasProdRcdgLn: Record "BET FN Admeas Prod Rcdg Ln";
        RecordRefMeasure: RecordRef;
        RecordRefValue: RecordRef;
        RecordRefSize: RecordRef;
        FieldRef: FieldRef;
        DecBuffer: Decimal;
        ColumnNo: Integer;
        FieldNo: Integer;
        IntBuffer: Integer;
        SizeIndex: Integer;
    begin
        // beterna FD 22.06.17
        BETFNAdmeasProdDvlpmt.TestField("Gradin Reference Size");

        BETFNAdmeasProdDvlpmtLnSizeLine.Reset();
        BETFNAdmeasProdDvlpmtLnSizeLine.SetRange("Document No.", BETFNAdmeasProdDvlpmt."No.");
        BETFNAdmeasProdDvlpmtLnSizeLine.SetRange("Line Type", BETFNAdmeasProdDvlpmtLnSizeLine."Line Type"::Size);
        if not BETFNAdmeasProdDvlpmtLnSizeLine.FindFirst() then
            exit;

        RecordRefSize.GetTable(BETFNAdmeasProdDvlpmtLnSizeLine);

        BETFNAdmeasProdDvlpmtLnMeasuereLine.Reset();
        BETFNAdmeasProdDvlpmtLnMeasuereLine.SetRange("Document No.", BETFNAdmeasProdDvlpmt."No.");
        BETFNAdmeasProdDvlpmtLnMeasuereLine.SetRange("Line Type", BETFNAdmeasProdDvlpmtLnMeasuereLine."Line Type"::Admeasurement);
        if BETFNAdmeasProdDvlpmtLnMeasuereLine.FindSet(true) then
            repeat
                RecordRefMeasure.GetTable(BETFNAdmeasProdDvlpmtLnMeasuereLine);
                Clear(FieldNo);
                for FieldNo := BETFNAdmeasProdDvlpmtLnMeasuereLine.FieldNo("1") to BETFNAdmeasProdDvlpmtLnMeasuereLine.FieldNo("20") do begin
                    Clear(IntBuffer);
                    if not Evaluate(IntBuffer, Format(RecordRefSize.Field(FieldNo))) then
                        IntBuffer := 0;

                    Clear(ColumnNo);
                    BETFNAdmeasProdRcdgLn.Reset();
                    BETFNAdmeasProdRcdgLn.SetRange("Admeas. Prod. Dev. Doc. No.", BETFNAdmeasProdDvlpmt."No.");
                    BETFNAdmeasProdRcdgLn.SetRange("Recording No.", IntBuffer);
                    BETFNAdmeasProdRcdgLn.SetRange("Line Type", BETFNAdmeasProdRcdgLn."Line Type"::Size);
                    if BETFNAdmeasProdRcdgLn.FindFirst() then begin
                        Clear(RecordRefValue);
                        RecordRefValue.GetTable(BETFNAdmeasProdRcdgLn);
                        Clear(SizeIndex);
                        for SizeIndex := BETFNAdmeasProdRcdgLn.FieldNo("Size 1") to BETFNAdmeasProdRcdgLn.FieldNo("Size 20") do
                            if Format(RecordRefValue.Field(SizeIndex)) = BETFNAdmeasProdDvlpmt."Gradin Reference Size" then begin
                                ColumnNo := SizeIndex;
                                SizeIndex := BETFNAdmeasProdRcdgLn.FieldNo("Size 20")
                            end;
                    end;

                    if ColumnNo <> 0 then begin
                        BETFNAdmeasProdRcdgLn.Reset();
                        BETFNAdmeasProdRcdgLn.SetRange("Admeas. Prod. Dev. Doc. No.", BETFNAdmeasProdDvlpmt."No.");
                        BETFNAdmeasProdRcdgLn.SetRange("Recording No.", IntBuffer);
                        BETFNAdmeasProdRcdgLn.SetRange("Line Type", BETFNAdmeasProdRcdgLn."Line Type"::Admeasurement);
                        BETFNAdmeasProdRcdgLn.SetRange("Admeas. Scale No.", BETFNAdmeasProdDvlpmtLnMeasuereLine."Admeas. Scale No.");
                        BETFNAdmeasProdRcdgLn.SetRange("Admeas. Scale Line No.", BETFNAdmeasProdDvlpmtLnMeasuereLine."Admeas. Scale Line No.");
                        if BETFNAdmeasProdRcdgLn.FindFirst() then begin
                            Clear(RecordRefValue);
                            RecordRefValue.GetTable(BETFNAdmeasProdRcdgLn);

                            //Gemessener Wert
                            FieldRef := RecordRefMeasure.Field(FieldNo);
                            FieldRef.Value := Format(RecordRefValue.Field(ColumnNo));

                            //Differenz
                            FieldRef := RecordRefMeasure.Field(FieldNo + 100);
                            if not Evaluate(DecBuffer, Format(RecordRefValue.Field(ColumnNo + 100))) then
                                DecBuffer := 0;
                            FieldRef.Value := DecBuffer;
                        end;
                    end;
                end;

                RecordRefMeasure.SetTable(BETFNAdmeasProdDvlpmtLnMeasuereLine);
                BETFNAdmeasProdDvlpmtLnMeasuereLine.Modify();
            until BETFNAdmeasProdDvlpmtLnMeasuereLine.Next() = 0;
    end;
}

