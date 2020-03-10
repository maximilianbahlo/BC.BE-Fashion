table 5079239 Agent
{
    // Fashion PROV
    // beterna MTH 07.03.18 Felder 13..14

    Caption = 'Agent';
    DrillDownPageID = "Agent List";
    LookupPageID = "Agent List";

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            NotBlank = true;
        }
        field(2; Description; Text[50])
        {
            Caption = 'Description';
        }
        field(3; "Commission %"; Decimal)
        {
            BlankZero = true;
            Caption = 'Commission %';

            trigger OnValidate()
            begin
                "Commission Code" := '';
            end;
        }
        field(4; "Commission Code"; Code[20])
        {
            Caption = 'Commission Code';
            TableRelation = Commission;

            trigger OnValidate()
            begin
                "Commission %" := 0;
            end;
        }
        field(7; "Accounting Type"; Option)
        {
            BlankZero = true;
            Caption = 'Accounting Type';
            OptionCaption = ',Purchase Invoice,Sales Credit Memo';
            OptionMembers = ,"Purchase Invoice","Sales Credit Memo";

            trigger OnValidate()
            begin
                "Assigned No." := '';
            end;
        }
        field(8; "Assigned No."; Code[20])
        {
            Caption = 'Assigned No.';
            TableRelation = IF ("Accounting Type" = CONST("Purchase Invoice")) Vendor
            ELSE
            IF ("Accounting Type" = CONST("Sales Credit Memo")) Customer;
        }
        field(9; "No. of Sub Agents"; Integer)
        {
            CalcFormula = Count ("Agents Assigned" WHERE("Main Agent No." = FIELD(Code)));
            Caption = 'No. of Sub Agents';
            Editable = false;
            FieldClass = FlowField;
        }
        field(10; "G/L Account Commission"; Code[20])
        {
            Caption = 'G/L Account Commission';
            TableRelation = "G/L Account";
        }
        field(11; "Personal Accounting"; Boolean)
        {
            Caption = 'Personal Accounting';
            Description = 'Fashion PROV';
        }
        field(12; "Regard Cash Discount"; Boolean)
        {
            Caption = 'Regard Cash Discount';
            Description = 'Fashion PROV';
        }
        field(13; "No Commission"; Boolean)
        {
            Caption = 'No Commission';
            Description = 'beterna MTH 07.03.18';
        }
        field(14; "Only Paid Documents"; Boolean)
        {
            Caption = 'Only Paid Documents';
            Description = 'beterna MTH 07.03.18';
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
        key(Key2; "Assigned No.")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Renaming is not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;
}

