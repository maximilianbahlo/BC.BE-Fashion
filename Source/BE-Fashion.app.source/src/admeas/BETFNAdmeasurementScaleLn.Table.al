/// <summary>
/// [admeas]
/// Modules: 
/// </summary>
table 5138690 "BET FN Admeasurement Scale Ln"
{
    // beterna FD 21.06.17  - #859 Umstellung Primärschlüssel
    //                      - Berechnung auch bei Sprung 0
    // beterna FD 23.06.17  - Umstellung Berechnung auf gespeicherte/tatsächliche Größen des Artikels
    //                      - beliebige Erweiterung der Sprungpunkte unabhängig von der Vorlage
    // beterna FD 21.08.17  - Formatierung

    Caption = 'Admeasurement Scale Line';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;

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
        }
        field(3; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(4; Description; Text[100])
        {
            Caption = 'Description';
            Description = 'beterna FD 21.06.17 Length 30->80';
            ToolTip = 'Specifies the Description.';
        }
        field(5; "Line Type"; Option)
        {
            Caption = 'Line';
            InitValue = Admeasurement;
            OptionCaption = 'Size,Admeasurement';
            OptionMembers = Size,Admeasurement;
        }
        field(6; "Admeasurement Code"; Code[10])
        {
            Caption = 'Admeasurement Code';
            ToolTip = 'Specifies the Admeasurement Code.';
        }
        field(7; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            Description = 'beterna FD 21.06.17';
            TableRelation = "BET FN Admeasurement Scale"."No.";
        }
        field(101; "1"; Code[20])
        {
            Caption = '1';
            ToolTip = 'Specifies the 1.';
            trigger OnValidate()
            begin
                TrasferGradierValueLine(Rec, FieldNo("1"), "1", xRec."1");
                Formatieren(101);
            end;
        }
        field(102; "2"; Code[20])
        {
            Caption = '2';
            ToolTip = 'Specifies the 2.';
            trigger OnValidate()
            begin
                TrasferGradierValueLine(Rec, FieldNo("2"), "2", xRec."2");
                Formatieren(102);
            end;
        }
        field(103; "3"; Code[20])
        {
            Caption = '3';
            ToolTip = 'Specifies the 3.';
            trigger OnValidate()
            begin
                TrasferGradierValueLine(Rec, FieldNo("3"), "3", xRec."3");
                Formatieren(103);
            end;
        }
        field(104; "4"; Code[20])
        {
            Caption = '4';
            ToolTip = 'Specifies the 4.';
            trigger OnValidate()
            begin
                TrasferGradierValueLine(Rec, FieldNo("4"), "4", xRec."4");
                Formatieren(104);
            end;
        }
        field(105; "5"; Code[20])
        {
            Caption = '5';
            ToolTip = 'Specifies the 5.';
            trigger OnValidate()
            begin
                TrasferGradierValueLine(Rec, FieldNo("5"), "5", xRec."5");
                Formatieren(105);
            end;
        }
        field(106; "6"; Code[20])
        {
            Caption = '6';
            ToolTip = 'Specifies the 6.';
            trigger OnValidate()
            begin
                TrasferGradierValueLine(Rec, FieldNo("6"), "6", xRec."6");
                Formatieren(106);
            end;
        }
        field(107; "7"; Code[20])
        {
            Caption = '7';
            ToolTip = 'Specifies the 7.';
            trigger OnValidate()
            begin
                TrasferGradierValueLine(Rec, FieldNo("7"), "7", xRec."7");
                Formatieren(107);
            end;
        }
        field(108; "8"; Code[20])
        {
            Caption = '8';
            ToolTip = 'Specifies the 8.';
            trigger OnValidate()
            begin
                TrasferGradierValueLine(Rec, FieldNo("8"), "8", xRec."8");
                Formatieren(108);
            end;
        }
        field(109; "9"; Code[20])
        {
            Caption = '9';
            ToolTip = 'Specifies the 9.';
            trigger OnValidate()
            begin
                TrasferGradierValueLine(Rec, FieldNo("9"), "9", xRec."9");
                Formatieren(109);
            end;
        }
        field(110; "10"; Code[20])
        {
            Caption = '10';
            ToolTip = 'Specifies the 10.';
            trigger OnValidate()
            begin
                TrasferGradierValueLine(Rec, FieldNo("10"), "10", xRec."10");
                Formatieren(110);
            end;
        }
        field(111; "11"; Code[20])
        {
            Caption = '11';
            ToolTip = 'Specifies the 11.';
            trigger OnValidate()
            begin
                TrasferGradierValueLine(Rec, FieldNo("11"), "11", xRec."11");
                Formatieren(111);
            end;
        }
        field(112; "12"; Code[20])
        {
            Caption = '12';
            ToolTip = 'Specifies the 12.';
            trigger OnValidate()
            begin
                TrasferGradierValueLine(Rec, FieldNo("12"), "12", xRec."12");
                Formatieren(112);
            end;
        }
        field(113; "13"; Code[20])
        {
            Caption = '13';
            ToolTip = 'Specifies the 13.';
            trigger OnValidate()
            begin
                TrasferGradierValueLine(Rec, FieldNo("13"), "13", xRec."13");
                Formatieren(113);
            end;
        }
        field(114; "14"; Code[20])
        {
            Caption = '14';
            Editable = true;
            ToolTip = 'Specifies the 14.';
            trigger OnValidate()
            begin
                TrasferGradierValueLine(Rec, FieldNo("14"), "14", xRec."14");
                Formatieren(114);
            end;
        }
        field(115; "15"; Code[20])
        {
            Caption = '15';
            ToolTip = 'Specifies the 15.';
            trigger OnValidate()
            begin
                TrasferGradierValueLine(Rec, FieldNo("15"), "15", xRec."15");
                Formatieren(115);
            end;
        }
        field(116; "16"; Code[20])
        {
            Caption = '16';
            ToolTip = 'Specifies the 16.';
            trigger OnValidate()
            begin
                TrasferGradierValueLine(Rec, FieldNo("16"), "16", xRec."16");
                Formatieren(116);
            end;
        }
        field(117; "17"; Code[20])
        {
            Caption = '17';
            ToolTip = 'Specifies the 17.';
            trigger OnValidate()
            begin
                TrasferGradierValueLine(Rec, FieldNo("17"), "17", xRec."17");
                Formatieren(117);
            end;
        }
        field(118; "18"; Code[20])
        {
            Caption = '18';
            ToolTip = 'Specifies the 18.';
            trigger OnValidate()
            begin
                TrasferGradierValueLine(Rec, FieldNo("18"), "18", xRec."18");
                Formatieren(118);
            end;
        }
        field(119; "19"; Code[20])
        {
            Caption = '19';
            ToolTip = 'Specifies the 19.';
            trigger OnValidate()
            begin
                TrasferGradierValueLine(Rec, FieldNo("19"), "19", xRec."19");
                Formatieren(119);
            end;
        }
        field(120; "20"; Code[20])
        {
            Caption = '20';
            Editable = true;
            ToolTip = 'Specifies the 20.';
            trigger OnValidate()
            begin
                TrasferGradierValueLine(Rec, FieldNo("20"), "20", xRec."20");
                Formatieren(120);
            end;
        }
        field(121; Tolerance; Decimal)
        {
            Caption = 'Tolerance';
            ToolTip = 'Specifies the Tolerance.';
        }
        field(8; "Template Name"; Code[10])
        {
            Caption = 'Template Name';
            TableRelation = "BET FN Admeasurement Template";
        }
        field(9; "Template Line No."; Integer)
        {
            Caption = 'Template Line No.';
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line Type", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Item No.", "Size Run", "Line Type", "Line No.")
        {
            MaintainSiftIndex = false;
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    var
        BETFNAdmeasurementScale: Record "BET FN Admeasurement Scale";
    begin
        // beterna FD 23.06.17...
        BETFNAdmeasurementScale.LockTable();
        if BETFNAdmeasurementScale.Get("Document No.") then begin
            "Item No." := BETFNAdmeasurementScale."Item No.";
            "Size Run" := BETFNAdmeasurementScale."Size Run";
        end;
        // ...beterna FD 23.06.17
    end;

    var
        ItemGlobal: Record Item;

    /// <summary>
    /// Formatieren.
    /// </summary>
    /// <param name="FieldNo">Integer.</param>
    procedure Formatieren(FieldNo: Integer)
    var
        BETFNAdmeasurementScaleLn: Record "BET FN Admeasurement Scale Ln";
        RecordRef: RecordRef;
        Fieldref: FieldRef;
        Tmp: Code[10];
        Tmp1: Decimal;
    begin
        Clear(RecordRef);
        Clear(Tmp);
        BETFNAdmeasurementScaleLn := Rec;
        BETFNAdmeasurementScaleLn.SetRecFilter();
        RecordRef.GetTable(BETFNAdmeasurementScaleLn);
        Fieldref := RecordRef.Field(FieldNo);

        Tmp := Fieldref.Value();
        if not Evaluate(Tmp1, Tmp) then
            exit;

        if (Tmp1 mod 1 = 0)
          and ("Line Type" = "Line Type"::Admeasurement)  // beterna FD 21.08.17
        then
            Fieldref.Value := Format(Tmp1, 0, '<Precision,1:1><Standard Format,0>');
        RecordRef.Modify();

        Get("Document No.", "Line Type", "Line No.");  // beterna FD 21.06.17
    end;

    /// <summary>
    /// Trasfer Gradier Value Line.
    /// </summary>
    /// <param name="BETFNAdmeasurementScaleLnParam">VAR Record "BET FN Admeasurement Scale Ln".</param>
    /// <param name="CurrFieldNoParam">Integer.</param>
    /// <param name="Value">Code[20].</param>
    /// <param name="xValue">Code[20].</param>
    procedure TrasferGradierValueLine(var BETFNAdmeasurementScaleLnParam: Record "BET FN Admeasurement Scale Ln"; CurrFieldNoParam: Integer; Value: Code[20]; xValue: Code[20])
    var
        BETFNAdmeasurementScale: Record "BET FN Admeasurement Scale";
        BETFNAdmeasurementScaleLn: Record "BET FN Admeasurement Scale Ln";
        BETFNAdmeasurementScaleLnSize: Record "BET FN Admeasurement Scale Ln";
        RecordRef: RecordRef;
        RecordRef2: RecordRef;
        FieldRef: FieldRef;
        ValueL: Code[10];
        RefValue: Decimal;
        SizeValue: Decimal;
        xRefValue: Decimal;
        xSizeValue: Decimal;
        i: Integer;
    begin
        BETFNAdmeasurementScale.Get(BETFNAdmeasurementScaleLnParam."Document No.");  // beterna FD 21.06.17
        BETFNAdmeasurementScale.CalcFields("Gradin Reference Size");
        if BETFNAdmeasurementScale."Gradin Reference Size" = '' then
            exit;
        if not Evaluate(RefValue, Value) then
            RefValue := 0;
        BETFNAdmeasurementScaleLnSize.Get(BETFNAdmeasurementScaleLnParam."Document No.", BETFNAdmeasurementScaleLnParam."Line Type"::Size, 10000);  // beterna FD 21.06.17
        BETFNAdmeasurementScaleLnSize.SetRecFilter();
        Clear(RecordRef);
        RecordRef.GetTable(BETFNAdmeasurementScaleLnSize);
        FieldRef := RecordRef.Field(CurrFieldNoParam);
        ValueL := FieldRef.Value();

        if UpperCase(ValueL) <> UpperCase(BETFNAdmeasurementScale."Gradin Reference Size") then
            exit;

        // beterna FD 23.06.17...
        if not Evaluate(xRefValue, xValue) then
            xRefValue := 0;

        RecordRef2.GetTable(BETFNAdmeasurementScaleLnParam);
        for i := BETFNAdmeasurementScaleLn.FieldNo("1") to BETFNAdmeasurementScaleLn.FieldNo("20") do begin
            ValueL := Format(RecordRef.Field(i));
            if (UpperCase(ValueL) <> UpperCase(BETFNAdmeasurementScale."Gradin Reference Size")) and (ValueL <> '') then begin
                FieldRef := RecordRef2.Field(i);
                if not Evaluate(xSizeValue, Format(RecordRef2.Field(i))) then
                    xSizeValue := 0;

                SizeValue := RefValue - xRefValue + xSizeValue;
                FieldRef.Value := Format(SizeValue, 0, '<Precision,1:1><Standard Format,0>');
            end;
        end;
        RecordRef2.Modify();
        // ...beterna FD 23.06.17

        BETFNAdmeasurementScaleLnParam.Get(BETFNAdmeasurementScaleLnParam."Document No.", BETFNAdmeasurementScaleLnParam."Line Type", BETFNAdmeasurementScaleLnParam."Line No.");
    end;
}
