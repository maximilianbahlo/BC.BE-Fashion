/// <summary>
/// [quality-check]
/// Modules: 
/// </summary>
table 5407598 "BET FN Quality Check Cmt Ln"
{
    // beterna KWE 11.07.19 - Texteditor ersetzt (verringerter Funktionsumfang bis AL-Konvertierung)

    Caption = 'Quality Check Comment Line';
    DrillDownPageID = "BET FN Quality Check Comments";
    LookupPageID = "BET FN Quality Check Comments";

    fields
    {
        field(2; "No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'No.';
        }
        field(3; "Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Line No.';
        }
        field(4; Date; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Date';
        }
        field(6; Comment; Text[80])
        {
            DataClassification = CustomerContent;
            Caption = 'Comment';
        }
        field(7; "Document Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Document Line No.';
        }
        field(8; "Item No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Item No.';
            TableRelation = Item;
        }
    }

    keys
    {
        key(Key1; "No.", "Document Line No.", "Line No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    var
        QualityCheckHeader_LT: Record "BET FN Quality Check Header";
    begin
        //Für Verlinkungen von Modellkarte
        if QualityCheckHeader_LT.Get("No.") then
            "Item No." := QualityCheckHeader_LT."Item No.";
    end;

    [Scope('OnPrem')]
    procedure SetUpNewLine()
    var
        SalesCommentLine: Record "Sales Comment Line";
    begin
        SalesCommentLine.SetRange("No.", "No.");
        SalesCommentLine.SetRange("Document Line No.", "Document Line No.");
        SalesCommentLine.SetRange(Date, WorkDate());
        if SalesCommentLine.IsEmpty() then
            Date := WorkDate();
    end;

    [Scope('OnPrem')]
    procedure SalesCommentLineEditor(var QualityCheckCommentLine_PT: Record "BET FN Quality Check Cmt Ln")
    var
        TempCommentLine_LTT: Record "Comment Line" temporary;
        QualityCheckCommentLine_LT: Record "BET FN Quality Check Cmt Ln";
        BigtextDialog_LP: Page "BET FN BigText Dialog";
        NextLineNo_L: Integer;
    begin
        TempCommentLine_LTT.Reset();
        TempCommentLine_LTT.DeleteAll();

        if QualityCheckCommentLine_PT.FindSet(false, false) then
            repeat
                TempCommentLine_LTT."Line No." := TempCommentLine_LTT."Line No." + 1;
                TempCommentLine_LTT.Comment := QualityCheckCommentLine_PT.Comment;
                TempCommentLine_LTT.Insert();
            until QualityCheckCommentLine_PT.Next() = 0;

        // TODO beterna KWE 11.07.19 - Derzeit eingeschränkter Funktionsumfang bis AL-Konvertierung
        BigtextDialog_LP.AddBigTextLines(TempCommentLine_LTT);
        if BigtextDialog_LP.RunModal() = Action::OK then begin
            BigtextDialog_LP.GetBigTextLines(TempCommentLine_LTT);
            if not QualityCheckCommentLine_PT.IsEmpty() then
                QualityCheckCommentLine_PT.DeleteAll();
            if TempCommentLine_LTT.Find('-') then
                repeat
                    NextLineNo_L := NextLineNo_L + 10000;
                    QualityCheckCommentLine_LT.Init();
                    QualityCheckCommentLine_LT."No." := QualityCheckCommentLine_PT.GetFilter("No.");
                    Evaluate(QualityCheckCommentLine_LT."Document Line No.", QualityCheckCommentLine_PT.GetFilter("Document Line No."));
                    QualityCheckCommentLine_LT."Line No." := NextLineNo_L;
                    QualityCheckCommentLine_LT.Comment := TempCommentLine_LTT.Comment;
                    QualityCheckCommentLine_LT.Date := WorkDate();
                    QualityCheckCommentLine_LT.Insert(true);

                until TempCommentLine_LTT.Next() = 0;
        end;
    end;
}

