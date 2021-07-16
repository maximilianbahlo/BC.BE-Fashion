/// <summary>
/// [cues]
/// Modules: 
/// </summary>
tableextension 5232568 "BET FN Purchase Cue Ext" extends "Purchase Cue"
{
    // BEDAV LT 20.04.15 Field 5079222
    // BEDAV SF 30.05.16 new fields 5079262..5079263

    fields
    {
        field(5079200; "BET FN Overdue Date Filter"; Date)
        {

            Caption = 'Overdue Date Filter';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowFilter;
        }
        field(5079205; "BET FN Purchase Invoices All"; Integer)
        {

            CalcFormula = Count("Purchase Header" WHERE("Document Type" = FILTER(Invoice)));
            Caption = 'Purchase Invoices - All';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079210; "BET FN Purchase Orders All"; Integer)
        {

            CalcFormula = Count("Purchase Header" WHERE("Document Type" = FILTER(Order)));
            Caption = 'Purchase Orders - All';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079211; "BET FN Purchase Orders Overdue"; Integer)
        {

            CalcFormula = Count("Purchase Header" WHERE("Document Type" = FILTER(Order),
                                                         "Expected Receipt Date" = FIELD("BET FN Overdue Date Filter"),
                                                         "BET FN Total Outstd Qty Items" = FILTER(> 0)));
            Caption = 'Purchase Orders - Overdue';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079215; "BET FN Purchase Cr Memos All"; Integer)
        {

            CalcFormula = Count("Purchase Header" WHERE("Document Type" = FILTER("Credit Memo")));
            Caption = 'Purchase Credit Memos - All';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079220; "BET FN Advices All"; Integer)
        {

            CalcFormula = Count("BET FN Advice Header");
            Caption = 'Advices - All';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079221; "BET FN Advices Overdue"; Integer)
        {

            CalcFormula = Count("BET FN Advice Header" WHERE("Expected Receipt Date" = FIELD("BET FN Overdue Date Filter")));
            Caption = 'Advices - Overdue';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079222; "BET FN Received Not Invoiced"; Integer)
        {

            CalcFormula = Count("Purch. Rcpt. Header" WHERE("BET FN Received Not Invoiced" = FILTER(true)));
            Caption = 'Received Not Invoiced';
            Description = 'FN BEDAV LT 20.04.15';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079262; "BET FN Not Released QC Docs"; Integer)
        {

            CalcFormula = Count("BET FN Quality Check Header" WHERE("QM Released (Yes/No)" = CONST(false),
                                                              Finished = CONST(false)));
            Caption = 'Not Relased QC Documents';
            Description = 'FN BEDAV SF 30.05.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079263; "BET FN Not Finished QC Docs"; Integer)
        {

            CalcFormula = Count("BET FN Quality Check Header" WHERE("QM Released (Yes/No)" = CONST(true),
                                                              Finished = CONST(false)));
            Caption = 'Not Finished QC Documents';
            Description = 'FN BEDAV SF 30.05.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079264; "BET FN Purchase Orders Open"; Integer)
        {
            CalcFormula = Count("Purchase Header" WHERE("Document Type" = FILTER(Order),
                                                         Status = filter(Open)));
            Caption = 'Purchase Orders - Open';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079265; "BET FN Purch Ord Pend Approval"; Integer)
        {
            CalcFormula = Count("Purchase Header" WHERE("Document Type" = FILTER(Order),
                                                         Status = filter("Pending Approval")));
            Caption = 'Purchase Orders - Pending Approval';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079266; "BET FN Component Providing"; Integer)
        {
            CalcFormula = Count("BET FN Component Providing Hdr" WHERE("Providing Registered" = filter(false)));
            Caption = 'Component Providing - Not Registered';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079267; "BET FN Warehouse Receipts All"; Integer)
        {

            CalcFormula = Count("Warehouse Receipt Header");
            Caption = 'Warehouse Receipts - All';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079268; "BET FN Order Proposal Open"; Integer)
        {

            CalcFormula = Count("BET FN Order Proposal Header" WHERE(Status = filter(Open)));
            Caption = 'Order Proposals - Open';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079269; "BET FN Order Proposal Ordered"; Integer)
        {
            CalcFormula = Count("BET FN Order Proposal Header" WHERE(Status = filter(Ordered)));
            Caption = 'Order Proposals - Ordered';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079270; "BET FN Purch Return Ords Open"; Integer)
        {
            CalcFormula = Count ("Purchase Header" WHERE("Document Type" = FILTER("Return Order"),
                                                         Status = filter(Open)));
            Caption = 'Purchase Return Orders - Open';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}
