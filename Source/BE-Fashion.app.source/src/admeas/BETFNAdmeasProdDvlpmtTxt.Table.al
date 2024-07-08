/// <summary>
/// [admeas]
/// Modules: 
/// </summary>
table 5138694 "BET FN Admeas Prod Dvlpmt Txt"
{
    // beterna FD 21.06.17  - #859 Umstellung Primärschlüssel
    //                      - Texteditor
    // beterna KWE 11.07.19 - Texteditor ersetzt (verringerter Funktionsumfang bis AL-Konvertierung)

    Caption = 'Admeas. Prod. Development Text';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;

            trigger OnValidate()
            begin
                if Item.Get("Item No.") then
                    Description := Item.Description;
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
        }
        field(5; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            Description = 'beterna FD 21.06.17';
            TableRelation = "BET FN Admeas Prod Dvlpmt"."No.";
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
        Item: Record Item;

    /// <summary>
    /// Edit Text Lines.
    /// </summary>
    procedure EditTextLines()
    var
        BETFNAdmeasProdDvlpmtTxt: Record "BET FN Admeas Prod Dvlpmt Txt";
        TempCommentLine: Record "Comment Line" temporary;
        BETFNBigTextDialog: Page "BET FN BigText Dialog";
        LineDistance: Integer;
    begin
        // beterna FD 21.06.17
        LineDistance := 10000;

        TempCommentLine.Reset();
        TempCommentLine.DeleteAll();

        BETFNAdmeasProdDvlpmtTxt.Reset();
        BETFNAdmeasProdDvlpmtTxt.SetRange("Document No.", GetFilter("Document No."));
        if BETFNAdmeasProdDvlpmtTxt.FindSet(false) then
            repeat
                TempCommentLine."Line No." := TempCommentLine."Line No." + 1;
                TempCommentLine.Comment := CopyStr(BETFNAdmeasProdDvlpmtTxt.Description, 1, 80);
                TempCommentLine.Insert();
            until BETFNAdmeasProdDvlpmtTxt.Next() = 0;

        // TODO beterna KWE 11.07.19 - Derzeit eingeschränkter Funktionsumfang bis AL-Konvertierung
        BETFNBigTextDialog.AddBigTextLines(TempCommentLine);
        if BETFNBigTextDialog.RunModal() = Action::OK then begin
            BETFNBigTextDialog.GetBigTextLines(TempCommentLine);
            if not BETFNAdmeasProdDvlpmtTxt.IsEmpty() then
                BETFNAdmeasProdDvlpmtTxt.DeleteAll();
            if TempCommentLine.Find('-') then
                repeat
                    BETFNAdmeasProdDvlpmtTxt.Init();
                    BETFNAdmeasProdDvlpmtTxt."Document No." := CopyStr(GetFilter("Document No."), 1, MaxStrLen(BETFNAdmeasProdDvlpmtTxt."Document No."));
                    BETFNAdmeasProdDvlpmtTxt."Line No." := BETFNAdmeasProdDvlpmtTxt."Line No." + LineDistance;
                    BETFNAdmeasProdDvlpmtTxt.Description := TempCommentLine.Comment;
                    BETFNAdmeasProdDvlpmtTxt.Insert(true);
                until TempCommentLine.Next() = 0;
        end;
    end;
}

