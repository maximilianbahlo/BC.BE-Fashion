table 5407706 "EDI Error Codes Ass. Archive"
{
    // BEDAV FL 09.02.17 - Felder 10001ff
    //                      - Key:  "Date Archived"

    Caption = 'EDI Error Codes Assigned Archive';
    DrillDownPageID = "EDI Error Codes Ass. Archive";
    LookupPageID = "EDI Error Codes Ass. Archive";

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
        field(7; "Version No."; Integer)
        {
            Caption = 'Number';
        }
        field(8; "Field Caption"; Text[250])
        {
            Caption = 'Field Caption';
        }
        field(10001; "Time Archived"; Time)
        {
            Caption = 'Time Archived';
            Description = 'BEDAV FL 09.02.17';
        }
        field(10002; "Date Archived"; Date)
        {
            Caption = 'Date Archived';
            Description = 'BEDAV FL 09.02.17';
        }
        field(10003; "Archived By"; Code[50])
        {
            Caption = 'Archived By';
            Description = 'BEDAV FL 09.02.17';
        }
    }

    keys
    {
        key(Key1; "Source Type", "Source No.", "Source Line No.", "Entry No.", "Version No.")
        {
            Clustered = true;
        }
        key(Key2; "Date Archived")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnRename()
    begin
        Error('Verboten.');
    end;
}

