/// <summary>
/// [cues]
/// Modules: 
/// </summary>
table 5232651 "BET FN BE Warehouse Cue"
{
    Caption = 'BE-Warehouse Cue';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;
    ObsoleteState = Pending;
    ObsoleteReason = '#38399 Pending removal - Cue is not used in any Role Center (will be removed on version 29)';
    ObsoleteTag = '26.1';

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
        }
        field(20; "Date Filter"; Date)
        {

            Caption = 'Date Filter';
            Editable = false;
            FieldClass = FlowFilter;
        }
        field(21; "Location Filter"; Code[10])
        {

            Caption = 'Location Filter';
            FieldClass = FlowFilter;
            TableRelation = Location;
        }
        field(22; "Location Filter WHS"; Code[10])
        {

            Caption = 'Location Filter WHS';
            Editable = false;
            FieldClass = FlowFilter;
        }
        field(100; "Purchase Orders"; Integer)
        {

            BlankZero = true;
            CalcFormula = count("Purchase Header" where(Status = filter(>= Released),
                                                         "Expected Receipt Date" = field("Date Filter"),
                                                         "Location Code" = field("Location Filter")));
            Caption = 'Purchase Orders';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Purchase Orders field.';
        }
        field(101; Advices; Integer)
        {

            BlankZero = true;
            CalcFormula = count("BET FN Advice Header" where("Expected Receipt Date" = field("Date Filter"),
                                                       "Location Code" = field("Location Filter")));
            Caption = 'Advices';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Advices field.';
        }
        field(102; "Whse. Receipt Documents"; Integer)
        {

            BlankZero = true;
            CalcFormula = count("Warehouse Receipt Header" where("BET FN Expected Receipt Date" = field("Date Filter"),
                                                                  "Location Code" = field("Location Filter WHS")));
            Caption = 'Whse. Receipt Documents';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Whse. Receipt Documents field.';
        }
        field(110; "Sales Orders"; Integer)
        {

            BlankZero = true;
            CalcFormula = count("Sales Header" where("Shipment Date" = field("Date Filter"),
                                                      "Location Code" = field("Location Filter")));
            Caption = 'Sales Orders';
            Editable = false;
            FieldClass = FlowField;
        }
        field(111; "Whse. Shipments Documents"; Integer)
        {

            BlankZero = true;
            CalcFormula = count("Warehouse Shipment Header" where("Shipment Date" = field("Date Filter"),
                                                                   "Location Code" = field("Location Filter WHS")));
            Caption = 'Whse. Shipments Documents';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Whse. Shipments Documents field.';
        }
        field(120; "From Transfer Orders"; Integer)
        {

            BlankZero = true;
            CalcFormula = count("Transfer Header" where("Shipment Date" = field("Date Filter"),
                                                         "Transfer-from Code" = field("Location Filter")));
            Caption = 'Transfer Orders';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Transfer Orders field.';
        }
        field(121; "To Transfer Orders"; Integer)
        {

            BlankZero = true;
            CalcFormula = count("Transfer Header" where("Shipment Date" = field("Date Filter"),
                                                         "Transfer-to Code" = field("Location Filter")));
            Caption = 'Transfer Orders';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Transfer Orders field.';
        }
        field(122; "Whse. Activities"; Integer)
        {

            BlankZero = true;
            CalcFormula = count("Warehouse Activity Header" where(Type = filter(Movement),
                                                                   "Location Code" = field("Location Filter")));
            Caption = 'Whse. Activities';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Whse. Activities field.';
        }
    }

    keys
    {
        key(Key1; "Primary Key")
        {
            Clustered = true;
        }
    }
}

