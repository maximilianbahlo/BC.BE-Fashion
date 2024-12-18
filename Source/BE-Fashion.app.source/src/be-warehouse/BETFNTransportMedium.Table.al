/// <summary>
/// [be-warehouse]
/// Modules: 
/// </summary>
table 5407672 "BET FN Transport Medium"
{
    Caption = 'Transport Medium';
    DataClassification = CustomerContent;
    ObsoleteReason = '#35376 - Transport Medium not used anymore';
    ObsoleteTag = '25.1';
    ObsoleteState = Pending;

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
            ToolTip = 'Specifies the Code.';
        }
        field(2; Description; Text[30])
        {
            Caption = 'Description';
            ToolTip = 'Specifies the Description.';
        }
        field(10; "In Use in Whse. Act. Header"; Boolean)
        {
            CalcFormula = exist("Warehouse Activity Header" where("BET FN Transport Medium" = field(Code)));
            Caption = 'In Use in Whse. Act. Header';
            Description = 'Flowfield';
            Editable = false;
            FieldClass = FlowField;
            ObsoleteState = Removed;
            ObsoleteReason = 'field BET FN Transport Medium removed';
            ObsoleteTag = '23.0';
        }
    }

    keys
    {
        key(Key1; "Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

