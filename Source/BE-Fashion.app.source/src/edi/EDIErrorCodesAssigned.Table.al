table 5407705 "EDI Error Codes Assigned"
{
    Caption = 'EDI Error Codes Assigned';
    DrillDownPageID = "EDI Error Codes Assgined";
    LookupPageID = "EDI Error Codes Assgined";

    fields
    {
        field(1; "Source Type"; Integer)
        {
            Caption = 'Source Type';
        }
        field(2; "Source No."; Code[20])
        {
            Caption = 'Herkunftsnr.';
        }
        field(3; "Source Line No."; Integer)
        {
            Caption = 'Source Line No.';
        }
        field(4; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(5; "Error Code"; Code[10])
        {
            Caption = 'Source Line No.';
        }
        field(6; "Error Description"; Text[250])
        {
            Caption = 'Fehlerbeschreibung';
            Editable = false;
        }
        field(8; "Field Caption"; Text[250])
        {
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
        EDIMgt_LC: Codeunit "EDI Mgt.";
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

