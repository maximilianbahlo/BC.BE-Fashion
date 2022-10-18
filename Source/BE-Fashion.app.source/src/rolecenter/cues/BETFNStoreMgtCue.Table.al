/// <summary>
/// [cues]
/// Modules: 
/// </summary>
table 5079234 "BET FN Store Mgt Cue"
{
    Caption = 'Store Managment Cue';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Primary Key';
        }
        field(10; "Date Filter"; Date)
        {
            Caption = 'Date Filter';
            Editable = false;
            FieldClass = FlowFilter;
        }
        field(11; "Location Filter"; Code[10])
        {
            Caption = 'Location Filter';
            Editable = false;
            FieldClass = FlowFilter;
        }
        field(50; "Sales Orders"; Integer)
        {
            CalcFormula = Count("Sales Header" WHERE("Document Type" = CONST(Order),
                                                     "Location Code" = FIELD("Location Filter")));
            Caption = 'Sales Orders';
            Editable = false;
            FieldClass = FlowField;
        }
        field(51; "Warehouse Receipts"; Integer)
        {
            CalcFormula = Count("Warehouse Receipt Header" WHERE("Location Code" = FIELD("Location Filter")));
            Caption = 'Warehouse Receipts';
            Editable = false;
            FieldClass = FlowField;
        }
        field(52; "Sales Return Orders"; Integer)
        {
            CalcFormula = Count("Sales Header" WHERE("Document Type" = CONST("Return Order"),
                                                     "Location Code" = FIELD("Location Filter")));
            Caption = 'Sales Return Orders';
            Editable = false;
            FieldClass = FlowField;
        }
        field(53; "Transfer Orders to Location"; Integer)
        {
            CalcFormula = Count("Transfer Header" WHERE("Transfer-to Code" = FIELD("Location Filter"),
                                                         Status = FILTER(Released)));
            Caption = 'Transfer Orders to Location';
            Editable = false;
            FieldClass = FlowField;
        }
        field(54; Packages; Integer)
        {
            CalcFormula = Count("BET FN Package Header");
            Caption = 'Packages';
            Editable = false;
            FieldClass = FlowField;
        }
        field(55; "Warehouse Shipments"; Integer)
        {
            CalcFormula = Count("Warehouse Shipment Header" WHERE("Location Code" = FIELD("Location Filter")));
            Caption = 'Warehouse Shipments';
            Editable = false;
            FieldClass = FlowField;
        }
        field(56; "Purchase Return Orders"; Integer)
        {
            CalcFormula = Count("Purchase Header" WHERE("Document Type" = CONST("Return Order"),
                                                     "Location Code" = FIELD("Location Filter")));
            Caption = 'Purchase Return Orders';
            Editable = false;
            FieldClass = FlowField;
        }
        field(57; "Transfer Orders from Location"; Integer)
        {
            CalcFormula = Count("Transfer Header" WHERE("Transfer-from Code" = FIELD("Location Filter"),
                                                         Status = FILTER(Released)));
            Caption = 'Transfer Orders from Location';
            Editable = false;
            FieldClass = FlowField;
        }
        field(58; "Price Management - Posted"; Integer)
        {
            CalcFormula = Count("BET FN Posted Price Mgt Header");
            Caption = 'Price Management - Posted';
            Editable = false;
            FieldClass = FlowField;
            BlankZero = true;
        }
        field(59; "Price Management - Open"; Integer)
        {
            CalcFormula = Count("BET FN Price Mgt Header" where(Status = filter(Open)));
            Caption = 'Price Management - Open';
            Editable = false;
            FieldClass = FlowField;
            BlankZero = true;
        }
        field(60; "Label Print Jobs - Open"; Integer)
        {
            CalcFormula = Count("BET FN Label Print Job Header" where(Status = const(Open)));
            Caption = 'Label Print Jobs - Open';
            Editable = false;
            FieldClass = FlowField;
        }
        field(61; "Label Print Jobs - Released"; Integer)
        {
            CalcFormula = Count("BET FN Label Print Job Header" WHERE(Status = CONST(Released)));
            Caption = 'Label Print Jobs - Released';
            Editable = false;
            FieldClass = FlowField;
        }
        field(62; "Purchase Orders"; Integer)
        {
            CalcFormula = Count("Purchase Header" WHERE("Document Type" = CONST(Order),
                                                       "Location Code" = FIELD("Location Filter")));
            Caption = 'Purchase Orders';
            Editable = false;
            FieldClass = FlowField;
        }
        field(63; "Packages In Transit To Store"; Integer)
        {
            CalcFormula = Count("BET FN Package Header Archive" where("Package Received" = const(false),
                                                                      "BET FN Receiving Location Code" = field("Location Filter")));
            Caption = 'Packages in transit to Store';
            Editable = false;
            FieldClass = FlowField;
        }
        field(64; "Packages to be Claimed"; Integer)
        {
            CalcFormula = Count("BET FN Package Header Archive" where("Package Received" = const(true),
                                                                      "Package Claimed" = const(false),
                                                                      "BET FN Receiving Location Code" = field("Location Filter")));
            Caption = 'Packages to be Claimed';
            Editable = false;
            FieldClass = FlowField;
        }
        field(70; "Item Request To Ship"; Integer)
        {
            CalcFormula = Count("Transfer Header" where("BET FN Source Type2" = const("Item Request"),
                                                        "Transfer-from Code" = field("Location Filter"),
                                                        "BET FN Outstanding Quantity" = filter(> 0),
                                                        Status = filter(Released)));
            Caption = 'Item Request To Ship';
            Editable = false;
            FieldClass = FlowField;
        }
        field(71; "Received not informed"; Integer)
        {
            CalcFormula = Count("BET FN Item Request Header" where("Last Receipt Date" = filter(<> ''),
                                                                "Contact informed" = filter(false)));
            Caption = 'Received not informed';
            Editable = false;
            FieldClass = FlowField;
        }
        field(72; "Canceled not informed"; Integer)
        {
            CalcFormula = Count("BET FN Item Request Header" where(Canceled = filter(true),
                                                                "Contact informed" = filter(false)));
            Caption = 'Canceled not informed';
            Editable = false;
            FieldClass = FlowField;
        }
        field(73; "Open Scan Check Phys. Inv. Rec"; Integer)
        {
            CalcFormula = Count("Phys. Invt. Record Header" where(Status = filter(Open),
                                                                "Location Code" = field("Location Filter")));
            Caption = 'Open Scan Check Phys. Inv. Rec';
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

