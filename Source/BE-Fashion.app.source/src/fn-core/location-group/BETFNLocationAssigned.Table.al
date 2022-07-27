/// <summary>
/// [location-group]
/// Modules: 
/// </summary>
table 5079409 "BET FN Location Assigned"
{
    Caption = 'Location assigned';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Location Group Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Group Code';
            TableRelation = "BET FN Location Group";
        }
        field(2; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location WHERE("Use As In-Transit" = CONST(false));
        }
        field(3; "Location Name"; Text[100])
        {

            CalcFormula = Lookup(Location.Name WHERE(Code = FIELD("Location Code")));
            Caption = 'Location Name';
            Description = 'BEDAV USC 14.07.14';
            Editable = false;
            FieldClass = FlowField;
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

