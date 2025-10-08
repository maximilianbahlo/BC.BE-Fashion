/// <summary>
/// [pmde]
/// Modules:
/// </summary>
table 5407685 "BET FN MDE Cue"
{
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Primary Key"; Integer)
        {
            Caption = 'Primary Key';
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
            CalcFormula = count("Warehouse Activity Header" where(Type = const(Pick),
                                                                   "Location Code" = field("Location Filter"),
                                                                   "Assigned User ID" = field("User Filter"),
                                                                   "BET FN Picking Type" = const("Single Order")));
            Caption = 'Whse. Single Picks (assigned)';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Picking Documents for Single Orders, which are signed.';
        }
        field(5; "Whse. Single Picks (unsigned)"; Integer)
        {
            CalcFormula = count("Warehouse Activity Header" where(Type = const(Pick),
                                                                   "Location Code" = field("Location Filter"),
                                                                   "Assigned User ID" = const(''),
                                                                   "BET FN Picking Type" = const("Single Order")));
            Caption = 'Whse. Single Picks (unsigned)';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Picking Documents for Single Orders, which are unsigned.';
        }
        field(6; "Whse. Multi Picks (assigned)"; Integer)
        {
            CalcFormula = count("Warehouse Activity Header" where(Type = const(Pick),
                                                                   "Location Code" = field("Location Filter"),
                                                                   "Assigned User ID" = field("User Filter"),
                                                                   "BET FN Picking Type" = const("Multi Order")));
            Caption = 'Whse. Mulit Picks (assigned)';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Picking Documents for Multi Orders, which are signed.';
        }
        field(7; "Whse. Multi Picks (unsigned)"; Integer)
        {
            CalcFormula = count("Warehouse Activity Header" where(Type = const(Pick),
                                                                   "Location Code" = field("Location Filter"),
                                                                   "Assigned User ID" = const(''),
                                                                   "BET FN Picking Type" = const("Multi Order")));
            Caption = 'Whse. Mulit Picks (unsigned)';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Picking Documents for Multi Orders, which are unsigned.';
        }
        field(8; "Whse.OneItem Picks (assigned)"; Integer)
        {
            CalcFormula = count("Warehouse Activity Header" where(Type = const(Pick),
                                                                   "Location Code" = field("Location Filter"),
                                                                   "Assigned User ID" = field("User Filter"),
                                                                   "BET FN Picking Type" = const("One Item Order")));
            Caption = 'Whse.OneItem Picks (assigned)';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Picking Documents for One Item Orders, which are signed.';
        }
        field(9; "Whse.OneItemPicks (unsigned)"; Integer)
        {
            CalcFormula = count("Warehouse Activity Header" where(Type = const(Pick),
                                                                   "Location Code" = field("Location Filter"),
                                                                   "Assigned User ID" = const(''),
                                                                   "BET FN Picking Type" = const("One Item Order")));
            Caption = 'Whse.OneItemPicks (unsigned)';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the Picking Documents for One Item Orders, which are unsigned.';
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

