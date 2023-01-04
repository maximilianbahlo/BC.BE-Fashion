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
    DrillDownPageID = "BET FN Admeasurement Tmplt Lt";
    LookupPageID = "BET FN Admeasurement Tmplt Lt";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Template Name"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Template Name';
            NotBlank = true;
        }
        field(2; Description; Text[50])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
            Description = 'beterna FD 21.06.17 Length 30 -> 50';
        }
        field(3; "Gradin Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Gradin Size Run';
            TableRelation = "BET FN Size Runs Total";

            trigger OnValidate()
            begin
                CheckGradinReferenceSize(Rec);
                CreateSizeLine(Rec);  // beterna FD 23.06.17
                ClearLines(Rec);
            end;
        }
        field(4; "Gradin Reference Size"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Gradin Reference Size';
            TableRelation = "BET FN Sizes Assigned".Size WHERE("Size Run" = FIELD("Gradin Size Run"));

            trigger OnValidate()
            begin
                CreateSizeLine(Rec);  // beterna FD 23.06.17
                ClearLines(Rec);
            end;
        }
        field(5; "Template Column Header"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Template Column Header';
            TableRelation = "BET FN Admeasurement Col Tmplt".Code;
        }
        field(6; Picture; BLOB)
        {
            DataClassification = CustomerContent;
            Caption = 'Picture';
            Description = 'BEDAV USC 30.08.13';
            SubType = Bitmap;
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
        LT_AdmeasurementLine: Record "BET FN Admeasurement Tmplt Ln";
    begin
        LT_AdmeasurementLine.Reset();
        LT_AdmeasurementLine.SetRange("Template Name", "Template Name");
        LT_AdmeasurementLine.DeleteAll(true);
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;

    procedure ClearLines(LP_AdmeasurementTemplateHeader: Record "BET FN Admeasurement Template")
    var
        LT_AdmeasurementTemplateLine: Record "BET FN Admeasurement Tmplt Ln";
        L_RecRef: RecordRef;
        L_FieldRef: FieldRef;
        i: Integer;
        RemoveAllValuesQst: Label 'There are lines. All values will be removed. Do you want to continue?';
        CancelledByUserRequestErr: Label 'Canceled by user request.';
    begin
        if LP_AdmeasurementTemplateHeader."Template Name" = '' then
            exit;
        LT_AdmeasurementTemplateLine.Reset();
        LT_AdmeasurementTemplateLine.SetRange("Template Name", LP_AdmeasurementTemplateHeader."Template Name");
        LT_AdmeasurementTemplateLine.SetRange("Line Type", LT_AdmeasurementTemplateLine."Line Type"::Admeasurement);  // beterna FD 23.06.17
        if LT_AdmeasurementTemplateLine.Find('-') then begin
            if not Confirm(RemoveAllValuesQst) then
                Error(CancelledByUserRequestErr);

            Clear(L_RecRef);
            repeat
                L_RecRef.GetTable(LT_AdmeasurementTemplateLine);
                for i := 100 to 119 do begin
                    L_FieldRef := L_RecRef.Field(i);
                    L_FieldRef.Value('');
                end;

                L_FieldRef := L_RecRef.Field(300);
                L_FieldRef.Value(LP_AdmeasurementTemplateHeader."Gradin Size Run");
                L_FieldRef := L_RecRef.Field(301);
                L_FieldRef.Value(LP_AdmeasurementTemplateHeader."Gradin Reference Size");
                L_RecRef.Modify();

            until LT_AdmeasurementTemplateLine.Next() = 0;
        end;
    end;

    local procedure CreateSizeLine(AdmeasurementTemplateHeader_PT: Record "BET FN Admeasurement Template")
    var
        AdmeasurementTemplateLine_LT: Record "BET FN Admeasurement Tmplt Ln";
        SizesAssigned_LT: Record "BET FN Sizes Assigned";
        RecRef_LRR: RecordRef;
        FieldRef_LFR: FieldRef;
        i: Integer;
        NextLineNo: Integer;
    begin
        // beterna FD 23.06.17
        AdmeasurementTemplateHeader_PT.TestField("Gradin Size Run");

        AdmeasurementTemplateLine_LT.Reset();
        AdmeasurementTemplateLine_LT.SetRange("Template Name", AdmeasurementTemplateHeader_PT."Template Name");
        AdmeasurementTemplateLine_LT.SetRange("Line Type", AdmeasurementTemplateLine_LT."Line Type"::Size);
        if AdmeasurementTemplateLine_LT.FindFirst() then
            NextLineNo := AdmeasurementTemplateLine_LT."Line No.";
        
        if not AdmeasurementTemplateLine_LT.IsEmpty() then
            AdmeasurementTemplateLine_LT.DeleteAll();

        AdmeasurementTemplateLine_LT.Init();
        AdmeasurementTemplateLine_LT."Template Name" := AdmeasurementTemplateHeader_PT."Template Name";
        AdmeasurementTemplateLine_LT."Line No." := NextLineNo;
        AdmeasurementTemplateLine_LT."Line Type" := AdmeasurementTemplateLine_LT."Line Type"::Size;
        AdmeasurementTemplateLine_LT."Gradin Size Run" := AdmeasurementTemplateHeader_PT."Gradin Size Run";
        AdmeasurementTemplateLine_LT."Gradin Reference Size" := AdmeasurementTemplateHeader_PT."Gradin Reference Size";
        AdmeasurementTemplateLine_LT.Insert();

        SizesAssigned_LT.Reset();
        SizesAssigned_LT.SetCurrentKey("Size Run", Sequence, Size);
        SizesAssigned_LT.SetRange("Size Run", AdmeasurementTemplateHeader_PT."Gradin Size Run");
        if not SizesAssigned_LT.Find('-') then
            exit;

        RecRef_LRR.GetTable(AdmeasurementTemplateLine_LT);
        i := AdmeasurementTemplateLine_LT.FieldNo("Gradin Size 1") - 1;

        repeat
            i += 1;
            FieldRef_LFR := RecRef_LRR.Field(i);
            FieldRef_LFR.Value(SizesAssigned_LT.Size);
        until (SizesAssigned_LT.Next() = 0) or (i = AdmeasurementTemplateLine_LT.FieldNo("Gradin Size 20"));

        RecRef_LRR.SetTable(AdmeasurementTemplateLine_LT);
        AdmeasurementTemplateLine_LT.Modify();
    end;

    procedure CheckGradinReferenceSize(var BETFNAdmeasurementTemplate: Record "BET FN Admeasurement Template")
    var
        SizesAssigned_LT: Record "BET FN Sizes Assigned";
    begin
        SizesAssigned_LT.Reset();
        SizesAssigned_LT.SetRange("Size Run", BETFNAdmeasurementTemplate."Gradin Size Run");
        SizesAssigned_LT.SetRange(Size, BETFNAdmeasurementTemplate."Gradin Reference Size");
        if SizesAssigned_LT.IsEmpty then
            BETFNAdmeasurementTemplate."Gradin Reference Size" := '';
    end;
}
