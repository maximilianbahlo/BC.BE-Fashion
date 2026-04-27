/// <summary>
/// [cues]
/// Modules: 
/// </summary>
tableextension 5232568 "BET FN Purchase Cue Ext" extends "Purchase Cue"
{

    fields
    {
        field(5079200; "BET FN Overdue Date Filter"; Date)
        {

            Caption = 'Overdue Date Filter';
            Editable = false;
            FieldClass = FlowFilter;
        }
        field(5079201; "BET FN Location Filter WHS"; Code[10])
        {

            Caption = 'Location Filter WHS';
            Editable = false;
            FieldClass = FlowFilter;
        }
        field(5079205; "BET FN Purchase Invoices All"; Integer)
        {

            CalcFormula = count("Purchase Header" where("Document Type" = filter(Invoice)));
            Caption = 'Purchase Invoices - All';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Purchase Invoices - All field.';
        }
        field(5079210; "BET FN Purchase Orders All"; Integer)
        {

            CalcFormula = count("Purchase Header" where("Document Type" = filter(Order)));
            Caption = 'Purchase Orders - All';
            Editable = false;
            FieldClass = FlowField;
        }
        // !! this field may only be used if there are few data records in the purchase line table !!
        field(5079211; "BET FN Purchase Orders Overdue"; Integer)
        {

            CalcFormula = count("Purchase Header" where("Document Type" = filter(Order),
                                                         "Expected Receipt Date" = field("BET FN Overdue Date Filter"),
                                                         "BET FN Total Outstd Qty Items" = filter(> 0)));
            Caption = 'Purchase Orders - Overdue';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Purchase Orders - Overdue field.';
        }
        field(5079215; "BET FN Purchase Cr Memos All"; Integer)
        {

            CalcFormula = count("Purchase Header" where("Document Type" = filter("Credit Memo")));
            Caption = 'Purchase Credit Memos - All';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Purchase Credit Memos - All field.';
        }
        field(5079220; "BET FN Advices All"; Integer)
        {

            CalcFormula = count("BET FN Advice Header");
            Caption = 'Advices - All';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Advices - All field.';
        }
        field(5079221; "BET FN Advices Overdue"; Integer)
        {

            CalcFormula = count("BET FN Advice Header" where("Expected Receipt Date" = field("BET FN Overdue Date Filter")));
            Caption = 'Advices - Overdue';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Advices - Overdue field.';
        }
        field(5079222; "BET FN Received Not Invoiced"; Integer)
        {

            CalcFormula = count("Purch. Rcpt. Header" where("BET FN Received Not Invoiced" = filter(true)));
            Caption = 'Received Not Invoiced';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Received Not Invoiced field.';
        }
        field(5079262; "BET FN Not Released QC Docs"; Integer)
        {

            CalcFormula = count("BET FN Quality Check Header" where("QM Released (Yes/No)" = const(false),
                                                              Finished = const(false)));
            Caption = 'Not Relased QC Documents';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Not Relased QC Documents field.';
        }
        field(5079263; "BET FN Not Finished QC Docs"; Integer)
        {

            CalcFormula = count("BET FN Quality Check Header" where("QM Released (Yes/No)" = const(true),
                                                              Finished = const(false)));
            Caption = 'Not Finished QC Documents';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Not Finished QC Documents field.';
        }
        field(5079264; "BET FN Purchase Orders Open"; Integer)
        {
            CalcFormula = count("Purchase Header" where("Document Type" = filter(Order),
                                                         Status = filter(Open)));
            Caption = 'Purchase Orders - Open';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Purchase Orders - Open field.';
        }
        field(5079265; "BET FN Purch Ord Pend Approval"; Integer)
        {
            CalcFormula = count("Purchase Header" where("Document Type" = filter(Order),
                                                         Status = filter("Pending Approval")));
            Caption = 'Purchase Orders - Pending Approval';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Purchase Orders - Pending Approval field.';
        }
        field(5079266; "BET FN Component Providing"; Integer)
        {
            CalcFormula = count("BET FN Component Providing Hdr" where("Providing Registered" = filter(false)));
            Caption = 'Component Providing - Not Registered';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Component Providing - Not Registered field.';
        }
        field(5079267; "BET FN Warehouse Receipts All"; Integer)
        {

            CalcFormula = count("Warehouse Receipt Header" where("Location Code" = field("BET FN Location Filter WHS")));
            Caption = 'Warehouse Receipts - All';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Warehouse Receipts - All field.';
        }
        field(5079268; "BET FN Order Proposal Open"; Integer)
        {

            CalcFormula = count("BET FN Order Proposal Header" where(Status = filter(Open)));
            Caption = 'Order Proposals - Open';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Order Proposals - Open field.';
        }
        field(5079269; "BET FN Order Proposal Ordered"; Integer)
        {
            CalcFormula = count("BET FN Order Proposal Header" where(Status = filter(Ordered)));
            Caption = 'Order Proposals - Ordered';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Order Proposals - Ordered field.';
        }
        field(5079270; "BET FN Purch Return Ords Open"; Integer)
        {
            CalcFormula = count("Purchase Header" where("Document Type" = filter("Return Order"),
                                                         Status = filter(Open)));
            Caption = 'Purchase Return Orders - Open';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Purchase Return Orders - Open field.';
        }
        field(5079271; "BET FN NOS Dispo Shortfall"; Integer)
        {
            CalcFormula = count("Dispo NOS Header" where(Status = const(Open),
                                                          "Has Shortfall" = const(true)));
            Caption = 'NOS Dispo - Shortfall';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the number of open NOS planning documents with insufficient coverage.';
        }
    }
}
