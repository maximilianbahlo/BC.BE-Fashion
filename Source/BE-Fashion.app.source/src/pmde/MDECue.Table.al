/// <summary>
/// [pmde]
/// Modules: 
/// </summary>
/// <summary>
/// 
/// Modules: [pmde]
/// </summary>
table 5407685 "MDE Cue"
{

    fields
    {
        field(1; "Primary Key"; Integer)
        {
            Caption = 'Primary Key';
            DataClassification = ToBeClassified;
        }
        field(2; "Location Filter"; Code[10])
        {
            Caption = 'Location Filter';
            FieldClass = FlowFilter;
            TableRelation = Location;
        }
        field(3; "User Filter"; Code[50])
        {
            Caption = 'User Filter';
            FieldClass = FlowFilter;
        }
        field(4; "Whse. Single Picks (assigned)"; Integer)
        {
            CalcFormula = Count("Warehouse Activity Header" WHERE(Type = CONST(Pick),
                                                                   "Location Code" = FIELD("Location Filter"),
                                                                   "Assigned User ID" = FIELD("User Filter"),
                                                                   "Picking Type" = CONST("Single Order")));
            Caption = 'Whse. Single Picks (assigned)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5; "Whse. Single Picks (unsigned)"; Integer)
        {
            CalcFormula = Count("Warehouse Activity Header" WHERE(Type = CONST(Pick),
                                                                   "Location Code" = FIELD("Location Filter"),
                                                                   "Assigned User ID" = CONST(''),
                                                                   "Picking Type" = CONST("Single Order")));
            Caption = 'Whse. Single Picks (unsigned)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(6; "Whse. Multi Picks (assigned)"; Integer)
        {
            CalcFormula = Count("Warehouse Activity Header" WHERE(Type = CONST(Pick),
                                                                   "Location Code" = FIELD("Location Filter"),
                                                                   "Assigned User ID" = FIELD("User Filter"),
                                                                   "Picking Type" = CONST("Multi Order")));
            Caption = 'Whse. Mulit Picks (assigned)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(7; "Whse. Multi Picks (unsigned)"; Integer)
        {
            CalcFormula = Count("Warehouse Activity Header" WHERE(Type = CONST(Pick),
                                                                   "Location Code" = FIELD("Location Filter"),
                                                                   "Assigned User ID" = CONST(''),
                                                                   "Picking Type" = CONST("Multi Order")));
            Caption = 'Whse. Mulit Picks (unsigned)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(8; "Whse.OneItem Picks (assigned)"; Integer)
        {
            CalcFormula = Count("Warehouse Activity Header" WHERE(Type = CONST(Pick),
                                                                   "Location Code" = FIELD("Location Filter"),
                                                                   "Assigned User ID" = FIELD("User Filter"),
                                                                   "Picking Type" = CONST("One Item Order")));
            Caption = 'Whse.OneItem Picks (assigned)';
            Editable = false;
            FieldClass = FlowField;
        }
        field(9; "Whse.OneItemPicks (unsigned)"; Integer)
        {
            CalcFormula = Count("Warehouse Activity Header" WHERE(Type = CONST(Pick),
                                                                   "Location Code" = FIELD("Location Filter"),
                                                                   "Assigned User ID" = CONST(''),
                                                                   "Picking Type" = CONST("One Item Order")));
            Caption = 'Whse.OneItemPicks (unsigned)';
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "Primary Key")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
    }
}

