/// <summary>
/// [cues]
/// Modules: 
/// </summary>
table 5232581 "BET FN Logistician Cue"
{

    Caption = 'Logistician Cue';
    DataClassification = CustomerContent;
    Access = Public;
    Extensible = true;
    AllowInCustomizations = AsReadOnly;

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
            NotBlank = true;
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
        field(15; "Location Filter WHS"; Code[10])
        {
            Caption = 'Location Filter WHS';
            Editable = false;
            FieldClass = FlowFilter;
        }
        field(20; "Advices - All"; Integer)
        {
            CalcFormula = count("BET FN Advice Header");
            Caption = 'Advices - Alle';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Advices - All field.';
        }
        field(30; "Warehouse Receipts - All"; Integer)
        {
            CalcFormula = count("Warehouse Receipt Header" where("Location Code" = field("Location Filter WHS")));
            Caption = 'Warehouse Receipts - All';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Warehouse Receipts - All field.';
        }
        field(40; "Warehouse Shipments - All"; Integer)
        {
            CalcFormula = count("Warehouse Shipment Header" where("Location Code" = field("Location Filter WHS")));
            Caption = 'Warehouse Shipments - All';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Warehouse Receipts - All field.';
        }
        field(50; "Label Print Jobs - All"; Integer)
        {
            CalcFormula = count("BET FN Label Print Job Header");
            Caption = 'Label Print Jobs - All';
            Editable = false;
            FieldClass = FlowField;
        }
        field(53; "Transfer Orders to Location"; Integer)
        {
            CalcFormula = count("Transfer Header" where("Transfer-to Code" = field("Location Filter"),
                                                         Status = const(Released)));
            Caption = 'Transfer Orders';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Transfer Orders field.';
        }
        field(54; Packages; Integer)
        {
            CalcFormula = count("BET FN Package Header");
            Caption = 'Packages';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Packages field.';
        }
        field(56; "Purchase Return Orders"; Integer)
        {
            CalcFormula = count("Purchase Header" where("Document Type" = const("Return Order"),
                                                     "Location Code" = field("Location Filter")));
            Caption = 'Purchase Return Orders';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Purchase Return Orders field.';
        }
        field(57; "Transfer Orders from Location"; Integer)
        {
            CalcFormula = count("Transfer Header" where("Transfer-from Code" = field("Location Filter"),
                                                         Status = const(Released)));
            Caption = 'Transfer Orders';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Transfer Orders field.';
        }
        field(60; "Whse.Ship.Prepayment to Create"; Integer)
        {
            CalcFormula = count("Warehouse Shipment Header" where("BET FN Prepayment Necessary" = const(true),
                                                                   "BET FN Prepayment Invoice Pstd" = const(false)));
            Caption = 'Whse.Ship.Prepayment to Create';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Whse.Ship.Prepayment to Create field.';
        }
        field(61; "Whse.Ship.Prepayment not Payed"; Integer)
        {
            CalcFormula = count("Warehouse Shipment Header" where("BET FN Prepayment Necessary" = const(true),
                                                                   "BET FN Prepayment Invoice Pstd" = const(true),
                                                                   "BET FN Advance Prepayments" = const(false)));
            Caption = 'Whse.Ship.Prepayment not Payed';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Whse.Ship.Prepayment not Payed field.';
        }
        field(62; "Not Relased QC Documents"; Integer)
        {

            CalcFormula = count("BET FN Quality Check Header" where("QM Released (Yes/No)" = const(false),
                                                              Finished = const(false)));
            Caption = 'Not Relased QC Documents';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Not Relased QC Documents field.';
        }
        field(63; "Not Finished QC Documents"; Integer)
        {
            CalcFormula = count("BET FN Quality Check Header" where("QM Released (Yes/No)" = const(true),
                                                              Finished = const(false)));
            Caption = 'Not Finished QC Documents';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Not Finished QC Documents field.';
        }
        field(5079221; "BET FN Advices Overdue"; Integer)
        {
            CalcFormula = count("BET FN Advice Header" where("Expected Receipt Date" = field("Overdue Date Filter")));
            Caption = 'Advices - Overdue';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Advices - Overdue field.';
        }
        field(5079265; "BET FN Whse Shpt Open"; Integer)
        {
            CalcFormula = count("Warehouse Shipment Header" where(Status = const(Open),
                                                                 "Location Code" = field("Location Filter WHS")));
            Caption = 'Warehouse Shipments - Open';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Warehouse Shipments - Open field.';
        }
        field(5079266; "BET FN Whse Shpt Overdued"; Integer)
        {
            CalcFormula = count("Warehouse Shipment Header" where(Status = const(Open),
                                                                 "Location Code" = field("Location Filter WHS"),
                                                                 "Shipment Date" = field("Overdue Date Filter")));
            Caption = 'Warehouse Shipments - Overdue';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Warehouse Shipments - Overdue field.';
        }
        field(5079267; "BET FN Sales Return Order All"; Integer)
        {
            CalcFormula = count("Sales Header" where("Document Type" = const("Return Order")));
            Caption = 'Sales Return Orders - All';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Sales Return Orders - All field.';
        }
        field(5079268; "BET FN Rcpt Books Not Finished"; Integer)
        {
            CalcFormula = count("BET FN Receipt Book" where(Status = filter(Open | "In Process")));
            Caption = 'Receipt Books - Not Finished';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Receipt Books - Not Finished field.';
        }
        field(5079269; "BET FN Freight Documents Open"; Integer)
        {
            CalcFormula = count("BET FN Freight Document Header" where(Status = const(Open)));
            Caption = 'Freight Documents - Open';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Freight Documents - Open field.';
        }
        field(5079270; "BET FN Component Providing"; Integer)
        {
            CalcFormula = count("BET FN Component Providing Hdr" where("Providing Registered" = const(false)));
            Caption = 'Component Providing - Not Registered';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Component Providing - Not Registered field.';
        }
        field(5079271; "Label Print Jobs Open"; Integer)
        {
            CalcFormula = count("BET FN Label Print Job Header" where(Status = const(Open)));
            Caption = 'Label Print Jobs - Open';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Label Print Jobs - Open field.';
        }
        field(5079272; "Label Print Jobs Released"; Integer)
        {
            CalcFormula = count("BET FN Label Print Job Header" where(Status = const(Released)));
            Caption = 'Label Print Jobs - Released';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Label Print Jobs - Released field.';
        }
        field(5079273; "Logistic Corrections Open"; Integer)
        {
            CalcFormula = count("BET FN Logistic Correction Hdr");
            Caption = 'Logistic Corrections - Open';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Logistic Corrections - Open field.';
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

