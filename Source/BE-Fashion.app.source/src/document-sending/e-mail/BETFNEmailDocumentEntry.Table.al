/// <summary>
/// 
/// 
/// Modules: [email] [document-sending]
/// </summary>
table 5079422 "BET FN Email Document Entry"
{
    Caption = 'Email Document Entry';
    DrillDownPageId = "BET FN Email Document Entries";
    LookupPageId = "BET FN Email Document Entries";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
        }
        field(9; "Source Type Name"; Text[249])
        {
            CalcFormula = lookup(AllObjWithCaption."Object Caption" where("Object Type" = const(Table),
                                                                           "Object ID" = field("Source Type")));
            Caption = 'Source Type Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(10; "Source Type"; Integer)
        {
            Caption = 'Source Type';
            Editable = false;
        }
        field(11; "Entry Type"; Enum "BET FN Email Doc. Entry Type")
        {
            Caption = 'Entry Type';
            Editable = false;
        }
        field(13; "Source SystemId"; Guid)
        {
            Caption = 'Source SystemId';
            Editable = false;
        }
        field(20; "Error Email Sent"; Boolean)
        {
            Caption = 'Error Email Sent';
        }
        field(21; "Email Sent"; Boolean)
        {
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
            Caption = 'Email send date';
        }
        field(23; "Email Sent time"; Time)
        {
            Caption = 'Email send date';
        }
        field(24; "Reset Email Send"; Boolean)
        {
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
            Caption = 'E-mail sent reset date';
        }
        field(26; "Reset Email Send time"; Time)
        {
            Caption = 'E-mail sent reset time';
        }
        field(30; "Created Entry Manual"; Boolean)
        {
            Caption = 'Manually created Entry';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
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