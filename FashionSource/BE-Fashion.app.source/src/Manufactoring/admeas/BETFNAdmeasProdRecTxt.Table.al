/// <summary>
/// [admeas]
/// Modules: 
/// </summary>
table 5407731 "BET FN Admeas Prod Rec Txt"
{
    DataClassification = CustomerContent;
    LookupPageId = "BET FN Admeas Prod Rec Txt";
    DrillDownPageId = "BET FN Admeas Prod Rec Txt";
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    Permissions = tabledata "BET FN Admeas Prod Rec Txt" = rid,
                      tabledata "Comment Line" = rid;

    fields
    {
        field(1; "Admeas. Prod. Dev. Doc. No."; Code[20])
        {
            Caption = 'Admeas. Prod. Dev. Doc. No.';
        }
        field(2; "Recording No."; Integer)
        {
            Caption = 'Recording No.';
        }
        field(3; "Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(4; Description; Text[80])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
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

    /// <summary>
    /// Edit text lines.
    /// </summary>
    procedure EditTextLines()
    var
        BETFNAdmeasProdRecTxt: Record "BET FN Admeas Prod Rec Txt";
        TempCommentLine: Record "Comment Line" temporary;
        BETFNBigTextDialog: Page "BET FN BigText Dialog";
        IntBuffer: Integer;
        LineDistance: Integer;
    begin
        LineDistance := 10000;

        TempCommentLine.Reset();
        TempCommentLine.DeleteAll();

        BETFNAdmeasProdRecTxt.Reset();
        BETFNAdmeasProdRecTxt.SetRange("Admeas. Prod. Dev. Doc. No.", GetFilter("Admeas. Prod. Dev. Doc. No."));
        if not Evaluate(IntBuffer, GetFilter("Recording No.")) then
            exit;

        BETFNAdmeasProdRecTxt.SetRange("Recording No.", IntBuffer);
        if BETFNAdmeasProdRecTxt.FindSet(false) then
            repeat
                TempCommentLine."Line No." := TempCommentLine."Line No." + 1;
                TempCommentLine.Comment := BETFNAdmeasProdRecTxt.Description;
                TempCommentLine.Insert();
            until BETFNAdmeasProdRecTxt.Next() = 0;

        BETFNBigTextDialog.AddBigTextLines(TempCommentLine);
        if BETFNBigTextDialog.RunModal() = Action::OK then begin
            BETFNBigTextDialog.GetBigTextLines(TempCommentLine);
            if not BETFNAdmeasProdRecTxt.IsEmpty() then
                BETFNAdmeasProdRecTxt.DeleteAll();
            if TempCommentLine.Find('-') then
                repeat
                    BETFNAdmeasProdRecTxt.Init();
                    BETFNAdmeasProdRecTxt."Admeas. Prod. Dev. Doc. No." := CopyStr(GetFilter("Admeas. Prod. Dev. Doc. No."), 1, MaxStrLen(BETFNAdmeasProdRecTxt."Admeas. Prod. Dev. Doc. No."));
                    BETFNAdmeasProdRecTxt."Recording No." := IntBuffer;
                    BETFNAdmeasProdRecTxt."Line No." := BETFNAdmeasProdRecTxt."Line No." + LineDistance;
                    BETFNAdmeasProdRecTxt.Description := TempCommentLine.Comment;
                    BETFNAdmeasProdRecTxt.Insert(true);
                until TempCommentLine.Next() = 0;
        end;
    end;
}

