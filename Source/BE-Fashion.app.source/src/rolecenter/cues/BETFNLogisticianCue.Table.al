/// <summary>
/// [cues]
/// Modules: 
/// </summary>
table 5232581 "BET FN Logistician Cue"
{
    // BEDAV SF 16.03.16 new fields 60..61
    // BEDAV SF 30.05.16 new fields 62..63

    Caption = 'Logistician Cue';

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            DataClassification = CustomerContent;
            Caption = 'Primary Key';
        }
        field(10; "Due Date Filter"; Date)
        {
            Caption = 'Due Date Filter';
            Editable = false;
            FieldClass = FlowFilter;
        }
        field(11; "Overdue Date Filter"; Date)
        {

            Caption = 'Overdue Date Filter';
            Editable = false;
            FieldClass = FlowFilter;
        }
        field(12; "Date Filter"; Date)
        {

            Caption = 'Date Filter';
            Editable = false;
            FieldClass = FlowFilter;
        }
        field(13; "Date Filter2"; Date)
        {

            Caption = 'Date Filter2';
            Editable = false;
            FieldClass = FlowFilter;
        }
        field(14; "Location Filter"; Code[10])
        {

            Caption = 'Location Filter';
            Editable = false;
            FieldClass = FlowFilter;
        }
        field(20; "Advices - All"; Integer)
        {

            CalcFormula = Count("BET FN Advice Header");
            Caption = 'Advices - Alle';
            Editable = false;
            FieldClass = FlowField;
        }
        field(30; "Warehouse Receipts - All"; Integer)
        {

            CalcFormula = Count("Warehouse Receipt Header");
            Caption = 'Warehouse Receipts - All';
            Editable = false;
            FieldClass = FlowField;
        }
        field(40; "Warehouse Shipments - All"; Integer)
        {

            CalcFormula = Count("Warehouse Shipment Header");
            Caption = 'Warehouse Shipments - All';
            Editable = false;
            FieldClass = FlowField;
        }
        field(50; "Label Print Jobs - All"; Integer)
        {
            CalcFormula = Count("BET FN Label Print Job Header");
            Caption = 'Label Print Jobs - All';
            Editable = false;
            FieldClass = FlowField;
        }
        field(53; "Transfer Orders to Location"; Integer)
        {
            CalcFormula = Count("Transfer Header" WHERE("Transfer-to Code" = FIELD("Location Filter"),
                                                         Status = const(Released)));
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
                                                         Status = const(Released)));
            Caption = 'Transfer Orders from Location';
            Editable = false;
            FieldClass = FlowField;
        }
        field(60; "Whse.Ship.Prepayment to Create"; Integer)
        {

            CalcFormula = Count("Warehouse Shipment Header" WHERE("BET FN Prepayment Necessary" = CONST(true),
                                                                   "BET FN Prepayment Invoice Pstd" = CONST(false)));
            Caption = 'Whse.Ship.Prepayment to Create';
            Description = 'BEDAV SF 16.03.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(61; "Whse.Ship.Prepayment not Payed"; Integer)
        {

            CalcFormula = Count("Warehouse Shipment Header" WHERE("BET FN Prepayment Necessary" = CONST(true),
                                                                   "BET FN Prepayment Invoice Pstd" = CONST(true),
                                                                   "BET FN Advance Prepayments" = CONST(false)));
            Caption = 'Whse.Ship.Prepayment not Payed';
            Description = 'BEDAV SF 16.03.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(62; "Not Relased QC Documents"; Integer)
        {

            CalcFormula = Count("BET FN Quality Check Header" WHERE("QM Released (Yes/No)" = CONST(false),
                                                              Finished = CONST(false)));
            Caption = 'Not Relased QC Documents';
            Description = 'BEDAV SF 30.05.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(63; "Not Finished QC Documents"; Integer)
        {

            CalcFormula = Count("BET FN Quality Check Header" WHERE("QM Released (Yes/No)" = CONST(true),
                                                              Finished = CONST(false)));
            Caption = 'Not Finished QC Documents';
            Description = 'BEDAV SF 30.05.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079221; "BET FN Advices Overdue"; Integer)
        {

            CalcFormula = Count("BET FN Advice Header" WHERE("Expected Receipt Date" = FIELD("Overdue Date Filter")));
            Caption = 'Advices - Overdue';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079265; "BET FN Whse Shpt Open"; Integer)
        {
            CalcFormula = Count("Warehouse Shipment Header" WHERE(Status = const(Open)));
            Caption = 'Warehouse Shipments - Open';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079266; "BET FN Whse Shpt Overdued"; Integer)
        {
            CalcFormula = Count("Warehouse Shipment Header" WHERE(Status = const(Open),
                                                                 "Shipment Date" = FIELD("Overdue Date Filter")));
            Caption = 'Warehouse Shipments - Overdue';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079267; "BET FN Sales Return Order All"; Integer)
        {
            CalcFormula = Count("Sales Header" WHERE("Document Type" = const("Return Order")));
            Caption = 'Sales Return Orders - All';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079268; "BET FN Rcpt Books Not Finished"; Integer)
        {
            CalcFormula = Count("BET FN Receipt Book" WHERE(Status = filter(Open | "In Process")));
            Caption = 'Receipt Books - Not Finished';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079269; "BET FN Freight Documents Open"; Integer)
        {
            CalcFormula = Count("BET FN Freight Document Header" WHERE(Status = const(Open)));
            Caption = 'Freight Documents - Open';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079270; "BET FN Component Providing"; Integer)
        {
            CalcFormula = Count("BET FN Component Providing Hdr" WHERE("Providing Registered" = const(false)));
            Caption = 'Component Providing - Not Registered';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079271; "Label Print Jobs Open"; Integer)
        {
            CalcFormula = Count("BET FN Label Print Job Header" WHERE(Status = CONST(Open)));
            Caption = 'Label Print Jobs - Open';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079272; "Label Print Jobs Released"; Integer)
        {
            CalcFormula = Count("BET FN Label Print Job Header" WHERE(Status = const(Released)));
            Caption = 'Label Print Jobs - Released';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079273; "Logistic Corrections Open"; Integer)
        {
            CalcFormula = Count("BET FN Logistic Correction Hdr");
            Caption = 'Logistic Corrections - Open';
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

