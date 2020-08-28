//#pragma implicitwith disable
table 5138694 "Admeas. Prod. Development Text"
{
    // beterna FD 21.06.17  - #859 Umstellung Primärschlüssel
    //                      - Texteditor
    // beterna KWE 11.07.19 - Texteditor ersetzt (verringerter Funktionsumfang bis AL-Konvertierung)

    Caption = 'Admeas. Prod. Development Text';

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
            TableRelation = "Size Runs Assigned"."Size Run" WHERE("Item No." = FIELD("Item No."));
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
            TableRelation = "Admeas. Prod. Development"."No.";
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
        }
    }

    fieldgroups
    {
    }

    var
        GT_Item: Record Item;

    [Scope('OnPrem')]
    procedure EditTextLines()
    var
        CommentLine_LTT: Record "Comment Line" temporary;
        AdmeasurementScaleText_LT: Record "Admeas. Prod. Development Text";
        BigTextDialog_LP: Page "Bigtext Dialog";
        LineDistance_L: Integer;
    begin
        // beterna FD 21.06.17
        LineDistance_L := 10000;

        CommentLine_LTT.Reset();
        CommentLine_LTT.DeleteAll();

        AdmeasurementScaleText_LT.Reset();
        AdmeasurementScaleText_LT.SetRange("Document No.", GetFilter("Document No."));
        if AdmeasurementScaleText_LT.FindSet(false, false) then
            repeat
                CommentLine_LTT."Line No." := CommentLine_LTT."Line No." + 1;
                CommentLine_LTT.Comment := CopyStr(AdmeasurementScaleText_LT.Description, 1, 80);
                CommentLine_LTT.Insert();
            until AdmeasurementScaleText_LT.Next() = 0;

        // TODO beterna KWE 11.07.19 - Derzeit eingeschränkter Funktionsumfang bis AL-Konvertierung
        BigTextDialog_LP.AddBigTextLines(CommentLine_LTT);
        if BigTextDialog_LP.RunModal() = Action::OK then begin
            BigTextDialog_LP.GetBigTextLines(CommentLine_LTT);
            if not AdmeasurementScaleText_LT.IsEmpty() then
                AdmeasurementScaleText_LT.DeleteAll();
            if CommentLine_LTT.Find('-') then
                repeat
                    AdmeasurementScaleText_LT.Init();
                    AdmeasurementScaleText_LT."Document No." := GetFilter("Document No.");
                    AdmeasurementScaleText_LT."Line No." := AdmeasurementScaleText_LT."Line No." + LineDistance_L;
                    AdmeasurementScaleText_LT.Description := CommentLine_LTT.Comment;
                    AdmeasurementScaleText_LT.Insert(true);
                until CommentLine_LTT.Next() = 0;
        end;
    end;
}

//#pragma implicitwith restore

