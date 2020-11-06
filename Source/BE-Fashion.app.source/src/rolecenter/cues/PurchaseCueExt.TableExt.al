/// <summary>
/// [cues]
/// Modules: 
/// </summary>
tableextension 5232568 "Purchase Cue Ext" extends "Purchase Cue"
{
    // BEDAV LT 20.04.15 Field 5079222
    // BEDAV SF 30.05.16 new fields 5079262..5079263

    fields
    {
        field(5079200; "Overdue Date Filter"; Date)
        {

            Caption = 'Overdue Date Filter';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowFilter;
        }
        field(5079205; "Purchase Invoices - All"; Integer)
        {

            CalcFormula = Count ("Purchase Header" WHERE("Document Type" = FILTER(Invoice)));
            Caption = 'Purchase Invoices - All';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079210; "Purchase Orders - All"; Integer)
        {

            CalcFormula = Count ("Purchase Header" WHERE("Document Type" = FILTER(Order)));
            Caption = 'Purchase Orders - All';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079211; "Purchase Orders - Overdue"; Integer)
        {

            CalcFormula = Count ("Purchase Header" WHERE("Document Type" = FILTER(Order),
                                                         "Expected Receipt Date" = FIELD("Overdue Date Filter"),
                                                         "Total Outst. Quantity Items" = FILTER(> 0)));
            Caption = 'Purchase Orders - Overdue';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079215; "Purchase Credit Memos - All"; Integer)
        {

            CalcFormula = Count ("Purchase Header" WHERE("Document Type" = FILTER("Credit Memo")));
            Caption = 'Purchase Credit Memos - All';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079220; "Advices - All"; Integer)
        {

            CalcFormula = Count ("Advice Header");
            Caption = 'Advices - All';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079221; "Advices - Overdue"; Integer)
        {

            CalcFormula = Count ("Advice Header" WHERE("Expected Receipt Date" = FIELD("Overdue Date Filter")));
            Caption = 'Advices - Overdue';
            Description = 'FN';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079222; "Received Not Invoiced"; Integer)
        {

            CalcFormula = Count ("Purch. Rcpt. Header" WHERE("Received Not Invoiced" = FILTER(true)));
            Caption = 'Received Not Invoiced';
            Description = 'FN BEDAV LT 20.04.15';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079262; "Not Relased QC Documents"; Integer)
        {

            CalcFormula = Count ("Quality Check Header" WHERE("QM Released (Yes/No)" = CONST(false),
                                                              Finished = CONST(false)));
            Caption = 'Not Relased QC Documents';
            Description = 'FN BEDAV SF 30.05.16';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5079263; "Not Finished QC Documents"; Integer)
        {

            CalcFormula = Count ("Quality Check Header" WHERE("QM Released (Yes/No)" = CONST(true),
                                                              Finished = CONST(false)));
            Caption = 'Not Finished QC Documents';
            Description = 'FN BEDAV SF 30.05.16';
            Editable = false;
            FieldClass = FlowField;
        }
    }
}
