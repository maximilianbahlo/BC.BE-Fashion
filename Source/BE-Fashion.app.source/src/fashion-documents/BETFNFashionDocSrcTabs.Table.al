/// <summary>
/// 
/// Modules: [fashion-documents]
/// </summary>
table 5232724 "BET FN Fashion Doc Src Tabs"
{
    Caption = 'External Document Source Tables';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Source Table No."; Integer)
        {
            DataClassification = CustomerContent;
            BlankZero = true;
            Caption = 'Source Table No.';
            NotBlank = true;
            TableRelation = AllObj."Object ID" WHERE("Object Type" = const(Table));
        }
        field(2; "Source Table Name"; Text[30])
        {
            Caption = 'Table Name';
            CalcFormula = Lookup(AllObj."Object Name" WHERE("Object ID" = FIELD("Source Table No.")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(3; "No. of Assigned Att. Types"; Integer)
        {
            Caption = 'No. of Assigned Att. Types';
            CalcFormula = Count("BET FN Fashion Doc Typ Assgd" WHERE("Source Table" = FIELD("Source Table No.")));
            Editable = false;
            FieldClass = FlowField;
        }
        field(6; "Show Colour Code"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Show Colour Code';
        }
        field(7; "Show Output Sequence"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Show Output Sequence';
        }
        field(10; "Use Media on Source Table"; Boolean)
        {
            DataClassification = CustomerContent;
            Caption = 'Use Media on Source Table';
        }
    }

    keys
    {
        key(Key1; "Source Table No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}