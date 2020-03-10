table 5079417 "Correction Entry Item"
{
    // BEDAV USC 31.05.12 Field 200 Descirption eingefügt

    Caption = 'Correction Entry Item';

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(2; "Item No."; Code[20])
        {
            Caption = 'Item No.';
            TableRelation = Item;
        }
        field(3; "Change Field"; Integer)
        {
            Caption = 'Change Field';
        }
        field(4; "Old Value"; Code[50])
        {
            Caption = 'Old Value';
            Description = 'BEDAV USC 30.10.13 Length 50';
        }
        field(5; "New Value"; Code[50])
        {
            Caption = 'New Value';
            Description = 'BEDAV USC 30.10.13 Length 50';
        }
        field(50; "Item Description"; Text[50])
        {
            CalcFormula = Lookup (Item.Description WHERE("No." = FIELD("Item No.")));
            Caption = 'Item Description';
            Description = 'BEDAV USC 08.12.14 Text30 => Text50';
            Editable = false;
            FieldClass = FlowField;
        }
        field(51; "Field Name"; Text[50])
        {
            CalcFormula = Lookup (Field."Field Caption" WHERE(TableNo = CONST(27),
                                                              "No." = FIELD("Change Field")));
            Caption = 'Field Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(100; "Change From User"; Code[50])
        {
            Caption = 'Change From User';
            Description = 'BEDAV USC 05.04.13 Code 20 => Code50';
            TableRelation = User;
        }
        field(101; "Change Date"; Date)
        {
            Caption = 'Change Date';
        }
        field(102; "Change Time"; Time)
        {
            Caption = 'Change Time';
        }
        field(103; "Correction Done"; Boolean)
        {
            Caption = 'Correction Done';
        }
        field(104; "Corrcetion Done From User"; Code[50])
        {
            Caption = 'Corrcetion Done From User';
            Description = 'BEDAV USC 05.04.13 Code 20 => Code50';
            TableRelation = User;
        }
        field(105; "Corrcetion Done Date"; Date)
        {
            Caption = 'Corrcetion Done Date';
        }
        field(106; "Corrcetion Done Time"; Time)
        {
            Caption = 'Corrcetion Done Time';
        }
        field(200; Description; Text[80])
        {
            Caption = 'Description';
            Description = 'BEDAV USC 31.05.12';
        }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
        key(Key2; "Item No.", "Correction Done")
        {
        }
    }

    fieldgroups
    {
    }
}

