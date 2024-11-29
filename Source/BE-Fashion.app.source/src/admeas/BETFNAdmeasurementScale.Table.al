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
    DrillDownPageId = "BET FN Admeasurement Scale Lt";
    LookupPageId = "BET FN Admeasurement Scale Lt";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
            ToolTip = 'Specifies the Item No.';
            trigger OnValidate()
            begin
                if ItemGlobal.Get("Item No.") then
                    Description := ItemGlobal.Description;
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
            Description = 'beterna FD 21.06.17 Length 30->50';
            ToolTip = 'Specifies the Description.';
        }
        field(4; "Template Name"; Code[10])
        {
            Caption = 'Template Name';
            TableRelation = "BET FN Admeasurement Template"."Template Name" where("Gradin Size Run" = field("Size Run"));
            ToolTip = 'Specifies the Template Name.';
            trigger OnValidate()
            begin
                TransferTemplate(Rec);
            end;
        }
        field(5; "Template Description"; Text[50])
        {

            CalcFormula = lookup("BET FN Admeasurement Template".Description where("Template Name" = field("Template Name")));
            Caption = 'Template Description';
            Description = 'beterna FD 21.06.17 Length 30->50';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Template Description.';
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

            CalcFormula = lookup("BET FN Admeasurement Template"."Gradin Reference Size" where("Template Name" = field("Template Name")));
            Caption = 'Gradin Reference Size';
            Editable = false;
            FieldClass = FlowField;
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Gradin Size Run"));
            ToolTip = 'Specifies the Gradin Reference Size.';
        }
        field(8; Status; Option)
        {
            Caption = 'Status';
            Editable = false;
            OptionCaption = 'Open,Released';
            OptionMembers = Open,Released;
            ToolTip = 'Specifies the Status.';
        }
        field(9; "No."; Code[20])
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
        field(10; "No. Series"; Code[20])
        {
            Caption = 'No. Series';
            Description = 'beterna FD 21.06.17, beterna CLI 15.08.19 #1334 Code10 > Code20';
            TableRelation = "No. Series";
        }
        field(11; "Active Version"; Boolean)
        {
            Caption = 'Active Version';
            Description = 'beterna FD 21.06.17';
            ToolTip = 'Specifies the Active Version.';
        }
        field(12; "Version No."; Integer)
        {
            Caption = 'Version No.';
            Description = 'beterna FD 21.06.17';
            Editable = false;
            MinValue = 1;
            ToolTip = 'Specifies the Version No.';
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
            ToolTip = 'Specifies the Last Modified User.';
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
        field(17; Picture; Blob)
        {
            Caption = 'Picture';
            Description = 'BEDAV USC 30.08.13';
            Subtype = Bitmap;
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
        BETFNAdmeasurementScale: Record "BET FN Admeasurement Scale";
        BETFNFashionDocumentMgt: Codeunit "BET FN Fashion Document Mgt";
        RecordRef: RecordRef;
    begin
        TestStatusOpen();
        BETFNAdmeasurementScaleLnGlobal.Reset();
        BETFNAdmeasurementScaleLnGlobal.SetRange("Document No.", "No.");  // beterna FD 21.06.17
        if BETFNAdmeasurementScaleLnGlobal.Find('-') then
            BETFNAdmeasurementScaleLnGlobal.DeleteAll();

        BETFNAdmeasurementScaleTxtGlobal.Reset();
        BETFNAdmeasurementScaleTxtGlobal.SetRange("Document No.", "No.");  // beterna FD 21.06.17
        if BETFNAdmeasurementScaleTxtGlobal.Find('-') then
            BETFNAdmeasurementScaleTxtGlobal.DeleteAll();

        RecordRef.GetTable(Rec);
        BETFNFashionDocumentMgt.RemoveDocumentsEx(RecordRef, false);

        // beterna FD 23.06.17...
        if "Active Version" then begin
            BETFNAdmeasurementScale.Reset();
            BETFNAdmeasurementScale.SetCurrentKey("Item No.", "Size Run", "Version No.");
            BETFNAdmeasurementScale.SetRange("Item No.", "Item No.");
            BETFNAdmeasurementScale.SetRange("Size Run", "Size Run");
            BETFNAdmeasurementScale.SetFilter("No.", '<>%1', "No.");
            BETFNAdmeasurementScale.LockTable();
            if BETFNAdmeasurementScale.FindLast() then begin
                BETFNAdmeasurementScale."Active Version" := true;
                BETFNAdmeasurementScale.Modify();
            end;
        end;
        // ...beterna FD 23.06.17
    end;

    trigger OnInsert()
    var
        BETFNAdmeasurementScale: Record "BET FN Admeasurement Scale";
    begin
        // beterna FD 21.06.17...
        if "No." = '' then begin
            if NoSeries.AreRelated(GetNoSeriesCode(), xRec."No. Series") then
                "No. Series" := xRec."No. Series"
            else
                "No. Series" := GetNoSeriesCode();
            "No." := NoSeries.GetNextNo("No. Series", WorkDate());
        end;

        BETFNAdmeasurementScale.Reset();
        BETFNAdmeasurementScale.SetCurrentKey("Item No.", "Size Run", "Version No.");
        BETFNAdmeasurementScale.SetRange("Item No.", "Item No.");
        BETFNAdmeasurementScale.SetRange("Size Run", "Size Run");
        if BETFNAdmeasurementScale.FindLast() then
            "Version No." := BETFNAdmeasurementScale."Version No." + 1
        else
            "Version No." := 1;
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

    var
        BETFNAdmeasurementScaleLnGlobal: Record "BET FN Admeasurement Scale Ln";
        BETFNAdmeasurementScaleTxtGlobal: Record "BET FN Admeasurement Scale Txt";
        BETFNPDMSetupGlobal: Record "BET FN PDM Setup";
        ItemGlobal: Record Item;
        NoSeries: Codeunit "No. Series";
        StatusCheckSuspended: Boolean;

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
    /// Test Status Open.
    /// </summary>
    procedure TestStatusOpen()
    begin
        OnBeforeTestStatusOpen(Rec, xRec, CurrFieldNo);

        if StatusCheckSuspended then
            exit;

        TestField(Status, Status::Open);

        OnAfterTestStatusOpen(Rec);
    end;

    /// <summary>
    /// Test No Series.
    /// </summary>
    procedure TestNoSeries()
    var
        BETFNHelpersSetup: Codeunit "BET FN Helpers - Setup";
    begin
        // beterna FD 21.06.17
        BETFNPDMSetupGlobal.Get();
        if BETFNPDMSetupGlobal."Admeasurement Scale Nos." = '' then
            BETFNHelpersSetup.TestSetupFields(Database::"BET FN PDM Setup", BETFNPDMSetupGlobal.FieldNo("Admeasurement Scale Nos."));
    end;

    /// <summary>
    /// Get No Series Code.
    /// </summary>
    /// <returns>Return value of type Code[20].</returns>
    procedure GetNoSeriesCode(): Code[20]
    begin
        // beterna FD 21.06.17
        TestNoSeries();
        exit(BETFNPDMSetupGlobal."Admeasurement Scale Nos.");
    end;

    /// <summary>
    /// Create Admeasurement.
    /// </summary>
    /// <param name="Item">Record Item.</param>
    procedure CreateAdmeasurement(Item: Record Item)
    var
        BETFNAdmeasurementScale: Record "BET FN Admeasurement Scale";
        BETFNSizeRunsAssigned: Record "BET FN Size Runs Assigned";
    begin
        Item.TestField("No.");
        BETFNSizeRunsAssigned.Reset();
        BETFNSizeRunsAssigned.SetRange("Item No.", Item."No.");
        if BETFNSizeRunsAssigned.Find('-') then
            repeat
                // beterna FD 21.06.17...
                BETFNAdmeasurementScale.Reset();
                BETFNAdmeasurementScale.SetCurrentKey("Item No.", "Size Run");
                BETFNAdmeasurementScale.SetRange("Item No.", BETFNSizeRunsAssigned."Item No.");
                BETFNAdmeasurementScale.SetRange("Size Run", BETFNSizeRunsAssigned."Size Run");
                if not BETFNAdmeasurementScale.FindSet(true) then begin
                    BETFNAdmeasurementScale.Reset();
                    BETFNAdmeasurementScale.Init();
                    BETFNAdmeasurementScale."No." := '';
                    BETFNAdmeasurementScale.Validate("Item No.", BETFNSizeRunsAssigned."Item No.");
                    BETFNAdmeasurementScale.Validate("Size Run", BETFNSizeRunsAssigned."Size Run");
                    BETFNAdmeasurementScale."Active Version" := true;
                    BETFNAdmeasurementScale.Insert(true);
                end;
            // ...beterna FD 21.06.17
            until BETFNSizeRunsAssigned.Next() = 0;
    end;

    /// <summary>
    /// Create New Version.
    /// </summary>
    /// <param name="BETFNAdmeasurementScaleOld">VAR Record "BET FN Admeasurement Scale".</param>
    procedure CreateNewVersion(var BETFNAdmeasurementScaleOld: Record "BET FN Admeasurement Scale")
    var
        BETFNAdmeasurementScale: Record "BET FN Admeasurement Scale";
        BETFNAdmeasurementScaleLn: Record "BET FN Admeasurement Scale Ln";
        BETFNAdmeasurementScaleLnOld: Record "BET FN Admeasurement Scale Ln";
        BETFNAdmeasurementScaleTxt: Record "BET FN Admeasurement Scale Txt";
        BETFNAdmeasurementScaleTxtOld: Record "BET FN Admeasurement Scale Txt";
        ConfirmManagement: Codeunit "Confirm Management";
        DoYouWantToCreateNewActiveVersionQst: Label 'Do you really want to create a new active version of %1 %2 %3?', Comment = '%1, %2, %3';
        VersionIsCurrentlyActiveVersionMsg: Label 'Version %1 of %2 %3 %4 ist the currently the active version.', Comment = '%1, %2, %3, %4';
    begin
        // beterna FD 21.06.17
        BETFNAdmeasurementScaleOld.TestField("Active Version", true);  // beterna FD 23.06.17

        if not ConfirmManagement.GetResponse(StrSubstNo(DoYouWantToCreateNewActiveVersionQst, BETFNAdmeasurementScaleOld.TableCaption(), BETFNAdmeasurementScaleOld."Item No.", BETFNAdmeasurementScaleOld."Size Run"), false) then
            exit;

        BETFNAdmeasurementScale.Init();
        BETFNAdmeasurementScale.TransferFields(BETFNAdmeasurementScaleOld);
        BETFNAdmeasurementScale."No." := '';
        BETFNAdmeasurementScale.Insert(true);

        BETFNAdmeasurementScaleLnOld.Reset();
        BETFNAdmeasurementScaleLnOld.SetRange("Document No.", BETFNAdmeasurementScaleOld."No.");
        if BETFNAdmeasurementScaleLnOld.Find('-') then
            repeat
                BETFNAdmeasurementScaleLn.Init();
                BETFNAdmeasurementScaleLn.TransferFields(BETFNAdmeasurementScaleLnOld);
                BETFNAdmeasurementScaleLn."Document No." := BETFNAdmeasurementScale."No.";
                BETFNAdmeasurementScaleLn.Insert();
            until BETFNAdmeasurementScaleLnOld.Next() = 0;

        BETFNAdmeasurementScaleTxtOld.Reset();
        BETFNAdmeasurementScaleTxtOld.SetRange("Document No.", BETFNAdmeasurementScaleOld."No.");
        if BETFNAdmeasurementScaleTxtOld.Find('-') then
            repeat
                BETFNAdmeasurementScaleTxt.Init();
                BETFNAdmeasurementScaleTxt.TransferFields(BETFNAdmeasurementScaleTxtOld);
                BETFNAdmeasurementScaleTxt."Document No." := BETFNAdmeasurementScale."No.";
                BETFNAdmeasurementScaleTxt.Insert();
            until BETFNAdmeasurementScaleTxtOld.Next() = 0;

        BETFNAdmeasurementScaleOld."Active Version" := false;
        BETFNAdmeasurementScaleOld.Modify();

        BETFNAdmeasurementScaleOld.Get(BETFNAdmeasurementScale."No."); //Neuen Datensatz auf Karte anzeigen
        Message(VersionIsCurrentlyActiveVersionMsg, BETFNAdmeasurementScale."Version No.", BETFNAdmeasurementScaleOld.TableCaption(), BETFNAdmeasurementScaleOld."Item No.", BETFNAdmeasurementScaleOld."Size Run");
    end;

    /// <summary>
    /// Transfer Template.
    /// </summary>
    /// <param name="BETFNAdmeasurementScale">VAR Record "BET FN Admeasurement Scale".</param>
    procedure TransferTemplate(var BETFNAdmeasurementScale: Record "BET FN Admeasurement Scale")
    var
        BETFNAdmeasurementScaleLn: Record "BET FN Admeasurement Scale Ln";
        BETFNAdmeasurementTemplate: Record "BET FN Admeasurement Template";
        BETFNAdmeasurementTmpltLn: Record "BET FN Admeasurement Tmplt Ln";
        BETFNAdmeasurementTmpltLnSize: Record "BET FN Admeasurement Tmplt Ln";
        ItemVariant: Record "Item Variant";
        ConfirmManagement: Codeunit "Confirm Management";
        RecordRef: RecordRef;
        RecordRefSize: RecordRef;
        RecordRefTemplate: RecordRef;
        FieldRef: FieldRef;
        CodeBuffer: Code[10];
        FieldIndex: Integer;
        i: Integer;
        NextCounter: Integer;
        DeleteAndReplaceLinesQst: Label 'Admeasurement Scale Lines already exist. Do you want to delete and replace them by the template?';
        TemplateNotSuitableErr: Label 'Template is not suitable. %1 %2 for item %3 does not exist.', Comment = '%1, %2, %3';
    begin
        if BETFNAdmeasurementScale."Template Name" = '' then
            exit;

        // beterna FD 26.06.17...
        BETFNAdmeasurementTemplate.Get(BETFNAdmeasurementScale."Template Name");
        BETFNAdmeasurementTemplate.TestField("Gradin Size Run");
        BETFNAdmeasurementTemplate.TestField("Gradin Reference Size");

        ItemVariant.Reset();
        ItemVariant.SetCurrentKey("Item No.", "BET FN Size Run", "BET FN Size", "BET FN Colour");
        ItemVariant.SetRange("Item No.", BETFNAdmeasurementScale."Item No.");
        ItemVariant.SetRange("BET FN Size Run", BETFNAdmeasurementTemplate."Gradin Size Run");
        ItemVariant.SetRange("BET FN Size", BETFNAdmeasurementTemplate."Gradin Reference Size");
        if ItemVariant.IsEmpty() then
            Error(TemplateNotSuitableErr, BETFNAdmeasurementTemplate.FieldCaption("Gradin Reference Size"), BETFNAdmeasurementTemplate."Gradin Reference Size", BETFNAdmeasurementScale."Item No.");
        // ...beterna FD 26.06.17

        BETFNAdmeasurementTmpltLn.Reset();
        BETFNAdmeasurementTmpltLn.SetRange("Template Name", BETFNAdmeasurementScale."Template Name");
        if not BETFNAdmeasurementTmpltLn.Find('-') then begin
            if ConfirmManagement.GetResponse(DeleteAndReplaceLinesQst, false) then begin
                BETFNAdmeasurementScaleLn.Reset();
                BETFNAdmeasurementScaleLn.SetRange("Document No.", BETFNAdmeasurementScale."No.");
                BETFNAdmeasurementScaleLn.DeleteAll();
            end;
            exit;
        end;

        // ...beterna FD 23.06.17
        BETFNAdmeasurementTmpltLnSize.Reset();
        BETFNAdmeasurementTmpltLnSize.SetRange("Template Name", BETFNAdmeasurementScale."Template Name");
        BETFNAdmeasurementTmpltLnSize.SetRange("Line Type", BETFNAdmeasurementTmpltLnSize."Line Type"::Size);
        if not BETFNAdmeasurementTmpltLnSize.FindFirst() then begin
            if ConfirmManagement.GetResponse(DeleteAndReplaceLinesQst, false) then begin
                BETFNAdmeasurementScaleLn.Reset();
                BETFNAdmeasurementScaleLn.SetRange("Document No.", BETFNAdmeasurementScale."No.");
                BETFNAdmeasurementScaleLn.DeleteAll();
            end;
            exit;
        end;

        RecordRefSize.GetTable(BETFNAdmeasurementTmpltLnSize);
        // ...beterna FD 23.06.17

        BETFNAdmeasurementScaleLn.Reset();
        BETFNAdmeasurementScaleLn.SetRange("Document No.", BETFNAdmeasurementScale."No.");  // beterna FD 21.06.17
        BETFNAdmeasurementScaleLn.SetRange("Line Type", BETFNAdmeasurementScaleLn."Line Type"::Admeasurement);
        if not BETFNAdmeasurementScaleLn.IsEmpty() then
            if ConfirmManagement.GetResponse(DeleteAndReplaceLinesQst, false) then begin
                BETFNAdmeasurementScaleLn.SetRange("Line Type");  // beterna FD 23.06.17
                BETFNAdmeasurementScaleLn.DeleteAll();
            end else
                exit;

        NextCounter := 10000;

        repeat
            Clear(BETFNAdmeasurementScaleLn);
            BETFNAdmeasurementScaleLn.Reset();
            BETFNAdmeasurementScaleLn."Document No." := BETFNAdmeasurementScale."No.";  // beterna FD 21.06.17
            BETFNAdmeasurementScaleLn.Validate("Item No.", BETFNAdmeasurementScale."Item No.");
            BETFNAdmeasurementScaleLn.Validate("Size Run", BETFNAdmeasurementScale."Size Run");
            BETFNAdmeasurementScaleLn.Validate("Line Type", BETFNAdmeasurementTmpltLn."Line Type");  // beterna FD 23.06.17
            BETFNAdmeasurementScaleLn."Line No." := NextCounter;
            NextCounter := NextCounter + 10000;
            BETFNAdmeasurementScaleLn."Admeasurement Code" := BETFNAdmeasurementTmpltLn."Admeasurement Code";
            BETFNAdmeasurementScaleLn.Description := BETFNAdmeasurementTmpltLn."Admeasurement Description";
            BETFNAdmeasurementScaleLn."Template Name" := BETFNAdmeasurementTmpltLn."Template Name";
            BETFNAdmeasurementScaleLn."Template Line No." := BETFNAdmeasurementTmpltLn."Line No.";
            BETFNAdmeasurementScaleLn.Tolerance := BETFNAdmeasurementTmpltLn.Tolerance;  // beterna FD 25.07.17
            BETFNAdmeasurementScaleLn.Insert();

            // beterna FD 23.06.17...
            RecordRefTemplate.GetTable(BETFNAdmeasurementTmpltLn);
            RecordRef.GetTable(BETFNAdmeasurementScaleLn);
            i := BETFNAdmeasurementScaleLn.FieldNo("1");
            Clear(FieldIndex);
            for FieldIndex := BETFNAdmeasurementTmpltLn.FieldNo("Gradin Size 1") to BETFNAdmeasurementTmpltLn.FieldNo("Gradin Size 20") do begin
                CodeBuffer := Format(RecordRefSize.Field(FieldIndex));
                if CodeBuffer <> '' then begin
                    ItemVariant.Reset();
                    ItemVariant.SetRange("Item No.", BETFNAdmeasurementScale."Item No.");
                    ItemVariant.SetRange("BET FN Size Run", BETFNAdmeasurementScale."Size Run");
                    ItemVariant.SetRange("BET FN Size", CodeBuffer);
                    if not ItemVariant.IsEmpty() then
                        if RecordRef.FieldExist(i) then begin
                            FieldRef := RecordRef.Field(i);
                            FieldRef.Validate(Format(RecordRefTemplate.Field(FieldIndex)));
                            i += 1;
                        end;
                end;
            end;
            RecordRef.SetTable(BETFNAdmeasurementScaleLn);
            // ...beterna FD 23.06.17

            BETFNAdmeasurementScaleLn.Modify();
        until BETFNAdmeasurementTmpltLn.Next() = 0;
    end;

    /// <summary>
    /// Set Status.
    /// </summary>
    /// <param name="BETFNAdmeasurementScale">VAR Record "BET FN Admeasurement Scale".</param>
    /// <param name="StatusParam">Option Open,Released.</param>
    procedure SetStatus(var BETFNAdmeasurementScale: Record "BET FN Admeasurement Scale"; StatusParam: Option Open,Released)
    begin
        BETFNAdmeasurementScale.Validate(Status, StatusParam);
    end;

    /// <summary>
    /// Get Suspended Status Check.
    /// </summary>
    /// <returns>Return value of type Boolean.</returns>
    procedure GetSuspendedStatusCheck(): Boolean
    begin
        exit(StatusCheckSuspended);
    end;

    /// <summary>
    /// Suspend Status Check.
    /// </summary>
    /// <param name="Suspend">Boolean.</param>
    procedure SuspendStatusCheck(Suspend: Boolean)
    begin
        StatusCheckSuspended := Suspend;
    end;

    [IntegrationEvent(true, false)]
    local procedure OnBeforeTestStatusOpen(var BETFNAdmeasurementScale: Record "BET FN Admeasurement Scale"; xBETFNAdmeasurementScale: Record "BET FN Admeasurement Scale"; CallingFieldNo: Integer)
    begin
    end;

    [IntegrationEvent(true, false)]
    local procedure OnAfterTestStatusOpen(var BETFNAdmeasurementScale: Record "BET FN Admeasurement Scale")
    begin
    end;
}
