/// <summary>
/// [replenishment]
/// Modules: 
/// </summary>
table 5079373 "BET FN Replenishment Locations"
{
    // Fashion NOS

    Caption = 'Replenishment Locations';
    DrillDownPageId = "BET FN Replenishment Locations";
    LookupPageId = "BET FN Replenishment Locations";
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Location Code"; Code[10])
        {
            Caption = 'Location Code';
            TableRelation = Location;
            ToolTip = 'Specifies the Location Code.';
        }
        field(2; "Starting Date"; Date)
        {
            Caption = 'Starting Date';
            ToolTip = 'Specifies the Starting Date.';
            trigger OnValidate()
            var
                ReplenishmentMgt_LC: Codeunit "BET FN Replenishment Mgt";
            begin
                ReplenishmentMgt_LC.CheckStartEndDate("Starting Date", "Ending Date");
            end;
        }
        field(3; "Ending Date"; Date)
        {
            Caption = 'Ending Date';
            ToolTip = 'Specifies the Ending Date.';
            trigger OnValidate()
            var
                ReplenishmentMgt_LC: Codeunit "BET FN Replenishment Mgt";
            begin
                ReplenishmentMgt_LC.CheckStartEndDate("Starting Date", "Ending Date");
            end;
        }
        field(4; "Location Name"; Text[100])
        {

            CalcFormula = lookup(Location.Name where(Code = field("Location Code")));
            Caption = 'Location Name';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Location Name.';
        }
    }

    keys
    {
        key(Key1; "Location Code", "Starting Date")
        {
            Clustered = true;
        }
        key(Key2; "Starting Date")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin
        TestField("Location Code");
        TestField("Starting Date");
    end;

    trigger OnRename()
    var
        RenameNotAllowedErr: Label 'Rename not allowed.';
    begin
        Error(RenameNotAllowedErr);
    end;
}

