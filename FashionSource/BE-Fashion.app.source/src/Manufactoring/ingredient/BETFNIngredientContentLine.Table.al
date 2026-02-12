/// <summary>
/// [ingredient]
/// Modules: 
/// </summary>
table 5079379 "BET FN Ingredient Content Line"
{
    Caption = 'Fibre';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Ingredient Content"; Code[10])
        {
            Caption = 'Ingredient Content Code';
            ToolTip = 'Specifies the Ingredient Content Code.';
            TableRelation = "BET FN Ingredient Content";
        }
        field(2; Fibre; Code[10])
        {
            Caption = 'Fibre';
            ToolTip = 'Specifies the Fibre.';
            TableRelation = "BET FN Fibre";
        }
        field(3; "Fibre Description"; Text[50])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("BET FN Fibre".Description where("Code" = field(Fibre)));
            Editable = false;
            Caption = 'Fibre Description';
            ToolTip = 'Specifies the Fibre Description.';
        }
        field(4; "Fibre %"; Decimal)
        {
            Caption = 'Fibre %';
            ToolTip = 'Specifies the Percentage.';
            MinValue = 0;
            MaxValue = 100;
            DecimalPlaces = 0 : 2;
        }
    }

    keys
    {
        key(Key1; "Ingredient Content", Fibre)
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        // Add changes to field groups here
    }


}