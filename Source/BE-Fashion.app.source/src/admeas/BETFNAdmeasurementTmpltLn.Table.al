/// <summary>
/// [admeas]
/// Modules: 
/// </summary>
table 5138698 "BET FN Admeasurement Tmplt Ln"
{
    // beterna FD 21.06.17  - Feldlängen für bessere Beschreibung
    // beterna FD 23.06.17  - Speichern der Größen in den Zeilen, sodass Änderungen des Größengangs keinen Einfluss haben
    //                      - Umstellung Größenfelder von Decimal zu Code20
    // beterna FD 25.07.17  - Feld f³r Toleranzdefinition
    // beterna FD 21.08.17  - Formatierung

    Caption = 'Admeasurement Template Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Template Name"; Code[10])
        {
            Caption = 'Template Name';
            NotBlank = true;
            TableRelation = "BET FN Admeasurement Template";
            ToolTip = 'Specifies the Template Name.';
        }
        field(2; "Template Description"; Text[50])
        {

            CalcFormula = lookup("BET FN Admeasurement Template".Description where("Template Name" = field("Template Name")));
            Caption = 'Template Description';
            Description = 'beterna FD 21.06.17 Length 30->50';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Template Description.';
        }
        field(3; "Line No."; Integer)
        {
            Caption = 'Line No.';
            ToolTip = 'Specifies the Line No.';
        }
        field(4; "Admeasurement Description"; Text[80])
        {
            Caption = 'Admeasurement Description';
            Description = 'beterna FD 21.06.17 Length 30->80';
            ToolTip = 'Specifies the Admeasurement Description.';
        }
        field(5; "Line Type"; Option)
        {
            Caption = 'Line';
            Description = 'beterna FD 23.06.17';
            InitValue = Admeasurement;
            OptionCaption = 'Size,Admeasurement';
            OptionMembers = Size,Admeasurement;
        }
        field(6; "Admeasurement Code"; Code[10])
        {
            Caption = 'Admeasurement Code';
            ToolTip = 'Specifies the Admeasurement Code.';
        }
        field(7; Tolerance; Decimal)
        {
            Caption = 'Tolerance';
            Description = 'beterna FD 25.07.17';
            ToolTip = 'Specifies the Tolerance.';
        }
        field(100; "Gradin Size 1"; Code[20])
        {
            Caption = 'Gradin Size 1';
            Description = 'beterna FD 23.06.17 Decimal->Code20';
            ToolTip = 'Specifies the Gradin Size 1.';
            trigger OnValidate()
            begin
                FormatValue(FieldNo("Gradin Size 1"));  // beterna FD 23.06.17
            end;
        }
        field(101; "Gradin Size 2"; Code[20])
        {
            Caption = 'Gradin Size 2';
            Description = 'beterna FD 23.06.17 Decimal->Code20';
            ToolTip = 'Specifies the Gradin Size 2.';
            trigger OnValidate()
            begin
                FormatValue(FieldNo("Gradin Size 2"));  // beterna FD 23.06.17
            end;
        }
        field(102; "Gradin Size 3"; Code[20])
        {
            Caption = 'Gradin Size 3';
            Description = 'beterna FD 23.06.17 Decimal->Code20';
            ToolTip = 'Specifies the Gradin Size 3.';
            trigger OnValidate()
            begin
                FormatValue(FieldNo("Gradin Size 3"));  // beterna FD 23.06.17
            end;
        }
        field(103; "Gradin Size 4"; Code[20])
        {
            Caption = 'Gradin Size 4';
            Description = 'beterna FD 23.06.17 Decimal->Code20';
            ToolTip = 'Specifies the Gradin Size 4.';
            trigger OnValidate()
            begin
                FormatValue(FieldNo("Gradin Size 4"));  // beterna FD 23.06.17
            end;
        }
        field(104; "Gradin Size 5"; Code[20])
        {
            Caption = 'Gradin Size 5';
            Description = 'beterna FD 23.06.17 Decimal->Code20';
            ToolTip = 'Specifies the Gradin Size 5.';
            trigger OnValidate()
            begin
                FormatValue(FieldNo("Gradin Size 5"));  // beterna FD 23.06.17
            end;
        }
        field(105; "Gradin Size 6"; Code[20])
        {
            Caption = 'Gradin Size 6';
            Description = 'beterna FD 23.06.17 Decimal->Code20';
            ToolTip = 'Specifies the Gradin Size 6.';
            trigger OnValidate()
            begin
                FormatValue(FieldNo("Gradin Size 6"));  // beterna FD 23.06.17
            end;
        }
        field(106; "Gradin Size 7"; Code[20])
        {
            Caption = 'Gradin Size 7';
            Description = 'beterna FD 23.06.17 Decimal->Code20';
            ToolTip = 'Specifies the Gradin Size 7.';
            trigger OnValidate()
            begin
                FormatValue(FieldNo("Gradin Size 7"));  // beterna FD 23.06.17
            end;
        }
        field(107; "Gradin Size 8"; Code[20])
        {
            Caption = 'Gradin Size 8';
            Description = 'beterna FD 23.06.17 Decimal->Code20';
            ToolTip = 'Specifies the Gradin Size 8.';
            trigger OnValidate()
            begin
                FormatValue(FieldNo("Gradin Size 8"));  // beterna FD 23.06.17
            end;
        }
        field(108; "Gradin Size 9"; Code[20])
        {
            Caption = 'Gradin Size 9';
            Description = 'beterna FD 23.06.17 Decimal->Code20';
            ToolTip = 'Specifies the Gradin Size 9.';
            trigger OnValidate()
            begin
                FormatValue(FieldNo("Gradin Size 9"));  // beterna FD 23.06.17
            end;
        }
        field(109; "Gradin Size 10"; Code[20])
        {
            Caption = 'Gradin Size 10';
            Description = 'beterna FD 23.06.17 Decimal->Code20';
            ToolTip = 'Specifies the Gradin Size 10.';
            trigger OnValidate()
            begin
                FormatValue(FieldNo("Gradin Size 10"));  // beterna FD 23.06.17
            end;
        }
        field(110; "Gradin Size 11"; Code[20])
        {
            Caption = 'Gradin Size 11';
            Description = 'beterna FD 23.06.17 Decimal->Code20';
            ToolTip = 'Specifies the Gradin Size 11.';
            trigger OnValidate()
            begin
                FormatValue(FieldNo("Gradin Size 11"));  // beterna FD 23.06.17
            end;
        }
        field(111; "Gradin Size 12"; Code[20])
        {
            Caption = 'Gradin Size 12';
            Description = 'beterna FD 23.06.17 Decimal->Code20';
            ToolTip = 'Specifies the Gradin Size 12.';
            trigger OnValidate()
            begin
                FormatValue(FieldNo("Gradin Size 12"));  // beterna FD 23.06.17
            end;
        }
        field(112; "Gradin Size 13"; Code[20])
        {
            Caption = 'Gradin Size 13';
            Description = 'beterna FD 23.06.17 Decimal->Code20';
            ToolTip = 'Specifies the Gradin Size 13.';
            trigger OnValidate()
            begin
                FormatValue(FieldNo("Gradin Size 13"));  // beterna FD 23.06.17
            end;
        }
        field(113; "Gradin Size 14"; Code[20])
        {
            Caption = 'Gradin Size 14';
            Description = 'beterna FD 23.06.17 Decimal->Code20';
            ToolTip = 'Specifies the Gradin Size 14.';
            trigger OnValidate()
            begin
                FormatValue(FieldNo("Gradin Size 14"));  // beterna FD 23.06.17
            end;
        }
        field(114; "Gradin Size 15"; Code[20])
        {
            Caption = 'Gradin Size 15';
            Description = 'beterna FD 23.06.17 Decimal->Code20';
            ToolTip = 'Specifies the Gradin Size 15.';
            trigger OnValidate()
            begin
                FormatValue(FieldNo("Gradin Size 15"));  // beterna FD 23.06.17
            end;
        }
        field(115; "Gradin Size 16"; Code[20])
        {
            Caption = 'Gradin Size 16';
            Description = 'beterna FD 23.06.17 Decimal->Code20';
            ToolTip = 'Specifies the Gradin Size 16.';
            trigger OnValidate()
            begin
                FormatValue(FieldNo("Gradin Size 16"));  // beterna FD 23.06.17
            end;
        }
        field(116; "Gradin Size 17"; Code[20])
        {
            Caption = 'Gradin Size 17';
            Description = 'beterna FD 23.06.17 Decimal->Code20';
            ToolTip = 'Specifies the Gradin Size 17.';
            trigger OnValidate()
            begin
                FormatValue(FieldNo("Gradin Size 17"));  // beterna FD 23.06.17
            end;
        }
        field(117; "Gradin Size 18"; Code[20])
        {
            Caption = 'Gradin Size 18';
            Description = 'beterna FD 23.06.17 Decimal->Code20';
            ToolTip = 'Specifies the Gradin Size 18.';
            trigger OnValidate()
            begin
                FormatValue(FieldNo("Gradin Size 18"));  // beterna FD 23.06.17
            end;
        }
        field(118; "Gradin Size 19"; Code[20])
        {
            Caption = 'Gradin Size 19';
            Description = 'beterna FD 23.06.17 Decimal->Code20';
            ToolTip = 'Specifies the Gradin Size 19.';
            trigger OnValidate()
            begin
                FormatValue(FieldNo("Gradin Size 19"));  // beterna FD 23.06.17
            end;
        }
        field(119; "Gradin Size 20"; Code[20])
        {
            Caption = 'Gradin Size 20';
            Description = 'beterna FD 23.06.17 Decimal->Code20';
            ToolTip = 'Specifies the Gradin Size 20.';
            trigger OnValidate()
            begin
                FormatValue(FieldNo("Gradin Size 20"));  // beterna FD 23.06.17
            end;
        }
        field(300; "Gradin Size Run"; Code[10])
        {
            Caption = 'Gradin Size Run';
            TableRelation = "BET FN Size Runs Total";
        }
        field(301; "Gradin Reference Size"; Code[10])
        {
            Caption = 'Gradin Reference Size';
            TableRelation = "BET FN Sizes Assigned".Size where("Size Run" = field("Gradin Size Run"));
        }
    }

    keys
    {
        key(Key1; "Template Name", "Line No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    var
        BETFNAdmeasurementTemplate: Record "BET FN Admeasurement Template";
    begin
        BETFNAdmeasurementTemplate.Get("Template Name");
        BETFNAdmeasurementTemplate.TestField("Gradin Size Run");
        BETFNAdmeasurementTemplate.TestField("Gradin Reference Size");
        "Gradin Size Run" := BETFNAdmeasurementTemplate."Gradin Size Run";
        "Gradin Reference Size" := BETFNAdmeasurementTemplate."Gradin Reference Size";
    end;

    /// <summary>
    /// Format Value.
    /// </summary>
    /// <param name="FieldNo">Integer.</param>
    procedure FormatValue(FieldNo: Integer)
    var
        RecordRef: RecordRef;
        FieldRef: FieldRef;
        CodeBuffer: Code[10];
        DecBuffer: Decimal;
    begin
        // beterna FD 23.06.17
        RecordRef.GetTable(Rec);
        FieldRef := RecordRef.Field(FieldNo);

        CodeBuffer := FieldRef.Value();
        if not Evaluate(DecBuffer, CodeBuffer) then
            exit;

        if "Line Type" = "Line Type"::Admeasurement then  // beterna FD 21.08.17
            FieldRef.Value := Format(DecBuffer, 0, '<Precision,1:1><Standard Format,0>');
        RecordRef.SetTable(Rec);
    end;
}
