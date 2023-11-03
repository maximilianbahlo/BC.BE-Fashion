/// <summary>
/// [be-warehouse]
/// Modules: 
/// </summary>
table 5407672 "BET FN Transport Medium"
{
    Caption = 'Transport Medium';
    DrillDownPageID = 5407675;
    LookupPageID = 5407675;
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Code"; Code[20])
        {
            DataClassification = CustomerContent;
            Caption = 'Code';
        }
        field(2; Description; Text[30])
        {
            DataClassification = CustomerContent;
            Caption = 'Description';
        }
        field(10; "In Use in Whse. Act. Header"; Boolean)
        {

            CalcFormula = exist("Warehouse Activity Header" where("BET FN Transport Medium" = field(Code)));
            Caption = 'In Use in Whse. Act. Header';
            Description = 'Flowfield';
            Editable = false;
            FieldClass = FlowField;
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

