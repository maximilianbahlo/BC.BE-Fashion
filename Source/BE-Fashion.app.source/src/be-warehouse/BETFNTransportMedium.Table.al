/// <summary>
/// [be-warehouse]
/// Modules: 
/// </summary>
table 5407672 "BET FN Transport Medium"
{
    Caption = 'Transport Medium';
    DrillDownPageId = "BET FN MDE Numpad";
    LookupPageId = "BET FN MDE Numpad";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[20])
        {
            Caption = 'Code';
        }
        field(2; Description; Text[30])
        {
            Caption = 'Description';
        }
        field(10; "In Use in Whse. Act. Header"; Boolean)
        {
#pragma warning disable AL0432
            CalcFormula = exist("Warehouse Activity Header" where("BET FN Transport Medium" = field(Code)));
#pragma warning restore AL0432
            Caption = 'In Use in Whse. Act. Header';
            Description = 'Flowfield';
            Editable = false;
            FieldClass = FlowField;
            ObsoleteState = Pending;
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

