/// <summary>
/// [cues]
/// Modules: 
/// </summary>
tableextension 5232699 "BET FN Sales Cue Ext" extends "Sales Cue"
{
    // Fashion FK
    // 
    // BEDAV LT 20.04.15 Field 5079256
    // BEDAV SF 26.02.16 new field 5079257 Frachtkosten
    // BEDAV SF 16.03.16 new fields 5079258..5079259
    // BEDAV SF 30.05.16 new field 5079262..5079263

    fields
    {
        field(5079200; "BET FN Overdue Date Filter"; Date)
        {

            Caption = 'Overdue Date Filter';
            Editable = false;
            FieldClass = FlowFilter;
        }
        field(5079250; "BET FN Sales Orders All"; Integer)
        {

            CalcFormula = Count("Sales Header" WHERE("Document Type" = FILTER(Order)));
            Caption = 'Sales Orders - All';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079251; "BET FN Sales Orders Overdue"; Integer)
        {

            CalcFormula = Count("Sales Header" WHERE("Document Type" = FILTER(Order),
                                                      "Shipment Date" = FIELD("BET FN Overdue Date Filter"),
                                                      "Completely Shipped" = FILTER(false)));
            Caption = 'Sales Orders - Overdue';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079255; "BET FN Sales Invoices All"; Integer)
        {

            CalcFormula = Count("Sales Header" WHERE("Document Type" = CONST(Invoice)));
            Caption = 'Sales Invoices - All';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079256; "BET FN Shipped Not Invoiced"; Integer)
        {

            CalcFormula = Count("Sales Shipment Header" WHERE("BET FN Shipped Not Invoiced" = FILTER(true)));
            Caption = 'Shipped Not Invoiced';
            Description = 'FN BEDAV LT 20.04.15';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079257; "BET FN Invoice Nd Frt Cst Chk"; Integer)
        {

            CalcFormula = Count("Sales Header" WHERE("Document Type" = CONST(Invoice),
                                                      "BET FN Need Freight Cost Check" = CONST(true),
                                                      "BET FN Freight Cost Checked" = CONST(false)));
            Caption = 'Invoice need Freight Cost Check';
            Description = 'FN FK BEDAV SF 26.02.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079258; "BET FN Whse Shpt Prepmt To Crt"; Integer)
        {

            CalcFormula = Count("Warehouse Shipment Header" WHERE("BET FN Prepayment Necessary" = CONST(true),
                                                                   "BET FN Prepayment Invoice Pstd" = CONST(false)));
            Caption = 'Whse.Ship.Prepayment to Create';
            Description = 'FN BEDAV SF 16.03.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079259; "BET FN Whse Shpt Prepmt NotPyd"; Integer)
        {

            CalcFormula = Count("Warehouse Shipment Header" WHERE("BET FN Prepayment Necessary" = CONST(true),
                                                                   "BET FN Prepayment Invoice Pstd" = CONST(true),
                                                                   "BET FN Advance Prepayments" = CONST(false)));
            Caption = 'Whse.Ship.Prepayment not Payed';
            Description = 'FN BEDAV SF 16.03.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079260; "BET FN Posted Invoices To Prt"; Integer)
        {

            CalcFormula = Count("Sales Invoice Header" WHERE("BET FN To Print" = CONST(true),
                                                              "BET FN Printed" = CONST(false)));
            Caption = 'Posted Invoices to Print';
            Description = 'FN BEDAV SF 24.03.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079261; "BET FN Posted Cr Memos To Prt"; Integer)
        {

            CalcFormula = Count("Sales Cr.Memo Header" WHERE("BET FN To Print" = CONST(true),
                                                              "BET FN Printed" = CONST(false)));
            Caption = 'Posted Credit Memos to Print';
            Description = 'FN BEDAV SF 24.03.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079262; "BET FN Not Released QC Docs"; Integer)
        {

            CalcFormula = Count("BET FN Quality Check Header" WHERE("QM Released (Yes/No)" = CONST(false),
                                                              Finished = CONST(false)));
            Caption = 'Not Relased QC Documents';
            Description = 'BEDAV SF 30.05.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079263; "BET FN Not Finished QC Docs"; Integer)
        {

            CalcFormula = Count("BET FN Quality Check Header" WHERE("QM Released (Yes/No)" = CONST(true),
                                                              Finished = CONST(false)));
            Caption = 'Not Finished QC Documents';
            Description = 'BEDAV SF 30.05.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079264; "BET FN Whse Shpt All"; Integer)
        {
            CalcFormula = Count("Warehouse Shipment Header");
            Caption = 'Whse. Shipments - All';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079265; "BET FN Whse Shpt Open"; Integer)
        {
            CalcFormula = Count("Warehouse Shipment Header" WHERE(Status = FILTER(Open)));
            Caption = 'Whse. Shipments - Open';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079266; "BET FN Whse Shpt Overdued"; Integer)
        {

            CalcFormula = Count("Warehouse Shipment Header" WHERE(Status = FILTER(Open),
                                                                 "Shipment Date" = FIELD("BET FN Overdue Date Filter")));
            Caption = 'Whse. Shipments - Overdue';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079267; "BET FN Sales Return Order All"; Integer)
        {
            CalcFormula = Count("Sales Header" WHERE("Document Type" = FILTER("Return Order")));
            Caption = 'Sales Return Orders - All';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079268; "BET FN Sales Credit Memo All"; Integer)
        {
            CalcFormula = Count("Sales Header" WHERE("Document Type" = FILTER("Credit Memo")));
            Caption = 'Sales Credit Memo - All';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079269; "BET FN Sales Orders Open"; Integer)
        {

            CalcFormula = Count("Sales Header" WHERE("Document Type" = FILTER(Order),
                                                      Status = const(Open)));
            Caption = 'Sales Orders - Open';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079270; "BET FN Re. Rec. not Credited"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = Count("Return Receipt Header" WHERE("BET FN Returned Not Credited" = FILTER(true))); // "Office Employee"=FIELD(Office Employee Filter) not exist
            Caption = 'Return Receipts not credited';
        }
    }
}
