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
        field(5; "Document No."; Code[20])
        {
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
            MaintainSiftIndex = false;
        }
    }

    fieldgroups
    {
    }

    var
        ItemGlobal: Record Item;

    /// <summary>
    /// Edit Text Lines.
    /// </summary>
    procedure EditTextLines()
    var
        BETFNAdmeasurementScaleTxt: Record "BET FN Admeasurement Scale Txt";
        TempCommentLine: Record "Comment Line" temporary;
        BETFNBigtextDialog: Page "BET FN BigText Dialog";
        LineDistance: Integer;
    begin
        // beterna FD 21.06.17
        LineDistance := 10000;

        TempCommentLine.Reset();
        TempCommentLine.DeleteAll();

        BETFNAdmeasurementScaleTxt.Reset();
        BETFNAdmeasurementScaleTxt.SetRange("Document No.", GetFilter("Document No."));
        if BETFNAdmeasurementScaleTxt.FindSet(false) then
            repeat
                TempCommentLine."Line No." := TempCommentLine."Line No." + 1;
                TempCommentLine.Comment := CopyStr(BETFNAdmeasurementScaleTxt.Description, 1, MaxStrLen(TempCommentLine.Comment));
                TempCommentLine.Insert();
            until BETFNAdmeasurementScaleTxt.Next() = 0;

        // TODO beterna KWE 11.07.19 - Derzeit eingeschränkter Funktionsumfang bis AL-Konvertierung
        BETFNBigtextDialog.AddBigTextLines(TempCommentLine);
        if BETFNBigtextDialog.RunModal() = Action::OK then begin
            BETFNBigtextDialog.GetBigTextLines(TempCommentLine);
            if not BETFNAdmeasurementScaleTxt.IsEmpty() then
                BETFNAdmeasurementScaleTxt.DeleteAll();
            if TempCommentLine.Find('-') then
                repeat
                    BETFNAdmeasurementScaleTxt.Init();
                    BETFNAdmeasurementScaleTxt."Document No." := CopyStr(GetFilter("Document No."), 1, MaxStrLen(BETFNAdmeasurementScaleTxt."Document No."));
                    BETFNAdmeasurementScaleTxt."Line No." := BETFNAdmeasurementScaleTxt."Line No." + LineDistance;
                    BETFNAdmeasurementScaleTxt.Description := TempCommentLine.Comment;
                    BETFNAdmeasurementScaleTxt.Insert(true);
                until TempCommentLine.Next() = 0;
        end;
    end;
}
