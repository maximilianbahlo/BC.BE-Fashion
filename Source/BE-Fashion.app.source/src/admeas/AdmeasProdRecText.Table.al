//#pragma implicitwith disable
table 5407731 "Admeas. Prod. Rec. Text"
{
    // beterna KWE 11.07.19 - Texteditor ersetzt (verringerter Funktionsumfang bis AL-Konvertierung)


    fields
    {
        field(1; "Admeas. Prod. Dev. Doc. No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Admeas. Prod. Dev. Doc. No.';
        }
        field(2; "Recording No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Recording No.';
        }
        field(3; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(4; Description; Text[80])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
    }

    keys
    {
        key(Key1; "Admeas. Prod. Dev. Doc. No.", "Recording No.", "Line No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    [Scope('OnPrem')]
    procedure EditTextLines()
    var
        CommentLine_LTT: Record "Comment Line" temporary;
        AdmeasurementScaleText_LT: Record "Admeas. Prod. Rec. Text";
        BigtextDialog_LP: Page "Bigtext Dialog";
        LineDistance_L: Integer;
        IntBuffer_L: Integer;
    begin
        LineDistance_L := 10000;

        CommentLine_LTT.Reset();
        CommentLine_LTT.DeleteAll();

        AdmeasurementScaleText_LT.Reset();
        AdmeasurementScaleText_LT.SetRange("Admeas. Prod. Dev. Doc. No.", GetFilter("Admeas. Prod. Dev. Doc. No."));
        if not Evaluate(IntBuffer_L, GetFilter("Recording No.")) then
            exit;

        AdmeasurementScaleText_LT.SetRange("Recording No.", IntBuffer_L);
        if AdmeasurementScaleText_LT.FindSet(false, false) then
            repeat
                CommentLine_LTT."Line No." := CommentLine_LTT."Line No." + 1;
                CommentLine_LTT.Comment := AdmeasurementScaleText_LT.Description;
                CommentLine_LTT.Insert();
            until AdmeasurementScaleText_LT.Next() = 0;

        // TODO beterna KWE 11.07.19 - Derzeit eingeschränkter Funktionsumfang bis AL-Konvertierung
        BigtextDialog_LP.AddBigTextLines(CommentLine_LTT);
        if BigtextDialog_LP.RunModal() = Action::OK then begin
            BigtextDialog_LP.GetBigTextLines(CommentLine_LTT);
            if not AdmeasurementScaleText_LT.IsEmpty() then
                AdmeasurementScaleText_LT.DeleteAll();
            if CommentLine_LTT.Find('-') then
                repeat
                    AdmeasurementScaleText_LT.Init();
                    AdmeasurementScaleText_LT."Admeas. Prod. Dev. Doc. No." := GetFilter("Admeas. Prod. Dev. Doc. No.");
                    AdmeasurementScaleText_LT."Recording No." := IntBuffer_L;
                    AdmeasurementScaleText_LT."Line No." := AdmeasurementScaleText_LT."Line No." + LineDistance_L;
                    AdmeasurementScaleText_LT.Description := CommentLine_LTT.Comment;
                    AdmeasurementScaleText_LT.Insert(true);
                until CommentLine_LTT.Next() = 0;
        end;
    end;
}

//#pragma implicitwith restore

