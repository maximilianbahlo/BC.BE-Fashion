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
            Caption = 'Warehouse Receipts - All';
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

