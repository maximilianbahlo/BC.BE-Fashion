/// <summary>
/// 
/// 
/// Modules: [email] [document-sending]
/// </summary>
table 5079422 "BET FN Email Document Entry"
{
    Caption = 'Email Document Entry';
    DrillDownPageID = "BET FN Email Document Entries";
    LookupPageID = "BET FN Email Document Entries";

    fields
    {
        field(1; "Entry No."; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Entry No.';
            AutoIncrement = true;
        }
        field(9; "Source Type Name"; Text[249])
        {
            CalcFormula = Lookup(AllObjWithCaption."Object Caption" WHERE("Object Type" = CONST(Table),
                                                                           "Object ID" = FIELD("Source Type")));
            Caption = 'Source Type Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(10; "Source Type"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Type';
            Editable = false;
        }
        field(11; "Source Subtype"; Integer)
        {
            DataClassification = CustomerContent;
            Caption = 'Source Subtype';
            Editable = false;
            ObsoleteState = Pending;
            ObsoleteReason = 'Replaced by ''Source SystemId''';
            ObsoleteTag = '18.0';
        }
        field(12; "Source No."; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Source No.';
            Editable = false;
            ObsoleteState = Pending;
            ObsoleteReason = 'Replaced by ''Source SystemId''';
            ObsoleteTag = '18.0';
        }
        field(13; "Source SystemId"; Guid)
        {
            DataClassification = CustomerContent;
            Caption = 'Source SystemId';
            Editable = false;
        }
        field(20; "Error Email Sent"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Error Email Sent';
        }
        field(21; "Email Sent"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'E-Mail sent';

            trigger OnValidate()
            begin
                if "Email Sent" then begin
                    "Email Sent at" := WorkDate();
                    "Email Sent time" := Time();
                end else begin
                    "Email Sent at" := 0D;
                    "Email Sent time" := 0T;
                end;
            end;
        }
        field(22; "Email Sent at"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Email send date';
        }
        field(23; "Email Sent time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'Email send date';
        }
        field(24; "Reset Email Send"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Reset E-Mail sent';

            trigger OnValidate()
            begin
                if "Reset Email Send" then begin
                    "Reset Email Send at" := WorkDate();
                    "Reset Email Send time" := Time();
                end else begin
                    "Reset Email Send at" := 0D;
                    "Reset Email Send time" := 0T;
                end;
            end;
        }
        field(25; "Reset Email Send at"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'E-mail sent reset date';
        }
        field(26; "Reset Email Send time"; Time)
        {
            DataClassification = CustomerContent;
            Caption = 'E-mail sent reset time';
        }
        field(30; "Created Entry Manual"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Manually created Entry';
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
        key(Key3; "Email Sent", "Reset Email Send", "Error Email Sent")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnDelete()
    begin
        Rec.TestField("Email Sent", false);
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;
}