table 5079422 "E - Mail Document Entry"
{
    Caption = 'E - Mail Document Entry';
    DrillDownPageID = "E - Mail Document Entries";
    LookupPageID = "E - Mail Document Entries";

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(9; "Source Type Name"; Text[50])
        {
            CalcFormula = Lookup (AllObjWithCaption."Object Caption" WHERE("Object Type" = CONST(Table),
                                                                           "Object ID" = FIELD("Source Type")));
            Caption = 'Source Type Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(10; "Source Type"; Integer)
        {
            Caption = 'Source Type';
            Editable = false;
        }
        field(11; "Source Subtype"; Option)
        {
            Caption = 'Source Subtype';
            Editable = false;
            OptionCaption = '0,1,2,3,4,5,6,7,8,9,10';
            OptionMembers = "0","1","2","3","4","5","6","7","8","9","10";
        }
        field(12; "Source No."; Code[20])
        {
            Caption = 'Source No.';
            Editable = false;
        }
        field(13; "Created At"; Date)
        {
            Caption = 'Created At';
        }
        field(14; "Created Time"; Time)
        {
            Caption = 'Created Time';
        }
        field(20; "Error E-Mail Send"; Boolean)
        {
            Caption = 'Error E-Mail Send';
        }
        field(21; "E-Mail Sent"; Boolean)
        {
            Caption = 'E-Mail Sent';

            trigger OnValidate()
            begin
                if "E-Mail Sent" then begin
                    "E-Mail Sent at" := WorkDate();
                    "E-Mail Sent time" := Time();
                end else begin
                    "E-Mail Sent at" := 0D;
                    "E-Mail Sent time" := 0T;
                end;
            end;
        }
        field(22; "E-Mail Sent at"; Date)
        {
            Caption = 'E-Mail Sent at';
        }
        field(23; "E-Mail Sent time"; Time)
        {
            Caption = 'E-Mail Sent time';
        }
        field(24; "Reset E-Mail Send"; Boolean)
        {
            Caption = 'Reset E-Mail Send';

            trigger OnValidate()
            begin
                if "Reset E-Mail Send" then begin
                    "Reset E-Mail Send at" := WorkDate();
                    "Reset E-Mail Send time" := Time();
                end else begin
                    "Reset E-Mail Send at" := 0D;
                    "Reset E-Mail Send time" := 0T;
                end;
            end;
        }
        field(25; "Reset E-Mail Send at"; Date)
        {
            Caption = 'Reset E-Mail Send at';
        }
        field(26; "Reset E-Mail Send time"; Time)
        {
            Caption = 'Reset E-Mail Send time';
        }
        field(30; "Created Entry Manual"; Boolean)
        {
            Caption = 'Created Entry Manual';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Source No.", "Source Type", "Source Subtype")
        {
        }
        key(Key3; "E-Mail Sent", "Reset E-Mail Send", "Error E-Mail Send")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        TestField("E-Mail Sent", false);
    end;

    trigger OnInsert()
    var
        EMailDocumentEntry_LT: Record "E - Mail Document Entry";
    begin
        EMailDocumentEntry_LT.Reset();
        EMailDocumentEntry_LT.LockTable();
        if EMailDocumentEntry_LT.FindLast() then
            "Entry No." := EMailDocumentEntry_LT."Entry No." + 1
        else
            "Entry No." := 1;

        "Created At" := WorkDate();
        "Created Time" := Time();
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;
}

