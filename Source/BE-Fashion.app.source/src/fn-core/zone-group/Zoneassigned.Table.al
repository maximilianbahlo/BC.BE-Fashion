/// <summary>
/// [zone-group]
/// Modules: 
/// </summary>
table 5232655 "Zone assigned"
{
    Caption = 'Zone assigned';
    DrillDownPageID = "Zone Assigned";
    LookupPageID = "Zone Assigned";

    fields
    {
        field(1; "Zone Group"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Zone Group';
            TableRelation = "Zone Group";
        }
        field(2; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            NotBlank = true;
            TableRelation = Location;
        }
        field(3; "Zone Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Zone Code';
            NotBlank = true;
            TableRelation = Zone.Code WHERE("Location Code" = FIELD("Location Code"));
        }
        field(4; "Zone Description"; Text[100])
        {

            CalcFormula = Lookup (Zone.Description WHERE("Location Code" = FIELD("Location Code"),
                                                         Code = FIELD("Zone Code")));
            Caption = 'Zone Description';
            Editable = false;
            FieldClass = FlowField;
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

