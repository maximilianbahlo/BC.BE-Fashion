/// <summary>
/// [admeas]
/// Modules: 
/// </summary>
table 5138697 "BET FN Admeasurement Template"
{
    // BEDAV USC 30.08.13 Feld 50000 Picture angelegt, wird nur für Bildanzeige aus Attachements genutzt
    // beterna FD 23.06.17  - Erneuerung Größenspeicherung, falls Änderung von Größengängen eintritt
    //                      - ermöglicht das gezielte Erstellen von Maßtabellen mit den verwendeten Größen des Artikels

    Caption = 'Admeasurement Template';
    DrillDownPageId = "BET FN Admeasurement Tmplt Lt";
    LookupPageId = "BET FN Admeasurement Tmplt Lt";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Template Name"; Code[10])
        {
            Caption = 'Template Name';
            NotBlank = true;
            ToolTip = 'Specifies the Template Name.';
        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
            Description = 'beterna FD 21.06.17 Length 30 -> 50';
            ToolTip = 'Specifies the Description.';
        }
        field(3; "Gradin Size Run"; Code[10])
        {
            Caption = 'Gradin Size Run';
            TableRelation = "BET FN Size Runs Total";
            ToolTip = 'Specifies the Gradin Size Run.';
            trigger OnValidate()
            begin
                CheckGradinReferenceSize(Rec);
                CreateSizeLine(Rec);  // beterna FD 23.06.17
                ClearLines(Rec);
            end;
        }
        field(4; "Gradin Reference Size"; Code[10])
        {
            Caption = 'Gradin Reference Size';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Gradin Size Run"));
            ToolTip = 'Specifies the Gradin Reference Size.';
            trigger OnValidate()
            begin
                CreateSizeLine(Rec);  // beterna FD 23.06.17
                ClearLines(Rec);
            end;
        }
        field(5; "Template Column Header"; Code[10])
        {
            Caption = 'Template Column Header';
            TableRelation = "BET FN Admeasurement Col Tmplt".Code;
        }
        field(6; Picture; Blob)
        {
            Caption = 'Picture';
            Description = 'BEDAV USC 30.08.13';
            Subtype = Bitmap;
        }
    }

    keys
    {
        key(Key1; "Template Name")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        BETFNAdmeasurementTmpltLn: Record "BET FN Admeasurement Tmplt Ln";
    begin
        BETFNAdmeasurementTmpltLn.Reset();
        BETFNAdmeasurementTmpltLn.SetRange("Template Name", "Template Name");
        BETFNAdmeasurementTmpltLn.DeleteAll(true);
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

    /// <summary>
    /// Clear Lines.
    /// </summary>
    /// <param name="BETFNAdmeasurementTemplate">Record "BET FN Admeasurement Template".</param>
    procedure ClearLines(BETFNAdmeasurementTemplate: Record "BET FN Admeasurement Template")
    var
        BETFNAdmeasurementTmpltLn: Record "BET FN Admeasurement Tmplt Ln";
        ConfirmManagement: Codeunit "Confirm Management";
        RecordRef: RecordRef;
        FieldRef: FieldRef;
        i: Integer;
        CancelledByUserRequestErr: Label 'Canceled by user request.';
        RemoveAllValuesQst: Label 'There are lines. All values will be removed. Do you want to continue?';
    begin
        if BETFNAdmeasurementTemplate."Template Name" = '' then
            exit;
        BETFNAdmeasurementTmpltLn.Reset();
        BETFNAdmeasurementTmpltLn.SetRange("Template Name", BETFNAdmeasurementTemplate."Template Name");
        BETFNAdmeasurementTmpltLn.SetRange("Line Type", BETFNAdmeasurementTmpltLn."Line Type"::Admeasurement);  // beterna FD 23.06.17
        if BETFNAdmeasurementTmpltLn.Find('-') then begin
            if not ConfirmManagement.GetResponse(RemoveAllValuesQst, false) then
                Error(CancelledByUserRequestErr);

            Clear(RecordRef);
            repeat
                RecordRef.GetTable(BETFNAdmeasurementTmpltLn);
                for i := 100 to 119 do begin
                    FieldRef := RecordRef.Field(i);
                    FieldRef.Value('');
                end;

                FieldRef := RecordRef.Field(300);
                FieldRef.Value(BETFNAdmeasurementTemplate."Gradin Size Run");
                FieldRef := RecordRef.Field(301);
                FieldRef.Value(BETFNAdmeasurementTemplate."Gradin Reference Size");
                RecordRef.Modify();

            until BETFNAdmeasurementTmpltLn.Next() = 0;
        end;
    end;

    local procedure CreateSizeLine(BETFNAdmeasurementTemplate: Record "BET FN Admeasurement Template")
    var
        BETFNAdmeasurementTmpltLn: Record "BET FN Admeasurement Tmplt Ln";
        BETFNSizesAssigned: Record "BET FN Sizes Assigned";
        RecordRef: RecordRef;
        FieldRef: FieldRef;
        i: Integer;
        NextLineNo: Integer;
    begin
        // beterna FD 23.06.17
        BETFNAdmeasurementTemplate.TestField("Gradin Size Run");

        BETFNAdmeasurementTmpltLn.Reset();
        BETFNAdmeasurementTmpltLn.SetRange("Template Name", BETFNAdmeasurementTemplate."Template Name");
        BETFNAdmeasurementTmpltLn.SetRange("Line Type", BETFNAdmeasurementTmpltLn."Line Type"::Size);
        if BETFNAdmeasurementTmpltLn.FindFirst() then
            NextLineNo := BETFNAdmeasurementTmpltLn."Line No.";

        if not BETFNAdmeasurementTmpltLn.IsEmpty() then
            BETFNAdmeasurementTmpltLn.DeleteAll();

        BETFNAdmeasurementTmpltLn.Init();
        BETFNAdmeasurementTmpltLn."Template Name" := BETFNAdmeasurementTemplate."Template Name";
        BETFNAdmeasurementTmpltLn."Line No." := NextLineNo;
        BETFNAdmeasurementTmpltLn."Line Type" := BETFNAdmeasurementTmpltLn."Line Type"::Size;
        BETFNAdmeasurementTmpltLn."Gradin Size Run" := BETFNAdmeasurementTemplate."Gradin Size Run";
        BETFNAdmeasurementTmpltLn."Gradin Reference Size" := BETFNAdmeasurementTemplate."Gradin Reference Size";
        BETFNAdmeasurementTmpltLn.Insert();

        BETFNSizesAssigned.Reset();
        BETFNSizesAssigned.SetCurrentKey("Size Run", Sequence, Size);
        BETFNSizesAssigned.SetRange("Size Run", BETFNAdmeasurementTemplate."Gradin Size Run");
        if not BETFNSizesAssigned.Find('-') then
            exit;

        RecordRef.GetTable(BETFNAdmeasurementTmpltLn);
        i := BETFNAdmeasurementTmpltLn.FieldNo("Gradin Size 1") - 1;

        repeat
            i += 1;
            FieldRef := RecordRef.Field(i);
            FieldRef.Value(BETFNSizesAssigned.Size);
        until (BETFNSizesAssigned.Next() = 0) or (i = BETFNAdmeasurementTmpltLn.FieldNo("Gradin Size 20"));

        RecordRef.SetTable(BETFNAdmeasurementTmpltLn);
        BETFNAdmeasurementTmpltLn.Modify();
    end;

    /// <summary>
    /// Check Gradin Reference Size.
    /// </summary>
    /// <param name="BETFNAdmeasurementTemplate">VAR Record "BET FN Admeasurement Template".</param>
    procedure CheckGradinReferenceSize(var BETFNAdmeasurementTemplate: Record "BET FN Admeasurement Template")
    var
        BETFNSizesAssigned: Record "BET FN Sizes Assigned";
    begin
        BETFNSizesAssigned.Reset();
        BETFNSizesAssigned.SetRange("Size Run", BETFNAdmeasurementTemplate."Gradin Size Run");
        BETFNSizesAssigned.SetRange(Size, BETFNAdmeasurementTemplate."Gradin Reference Size");
        if BETFNSizesAssigned.IsEmpty() then
            BETFNAdmeasurementTemplate."Gradin Reference Size" := '';
    end;
}
