/// <summary>
/// [cues]
/// Modules: 
/// </summary>
tableextension 5232699 "Sales Cue Ext" extends "Sales Cue"
{
    // Fashion FK
    // 
    // BEDAV LT 20.04.15 Field 5079256
    // BEDAV SF 26.02.16 new field 5079257 Frachtkosten
    // BEDAV SF 16.03.16 new fields 5079258..5079259
    // BEDAV SF 30.05.16 new field 5079262..5079263

    fields
    {
        field(5079200; "Overdue Date Filter"; Date)
        {

            Caption = 'Overdue Date Filter';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowFilter;
        }
        field(5079250; "Sales Orders - All"; Integer)
        {

            CalcFormula = Count ("Sales Header" WHERE("Document Type" = FILTER(Order)));
            Caption = 'Sales Orders - All';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079251; "Sales Orders - Overdue"; Integer)
        {

            CalcFormula = Count ("Sales Header" WHERE("Document Type" = FILTER(Order),
                                                      "Shipment Date" = FIELD("Overdue Date Filter"),
                                                      "Completely Shipped" = FILTER(false)));
            Caption = 'Sales Orders - Overdue';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079255; "Sales Invoices - All"; Integer)
        {

            CalcFormula = Count ("Sales Header" WHERE("Document Type" = CONST(Invoice)));
            Caption = 'Sales Invoices - All';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079256; "Shipped Not Invoiced"; Integer)
        {

            CalcFormula = Count ("Sales Shipment Header" WHERE("Shipped Not Invoiced" = FILTER(true)));
            Caption = 'Shipped Not Invoiced';
            Description = 'FN BEDAV LT 20.04.15';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079257; "Inv. need Freight Cost Check"; Integer)
        {

            CalcFormula = Count ("Sales Header" WHERE("Document Type" = CONST(Invoice),
                                                      "Need Freight Cost Check" = CONST(true),
                                                      "Freight Cost Checked" = CONST(false)));
            Caption = 'Invoice need Freight Cost Check';
            Description = 'FN FK BEDAV SF 26.02.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079258; "Whse.Ship.Prepayment to Create"; Integer)
        {

            CalcFormula = Count ("Warehouse Shipment Header" WHERE("Prepayment Necessary" = CONST(true),
                                                                   "Prepayment Invoice Posted" = CONST(false)));
            Caption = 'Whse.Ship.Prepayment to Create';
            Description = 'FN BEDAV SF 16.03.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079259; "Whse.Ship.Prepayment not Payed"; Integer)
        {

            CalcFormula = Count ("Warehouse Shipment Header" WHERE("Prepayment Necessary" = CONST(true),
                                                                   "Prepayment Invoice Posted" = CONST(true),
                                                                   "Advance Prepayments" = CONST(false)));
            Caption = 'Whse.Ship.Prepayment not Payed';
            Description = 'FN BEDAV SF 16.03.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079260; "Posted Invoices to Print"; Integer)
        {

            CalcFormula = Count ("Sales Invoice Header" WHERE("To Print" = CONST(true),
                                                              Printed = CONST(false)));
            Caption = 'Posted Invoices to Print';
            Description = 'FN BEDAV SF 24.03.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079261; "Posted Cr.Memos to Print"; Integer)
        {

            CalcFormula = Count ("Sales Cr.Memo Header" WHERE("To Print" = CONST(true),
                                                              Printed = CONST(false)));
            Caption = 'Posted Invoices to Print';
            Description = 'FN BEDAV SF 24.03.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079262; "Not Relased QC Documents"; Integer)
        {

            CalcFormula = Count ("Quality Check Header" WHERE("QM Released (Yes/No)" = CONST(false),
                                                              Finished = CONST(false)));
            Caption = 'Not Relased QC Documents';
            Description = 'BEDAV SF 30.05.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079263; "Not Finished QC Documents"; Integer)
        {

            CalcFormula = Count ("Quality Check Header" WHERE("QM Released (Yes/No)" = CONST(true),
                                                              Finished = CONST(false)));
            Caption = 'Not Finished QC Documents';
            Description = 'BEDAV SF 30.05.16';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}
