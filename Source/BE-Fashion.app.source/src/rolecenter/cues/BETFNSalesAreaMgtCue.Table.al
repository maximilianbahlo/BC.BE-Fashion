/// <summary>
/// [cues]
/// Modules: 
/// </summary>
table 5232731 "BET FN Sales Area Mgt Cue"
{
    // BEDAV USC 13.07.16 Tabelle angelegt, auf Basis Vorlage aus ENTW_FN_Demo_2016 (Ticket 719)

    Caption = 'Sales Area Managment Cue';

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Primary Key';
        }
        field(11; "Location Filter"; Code[10])
        {
            Caption = 'Location Filter';
            Editable = false;
            FieldClass = FlowFilter;
        }
        field(20; "Date Filter"; Date)
        {
            Caption = 'Date Filter';
            Editable = false;
            FieldClass = FlowFilter;
        }
        field(53; "Transfer Orders All"; Integer)
        {
            CalcFormula = Count("Transfer Header");
            Caption = 'Transfer Orders - All';
            Editable = false;
            FieldClass = FlowField;
        }
        field(59; "Item Restacking"; Integer)
        {
            CalcFormula = Count("BET FN Item Restg Header");
            Caption = 'Item Restacking';
            Editable = false;
            FieldClass = FlowField;
        }
        field(62; "Purchase Orders All"; Integer)
        {
            CalcFormula = Count("Purchase Header" WHERE("Document Type" = CONST(Order)));
            Caption = 'Purchase Orders - All';
            Editable = false;
            FieldClass = FlowField;
        }
        field(100; "Label Print Jobs - All"; Integer)
        {
            CalcFormula = Count("BET FN Label Print Job Header");
            Caption = 'Label Print Jobs - All';
            Description = 'beterna THK 17.04.20';
            Editable = false;
            FieldClass = FlowField;
        }
        field(101; "Label Print Jobs Released"; Integer)
        {
            CalcFormula = Count("BET FN Label Print Job Header" WHERE(Status = CONST(Released)));
            Caption = 'Label Print Jobs - Released';
            Description = 'beterna THK 17.04.20';
            Editable = false;
            FieldClass = FlowField;
        }
        field(102; "Distribution - All"; Integer)
        {
            BlankZero = true;
            CalcFormula = Count("BET FN Distribution Hdr Purch");
            Caption = 'Distribution - All';
            Editable = false;
            FieldClass = FlowField;
        }
        field(103; "Distribution - Open"; Integer)
        {
            BlankZero = true;
            CalcFormula = Count("BET FN Distribution Hdr Purch" WHERE(Stored = CONST(false)));
            Caption = 'Distribution - Open';
            Editable = false;
            FieldClass = FlowField;
        }
        field(104; "NOS from Location Inventory"; Integer)
        {
            BlankZero = true;
            CalcFormula = Count("BET FN Replenishment Header" WHERE("Type of Replenishment" = CONST("From Location")));
            Caption = 'NOS from Location Inventory';
            Editable = false;
            FieldClass = FlowField;
        }
        field(105; "NOS from Order"; Integer)
        {
            BlankZero = true;
            CalcFormula = Count("BET FN Replenishment Header" WHERE("Type of Replenishment" = FILTER(<> "From Location")));
            Caption = 'NOS from Order';
            Editable = false;
            FieldClass = FlowField;
        }
        field(106; "Price Management - Open"; Integer)
        {
            BlankZero = true;
            CalcFormula = Count("BET FN Price Mgt Header" WHERE(Status = CONST(Open)));
            Caption = 'Price Management - Open';
            Editable = false;
            FieldClass = FlowField;
        }
        field(107; "Price Management - Released"; Integer)
        {
            BlankZero = true;
            CalcFormula = Count("BET FN Price Mgt Header" WHERE(Status = CONST(Released)));
            Caption = 'Price Management - Released';
            Editable = false;
            FieldClass = FlowField;
        }
        field(108; "Price Management - Posted"; Integer)
        {
            BlankZero = true;
            CalcFormula = Count("BET FN Posted Price Mgt Header");
            Caption = 'Price Management - Posted';
            Editable = false;
            FieldClass = FlowField;
        }
        field(111; "NOS Items"; Integer)
        {
            BlankZero = true;
            CalcFormula = Count(Item WHERE("BET FN NOS" = CONST(true)));
            Caption = 'NOS Items';
            Editable = false;
            FieldClass = FlowField;
        }
        field(112; "NOS Item Colours"; Integer)
        {
            BlankZero = true;
            CalcFormula = Count("BET FN Colours Assigned" WHERE(NOS = CONST(true)));
            Caption = 'NOS Item Colours';
            Editable = false;
            FieldClass = FlowField;
        }
        field(113; "NOS Locations"; Integer)
        {
            BlankZero = true;
            CalcFormula = Count(Location WHERE("BET FN Replenishment From Loc" = FILTER(<> '')));
            Caption = 'NOS Locations';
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

