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

            CalcFormula = count("Sales Header" where("Document Type" = filter(Order)));
            Caption = 'Sales Orders - All';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079251; "BET FN Sales Orders Overdue"; Integer)
        {

            CalcFormula = count("Sales Header" where("Document Type" = filter(Order),
                                                      "Shipment Date" = field("BET FN Overdue Date Filter"),
                                                      "Completely Shipped" = filter(false)));
            Caption = 'Sales Orders - Overdue';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Sales Orders - Overdue field.';
        }
        field(5079255; "BET FN Sales Invoices All"; Integer)
        {

            CalcFormula = count("Sales Header" where("Document Type" = const(Invoice)));
            Caption = 'Sales Invoices - All';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Sales Invoices - All field.';
        }
        field(5079256; "BET FN Shipped Not Invoiced"; Integer)
        {

            CalcFormula = count("Sales Shipment Header" where("BET FN Shipped Not Invoiced" = filter(true)));
            Caption = 'Shipped Not Invoiced';
            Description = 'FN BEDAV LT 20.04.15';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Shipped Not Invoiced field.';
        }
        field(5079257; "BET FN Invoice Nd Frt Cst Chk"; Integer)
        {

            CalcFormula = count("Sales Header" where("Document Type" = const(Invoice),
                                                      "BET FN Need Freight Cost Check" = const(true),
                                                      "BET FN Freight Cost Checked" = const(false)));
            Caption = 'Invoice need Freight Cost Check';
            Description = 'FN FK BEDAV SF 26.02.16';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Inv. need Freight Cost Check field.';
        }
        field(5079258; "BET FN Whse Shpt Prepmt To Crt"; Integer)
        {

            CalcFormula = count("Warehouse Shipment Header" where("BET FN Prepayment Necessary" = const(true),
                                                                   "BET FN Prepayment Invoice Pstd" = const(false)));
            Caption = 'Whse.Ship.Prepayment to Create';
            Description = 'FN BEDAV SF 16.03.16';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Whse.Ship.Prepayment to Create field.';
        }
        field(5079259; "BET FN Whse Shpt Prepmt NotPyd"; Integer)
        {

            CalcFormula = count("Warehouse Shipment Header" where("BET FN Prepayment Necessary" = const(true),
                                                                   "BET FN Prepayment Invoice Pstd" = const(true),
                                                                   "BET FN Advance Prepayments" = const(false)));
            Caption = 'Whse.Ship.Prepayment not Payed';
            Description = 'FN BEDAV SF 16.03.16';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Whse.Ship.Prepayment not Payed field.';
        }
        field(5079260; "BET FN Posted Invoices To Prt"; Integer)
        {

            CalcFormula = count("Sales Invoice Header" where("BET FN To Print" = const(true),
                                                              "BET FN Printed" = const(false)));
            Caption = 'Posted Invoices to Print';
            Description = 'FN BEDAV SF 24.03.16';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Posted Invoices to Print field.';
        }
        field(5079261; "BET FN Posted Cr Memos To Prt"; Integer)
        {

            CalcFormula = count("Sales Cr.Memo Header" where("BET FN To Print" = const(true),
                                                              "BET FN Printed" = const(false)));
            Caption = 'Posted Credit Memos to Print';
            Description = 'FN BEDAV SF 24.03.16';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Posted Credit Memos to Print field.';
        }
        field(5079262; "BET FN Not Released QC Docs"; Integer)
        {

            CalcFormula = count("BET FN Quality Check Header" where("QM Released (Yes/No)" = const(false),
                                                              Finished = const(false)));
            Caption = 'Not Relased QC Documents';
            Description = 'BEDAV SF 30.05.16';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Not Relased QC Documents field.';
        }
        field(5079263; "BET FN Not Finished QC Docs"; Integer)
        {

            CalcFormula = count("BET FN Quality Check Header" where("QM Released (Yes/No)" = const(true),
                                                              Finished = const(false)));
            Caption = 'Not Finished QC Documents';
            Description = 'BEDAV SF 30.05.16';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Not Finished QC Documents field.';
        }
        field(5079264; "BET FN Whse Shpt All"; Integer)
        {
            CalcFormula = count("Warehouse Shipment Header");
            Caption = 'Whse. Shipments - All';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Whse. Shipments - All field.', Comment = '.';
        }
        field(5079265; "BET FN Whse Shpt Open"; Integer)
        {
            CalcFormula = count("Warehouse Shipment Header" where(Status = filter(Open)));
            Caption = 'Whse. Shipments - Open';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Whse. Shipments - Open field.', Comment = '.';
        }
        field(5079266; "BET FN Whse Shpt Overdued"; Integer)
        {

            CalcFormula = count("Warehouse Shipment Header" where(Status = filter(Open),
                                                                 "Shipment Date" = field("BET FN Overdue Date Filter")));
            Caption = 'Whse. Shipments - Overdue';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Whse. Shipments - Overdue field.', Comment = '.';
        }
        field(5079267; "BET FN Sales Return Order All"; Integer)
        {
            CalcFormula = count("Sales Header" where("Document Type" = filter("Return Order")));
            Caption = 'Sales Return Orders - All';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Sales Return Order - All field.';
        }
        field(5079268; "BET FN Sales Credit Memo All"; Integer)
        {
            CalcFormula = count("Sales Header" where("Document Type" = filter("Credit Memo")));
            Caption = 'Sales Credit Memo - All';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Sales Credit Memos - All field.';
        }
        field(5079269; "BET FN Sales Orders Open"; Integer)
        {

            CalcFormula = count("Sales Header" where("Document Type" = filter(Order),
                                                      Status = const(Open)));
            Caption = 'Sales Orders - Open';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Orders - Open field.';
        }
        field(5079270; "BET FN Re. Rec. not Credited"; Integer)
        {
            FieldClass = FlowField;
            Editable = false;
            CalcFormula = count("Return Receipt Header" where("BET FN Returned Not Credited" = filter(true))); // "Office Employee"=FIELD(Office Employee Filter) not exist
            Caption = 'Return Receipts not credited';
            ToolTip = 'Specifies the value of the Return Receipts Not Credited field';
        }
    }
}
