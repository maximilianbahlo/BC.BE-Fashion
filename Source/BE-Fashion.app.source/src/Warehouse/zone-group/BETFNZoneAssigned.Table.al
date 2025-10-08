/// <summary>
/// [zone-group]
/// Modules: 
/// </summary>
table 5232655 "BET FN Zone Assigned"
{
    Caption = 'Zone assigned';
    DrillDownPageId = "BET FN Zone Assigned";
    LookupPageId = "BET FN Zone Assigned";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Zone Group"; Code[10])
        {
            Caption = 'Zone Group';
            TableRelation = "BET FN Zone Group";
            ToolTip = 'Specifies the Zone Group.';
        }
        field(2; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            NotBlank = true;
            TableRelation = Location;
            ToolTip = 'Specifies the Location Code.';
        }
        field(3; "Zone Code"; Code[10])
        {
            Caption = 'Zone Code';
            NotBlank = true;
            TableRelation = Zone.Code where("Location Code" = field("Location Code"));
            ToolTip = 'Specifies the Zone Code.';
        }
        field(4; "Zone Description"; Text[100])
        {

            CalcFormula = lookup(Zone.Description where("Location Code" = field("Location Code"),
                                                         Code = field("Zone Code")));
            Caption = 'Zone Description';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Zone Description.';
        }
    }

    keys
    {
        key(Key1; "Zone Group", "Location Code", "Zone Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

