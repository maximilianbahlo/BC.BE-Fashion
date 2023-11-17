/// <summary>
/// [agent]
/// Modules: 
/// </summary>
table 5079239 "BET FN Agent"
{
    // [commission]
    // beterna MTH 07.03.18 Felder 13..14

    Caption = 'Agent';
    DrillDownPageId = "BET FN Agent List";
    LookupPageId = "BET FN Agent List";
    DataClassification = CustomerContent;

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
            TableRelation = "BET FN Commission";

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
            TableRelation = if ("Accounting Type" = const("Purchase Invoice")) Vendor
            else
            if ("Accounting Type" = const("Sales Credit Memo")) Customer;
        }
        field(9; "No. of Sub Agents"; Integer)
        {

            CalcFormula = count("BET FN Agents Assigned" where("Main Agent No." = field(Code)));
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
            Description = '[commission]';
        }
        field(12; "Regard Cash Discount"; Boolean)
        {
            Caption = 'Regard Cash Discount';
            Description = '[commission]';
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

