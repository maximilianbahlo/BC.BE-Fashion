/// <summary>
/// [admeas]
/// Modules: 
/// </summary>
table 5138691 "BET FN Admeasurement Scale Txt"
{
    // beterna FD 21.06.17  - #859 Umstellung Primärschlüssel
    //                      - Texteditor
    // beterna KWE 11.07.19 - Texteditor ersetzt (verringerter Funktionsumfang bis AL-Konvertierung)

    Caption = 'Admeasurement Scale Text';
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
                if GT_Item.Get("Item No.") then
                    Description := GT_Item.Description;
            end;
        }
        field(2; "Size Run"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Size Run Code';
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
        field(5; "Document No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Document No.';
            Description = 'beterna FD 21.06.17';
            TableRelation = "BET FN Admeasurement Scale"."No.";
        }
    }

    keys
    {
        key(Key1; "Document No.", "Line No.")
        {
            Clustered = true;
        }
        key(Key2; "Item No.", "Size Run", "Line No.")
        {
            MaintainSIFTIndex = false;
        }
    }

    fieldgroups
    {
    }

    var
        GT_Item: Record Item;

    procedure EditTextLines()
    var
        TempCommentLine_LTT: Record "Comment Line" temporary;
        AdmeasurementScaleText_LT: Record "BET FN Admeasurement Scale Txt";
        BigtextDialog_LP: Page "BET FN BigText Dialog";
        LineDistance_L: Integer;
    begin
        // beterna FD 21.06.17
        LineDistance_L := 10000;

        TempCommentLine_LTT.Reset();
        TempCommentLine_LTT.DeleteAll();

        AdmeasurementScaleText_LT.Reset();
        AdmeasurementScaleText_LT.SetRange("Document No.", GetFilter("Document No."));
        if AdmeasurementScaleText_LT.FindSet(false, false) then begin
            repeat
                TempCommentLine_LTT."Line No." := TempCommentLine_LTT."Line No." + 1;
                TempCommentLine_LTT.Comment := CopyStr(AdmeasurementScaleText_LT.Description, 1, MaxStrLen(TempCommentLine_LTT.Comment));
                TempCommentLine_LTT.Insert();
            until AdmeasurementScaleText_LT.Next() = 0;
        end;

        // TODO beterna KWE 11.07.19 - Derzeit eingeschränkter Funktionsumfang bis AL-Konvertierung
        BigtextDialog_LP.AddBigTextLines(TempCommentLine_LTT);
        if BigtextDialog_LP.RunModal() = Action::OK then begin
            BigtextDialog_LP.GetBigTextLines(TempCommentLine_LTT);
            if not AdmeasurementScaleText_LT.IsEmpty() then
                AdmeasurementScaleText_LT.DeleteAll();
            if TempCommentLine_LTT.Find('-') then begin
                repeat
                    AdmeasurementScaleText_LT.Init();
                    AdmeasurementScaleText_LT."Document No." := GetFilter("Document No.");
                    AdmeasurementScaleText_LT."Line No." := AdmeasurementScaleText_LT."Line No." + LineDistance_L;
                    AdmeasurementScaleText_LT.Description := TempCommentLine_LTT.Comment;
                    AdmeasurementScaleText_LT.Insert(true);
                until TempCommentLine_LTT.Next() = 0;
            end;
        end;
    end;
}
