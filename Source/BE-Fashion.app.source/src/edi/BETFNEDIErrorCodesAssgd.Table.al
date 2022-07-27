/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5407705 "BET FN EDI Error Codes Assgd"
{
    Caption = 'EDI Error Codes Assigned';
    DrillDownPageID = "BET FN EDI Error Codes Assgd";
    LookupPageID = "BET FN EDI Error Codes Assgd";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
        }
        field(2; "Source No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
        }
        field(3; "Source Line No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Line No.';
        }
        field(4; "Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Entry No.';
        }
        field(5; "Error Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Error Code';
        }
        field(6; "Error Description"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Error Description';
            Editable = false;
        }
        field(8; "Field Caption"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Field Caption';
        }
    }

    keys
    {
        key(Key1; "Source Type", "Source No.", "Source Line No.", "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Source Type", "Source No.", "Source Line No.", "Error Code")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    var
        EDIMgt_LC: Codeunit "BET FN EDI Mgt";
        RecRef_LTR: RecordRef;
    begin
        RecRef_LTR.GetTable(Rec);
        EDIMgt_LC.MoveEDIRecordToArchive(RecRef_LTR);
    end;

    trigger OnRename()
    begin
        Error('Verboten.');
    end;
}