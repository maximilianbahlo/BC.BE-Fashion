/// <summary>
/// [location-group]
/// Modules: 
/// </summary>
table 5079409 "BET FN Location Assigned"
{
    Caption = 'Location assigned';
    DataClassification = CustomerContent;
    LookupPageId = "BET FN Location Assigned";
    DrillDownPageId = "BET FN Location Assigned";
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Location Group Code"; Code[10])
        {
            Caption = 'Location Group Code';
            TableRelation = "BET FN Location Group";
        }
        field(2; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location where("Use As In-Transit" = const(false));
            ToolTip = 'Specifies the location code.';
        }
        field(3; "Location Name"; Text[100])
        {

            CalcFormula = lookup(Location.Name where(Code = field("Location Code")));
            Caption = 'Location Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the location name.';
        }
    }

    keys
    {
        key(Key1; "Location Group Code", "Location Code")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;
}

