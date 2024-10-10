/// <summary>
/// [item-correction]
/// Modules: 
/// </summary>
table 5079417 "BET FN Correction Entry Item"
{
    // BEDAV USC 31.05.12 Field 200 Descirption eingefügt

    Caption = 'Correction Entry Item';
    DataClassification = CustomerContent;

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
        field(4; "Old Value"; Code[100])
        {
            Caption = 'Old Value';
            Description = 'BEDAV USC 30.10.13 Length 50';
        }
        field(5; "New Value"; Code[100])
        {
            Caption = 'New Value';
            Description = 'BEDAV USC 30.10.13 Length 50';
        }
        #region [item-desc-sync]
        field(6; "Variant Code"; Code[10])
        {
            Caption = 'Variant Code';
            TableRelation = "Item Variant".Code where("Item No." = field("Item No."));
        }
        #endregion [item-desc-sync]
        field(50; "Item Description"; Text[100])
        {

            CalcFormula = lookup(Item.Description where("No." = field("Item No.")));
            Caption = 'Item Description';
            Editable = false;
            FieldClass = FlowField;
        }
        field(51; "Field Name"; Text[80])
        {

            CalcFormula = lookup(Field."Field Caption" where(TableNo = const(27),
                                                              "No." = field("Change Field")));
            Caption = 'Field Name';
            Editable = false;
            FieldClass = FlowField;
        }
        field(100; "Change From User"; Code[50])
        {
            ObsoleteState = Pending;
            ObsoleteTag = '24.0';
            ObsoleteReason = 'replaced with system fields 16738';
            Caption = 'Change From User';
            Description = 'BEDAV USC 05.04.13 Code 20 => Code50';
            TableRelation = User."User Name";
        }
        field(101; "Change Date"; Date)
        {
            ObsoleteState = Pending;
            ObsoleteTag = '24.0';
            ObsoleteReason = 'replaced with system fields 16738';
            Caption = 'Change Date';
        }
        field(102; "Change Time"; Time)
        {
            ObsoleteState = Pending;
            ObsoleteTag = '24.0';
            ObsoleteReason = 'replaced with system fields 16738';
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
            TableRelation = User."User Name";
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

