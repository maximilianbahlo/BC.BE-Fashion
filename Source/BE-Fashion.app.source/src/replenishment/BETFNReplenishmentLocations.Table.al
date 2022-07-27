/// <summary>
/// [replenishment]
/// Modules: 
/// </summary>
table 5079373 "BET FN Replenishment Locations"
{
    // Fashion NOS

    Caption = 'Replenishment Locations';
    DrillDownPageID = "BET FN Replenishment Locations";
    LookupPageID = "BET FN Replenishment Locations";
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Location Code"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Location Code';
            TableRelation = Location;
        }
        field(2; "Starting Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Starting Date';

            trigger OnValidate()
            var
                ReplenishmentMgt_LC: Codeunit "BET FN Replenishment Mgt";
            begin
                ReplenishmentMgt_LC.CheckStartEndDate("Starting Date", "Ending Date");
            end;
        }
        field(3; "Ending Date"; Date)
        {
            DataClassification = CustomerContent;
            Caption = 'Ending Date';

            trigger OnValidate()
            var
                ReplenishmentMgt_LC: Codeunit "BET FN Replenishment Mgt";
            begin
                ReplenishmentMgt_LC.CheckStartEndDate("Starting Date", "Ending Date");
            end;
        }
        field(4; "Location Name"; Text[100])
        {

            CalcFormula = Lookup(Location.Name WHERE(Code = FIELD("Location Code")));
            Caption = 'Location Name';
            Editable = false;
            FieldClass = FlowField;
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

