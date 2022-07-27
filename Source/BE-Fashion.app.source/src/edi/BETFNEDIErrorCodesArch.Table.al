/// <summary>
/// [edi]
/// Modules: 
/// </summary>
table 5407706 "BET FN EDI Error Codes  Arch"
{
    // BEDAV FL 09.02.17 - Felder 10001ff
    //                      - Key:  "Date Archived"

    Caption = 'EDI Error Codes Assigned Archive';
    DrillDownPageID = "BET FN EDI Error Codes  Arch";
    LookupPageID = "BET FN EDI Error Codes  Arch";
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
        field(7; "Version No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Version No.';
        }
        field(8; "Field Caption"; Text[250])
        {
            DataClassification = CustomerContent;
            Caption = 'Field Caption';
        }
        field(10001; "Time Archived"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Time Archived';
            Description = 'BEDAV FL 09.02.17';
        }
        field(10002; "Date Archived"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Date Archived';
            Description = 'BEDAV FL 09.02.17';
        }
        field(10003; "Archived By"; Code[50])
        {
            DataClassification = CustomerContent;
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