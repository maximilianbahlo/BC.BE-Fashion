/// <summary>
/// [admeas]
/// Modules: 
/// </summary>
//#pragma implicitwith disable
table 5138690 "BET FN Admeasurement Scale Ln"
{
    // beterna FD 21.06.17  - #859 Umstellung Primärschlüssel
    //                      - Berechnung auch bei Sprung 0
    // beterna FD 23.06.17  - Umstellung Berechnung auf gespeicherte/tatsächliche Größen des Artikels
    //                      - beliebige Erweiterung der Sprungpunkte unabhängig von der Vorlage
    // beterna FD 21.08.17  - Formatierung

    Caption = 'Admeasurement Scale Line';

    fields
    {
        field(1; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;

            trigger OnValidate()
            begin
                if GT_Item.Get("Item No.") then
                    Description := GT_Item.Description;
            end;
        }
        field(2; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run';
            TableRelation = "BET FN Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));
        }
        field(3; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(4; Description; Text[100])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
            Description = 'beterna FD 21.06.17 Length 30->80';
        }
        field(5; "Line Type"; Option)
        {
            DataClassification = CustomerContent;
            Caption = 'Line';
            InitValue = Admeasurement;
            OptionCaption = 'Size,Admeasurement';
            OptionMembers = Size,Admeasurement;
        }
        field(6; "Admeasurement Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Admeasurement Code';
        }
        field(7; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            Description = 'beterna FD 21.06.17';
            TableRelation = "BET FN Admeasurement Scale"."No.";
        }
        field(101; "1"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = '1';

            trigger OnValidate()
            begin
                TrasferGradierValueLine(Rec, FieldNo("1"), "1", xRec."1");
                Formatieren(101);
            end;
        }
        field(102; "2"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = '2';

            trigger OnValidate()
            begin
                TrasferGradierValueLine(Rec, FieldNo("2"), "2", xRec."2");
                Formatieren(102);
            end;
        }
        field(103; "3"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = '3';

            trigger OnValidate()
            begin
                TrasferGradierValueLine(Rec, FieldNo("3"), "3", xRec."3");
                Formatieren(103);
            end;
        }
        field(104; "4"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = '4';

            trigger OnValidate()
            begin
                TrasferGradierValueLine(Rec, FieldNo("4"), "4", xRec."4");
                Formatieren(104);
            end;
        }
        field(105; "5"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = '5';

            trigger OnValidate()
            begin
                TrasferGradierValueLine(Rec, FieldNo("5"), "5", xRec."5");
                Formatieren(105);
            end;
        }
        field(106; "6"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = '6';

            trigger OnValidate()
            begin
                TrasferGradierValueLine(Rec, FieldNo("6"), "6", xRec."6");
                Formatieren(106);
            end;
        }
        field(107; "7"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = '7';

            trigger OnValidate()
            begin
                TrasferGradierValueLine(Rec, FieldNo("7"), "7", xRec."7");
                Formatieren(107);
            end;
        }
        field(108; "8"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = '8';

            trigger OnValidate()
            begin
                TrasferGradierValueLine(Rec, FieldNo("8"), "8", xRec."8");
                Formatieren(108);
            end;
        }
        field(109; "9"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = '9';

            trigger OnValidate()
            begin
                TrasferGradierValueLine(Rec, FieldNo("9"), "9", xRec."9");
                Formatieren(109);
            end;
        }
        field(110; "10"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = '10';

            trigger OnValidate()
            begin
                TrasferGradierValueLine(Rec, FieldNo("10"), "10", xRec."10");
                Formatieren(110);
            end;
        }
        field(111; "11"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = '11';

            trigger OnValidate()
            begin
                TrasferGradierValueLine(Rec, FieldNo("11"), "11", xRec."11");
                Formatieren(111);
            end;
        }
        field(112; "12"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = '12';

            trigger OnValidate()
            begin
                TrasferGradierValueLine(Rec, FieldNo("12"), "12", xRec."12");
                Formatieren(112);
            end;
        }
        field(113; "13"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = '13';

            trigger OnValidate()
            begin
                TrasferGradierValueLine(Rec, FieldNo("13"), "13", xRec."13");
                Formatieren(113);
            end;
        }
        field(114; "14"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = '14';
            Editable = true;

            trigger OnValidate()
            begin
                TrasferGradierValueLine(Rec, FieldNo("14"), "14", xRec."14");
                Formatieren(114);
            end;
        }
        field(115; "15"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = '15';

            trigger OnValidate()
            begin
                TrasferGradierValueLine(Rec, FieldNo("15"), "15", xRec."15");
                Formatieren(115);
            end;
        }
        field(116; "16"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = '16';

            trigger OnValidate()
            begin
                TrasferGradierValueLine(Rec, FieldNo("16"), "16", xRec."16");
                Formatieren(116);
            end;
        }
        field(117; "17"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = '17';

            trigger OnValidate()
            begin
                TrasferGradierValueLine(Rec, FieldNo("17"), "17", xRec."17");
                Formatieren(117);
            end;
        }
        field(118; "18"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = '18';

            trigger OnValidate()
            begin
                TrasferGradierValueLine(Rec, FieldNo("18"), "18", xRec."18");
                Formatieren(118);
            end;
        }
        field(119; "19"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = '19';

            trigger OnValidate()
            begin
                TrasferGradierValueLine(Rec, FieldNo("19"), "19", xRec."19");
                Formatieren(119);
            end;
        }
        field(120; "20"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = '20';
            Editable = true;

            trigger OnValidate()
            begin
                TrasferGradierValueLine(Rec, FieldNo("20"), "20", xRec."20");
                Formatieren(120);
            end;
        }
        field(121; Tolerance; Decimal)
        {
            DataClassification = CustomerContent;
            Caption = 'Tolerance';
        }
        field(67500; "Template Name"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Template Name';
            TableRelation = "BET FN Admeasurement Template";
        }
        field(67501; "Template Line No."; Integer)
        {
            DataClassification = CustomerContent;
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
            MaintainSIFTIndex = false;
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    var
        AdScaleHeader_LT: Record "BET FN Admeasurement Scale";
    begin
        // beterna FD 23.06.17...
        AdScaleHeader_LT.LockTable();
        if AdScaleHeader_LT.Get("Document No.") then begin
            "Item No." := AdScaleHeader_LT."Item No.";
            "Size Run" := AdScaleHeader_LT."Size Run";
        end;
        // ...beterna FD 23.06.17
    end;

    trigger OnModify()
    var
        AdScaleHeader_LT: Record "BET FN Admeasurement Scale";
    begin
        // beterna FD 21.06.17...
        AdScaleHeader_LT.LockTable();
        if AdScaleHeader_LT.Get("Document No.") then begin
            AdScaleHeader_LT."Last Date/Time Modified" := CurrentDateTime();
            AdScaleHeader_LT."Last Modified by User" := CopyStr(UserId(), 1, MaxStrLen(AdScaleHeader_LT."Last Modified by User"));
            AdScaleHeader_LT.Modify();
        end;
        // ...beterna FD 21.06.17
    end;

    var
        GT_Item: Record Item;

    [Scope('OnPrem')]
    procedure Formatieren(FieldNo: Integer)
    var
        _rec: Record "BET FN Admeasurement Scale Ln";
        RecRef: RecordRef;
        Fieldref: FieldRef;
        Tmp: Code[10];
        tmp1: Decimal;
    begin
        Clear(RecRef);
        Clear(Tmp);
        _rec := Rec;
        _rec.SetRecFilter();
        RecRef.GetTable(_rec);
        Fieldref := RecRef.Field(FieldNo);

        Tmp := Fieldref.Value();
        if not Evaluate(tmp1, Tmp) then
            exit;

        if (tmp1 mod 1 = 0)
          and ("Line Type" = "Line Type"::Admeasurement)  // beterna FD 21.08.17
        then
            Fieldref.Value := Format(tmp1, 0, '<Precision,1:1><Standard Format,0>');
        RecRef.Modify();

        Get("Document No.", "Line Type", "Line No.");  // beterna FD 21.06.17
    end;

    [Scope('OnPrem')]
    procedure TrasferGradierValueLine(var LP_AdmeasureLine: Record "BET FN Admeasurement Scale Ln"; LP_CurrFieldNo: Integer; LP_Value: Code[20]; xValue_P: Code[20])
    var
        LT_AdmeasureHeader: Record "BET FN Admeasurement Scale";
        LT_AdmeasureLineSize: Record "BET FN Admeasurement Scale Ln";
        LT_AdmeasureLine: Record "BET FN Admeasurement Scale Ln";
        L_RecRef: RecordRef;
        L_RecRef2: RecordRef;
        L_FieldRef: FieldRef;
        L_Value: Code[10];
        i: Integer;
        SizeValue_L: Decimal;
        xSizeValue_L: Decimal;
        RefValue_L: Decimal;
        xRefValue_L: Decimal;
    begin
        LT_AdmeasureHeader.Get(LP_AdmeasureLine."Document No.");  // beterna FD 21.06.17
        LT_AdmeasureHeader.CalcFields("Gradin Reference Size");
        if LT_AdmeasureHeader."Gradin Reference Size" = '' then
            exit;
        if not Evaluate(RefValue_L, LP_Value) then
            RefValue_L := 0;
        LT_AdmeasureLineSize.Get(LP_AdmeasureLine."Document No.", LP_AdmeasureLine."Line Type"::Size, 10000);  // beterna FD 21.06.17
        LT_AdmeasureLineSize.SetRecFilter();
        Clear(L_RecRef);
        L_RecRef.GetTable(LT_AdmeasureLineSize);
        L_FieldRef := L_RecRef.Field(LP_CurrFieldNo);
        L_Value := L_Fieldref.Value();

        if UpperCase(L_Value) <> UpperCase(LT_AdmeasureHeader."Gradin Reference Size") then
            exit;

        // beterna FD 23.06.17...
        if not Evaluate(xRefValue_L, xValue_P) then
            xRefValue_L := 0;

        L_RecRef2.GetTable(LP_AdmeasureLine);
        for i := LT_AdmeasureLine.FieldNo("1") to LT_AdmeasureLine.FieldNo("20") do begin
            L_Value := Format(L_RecRef.Field(i));
            if (UpperCase(L_Value) <> UpperCase(LT_AdmeasureHeader."Gradin Reference Size")) and (L_Value <> '') then begin
                L_FieldRef := L_RecRef2.Field(i);
                if not Evaluate(xSizeValue_L, Format(L_RecRef2.Field(i))) then
                    xSizeValue_L := 0;

                SizeValue_L := RefValue_L - xRefValue_L + xSizeValue_L;
                L_FieldRef.Value := Format(SizeValue_L, 0, '<Precision,1:1><Standard Format,0>');
            end;
        end;
        L_RecRef2.Modify();
        // ...beterna FD 23.06.17

        LP_AdmeasureLine.Get(LP_AdmeasureLine."Document No.", LP_AdmeasureLine."Line Type", LP_AdmeasureLine."Line No.");
    end;
}

//#pragma implicitwith restore

