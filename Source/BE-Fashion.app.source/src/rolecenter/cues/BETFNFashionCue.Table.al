/// <summary>
/// [cues]
/// Modules: 
/// </summary>
table 5232580 "BET FN Fashion Cue"
{
    // BEDAV USC 06.05.2013 EDI FlowFields entfernt, es existiert eine separate Tabelle für diese
    // BEDAV SF 22.04.15 new field 2100
    // beterna CLI 23.05.19 Upgrade BC140RTM: - Variablen auf neue Objekt-IDs gesetzt

    Caption = 'Fashion Cue';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
        }
        field(2; "Released Sales Quotes"; Integer)
        {

            CalcFormula = count("Sales Header" where("Document Type" = const(Quote),
                                                      Status = filter(Released)));
            Caption = 'Released Sales Quotes';
            Editable = false;
            FieldClass = FlowField;
        }
        field(3; "Open Sales Orders"; Integer)
        {

            CalcFormula = count("Sales Header" where("Document Type" = const(Order),
                                                      Status = filter(Open)));
            Caption = 'Open Sales Orders';
            Editable = false;
            FieldClass = FlowField;
        }
        field(4; "Released Sales Orders"; Integer)
        {

            CalcFormula = count("Sales Header" where("Document Type" = const(Order),
                                                      Status = filter(Released)));
            Caption = 'Released Sales Orders';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5; "Released Purchase Orders"; Integer)
        {

            CalcFormula = count("Purchase Header" where("Document Type" = const(Order),
                                                         Status = filter(Released)));
            Caption = 'Released Purchase Orders';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Released Purchase Orders field.';
        }
        field(6; "Overdue Sales Invoices"; Integer)
        {

            CalcFormula = count("Cust. Ledger Entry" where("Document Type" = filter(Invoice | "Credit Memo"),
                                                            "Due Date" = field("Overdue Date Filter"),
                                                            Open = const(true)));
            Caption = 'Overdue Sales Invoices';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Overdue Sales Invoices field.';
        }
        field(7; "SOs Shipped Not Invoiced"; Integer)
        {

            CalcFormula = count("Sales Header" where("Document Type" = const(Order),
                                                      "Completely Shipped" = const(true),
                                                      Invoice = const(false)));
            Caption = 'SOs Shipped Not Invoiced';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the SOs Shipped Not Invoiced field.';
        }
        field(8; "Customers - Blocked"; Integer)
        {

            CalcFormula = count(Customer where(Blocked = filter(<> " ")));
            Caption = 'Customers - Blocked';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Customers - Blocked field.';
        }
        field(9; "Purchase Invoices Due Today"; Integer)
        {

            CalcFormula = count("Vendor Ledger Entry" where("Document Type" = filter(Invoice | "Credit Memo"),
                                                             "Due Date" = field("Due Date Filter"),
                                                             Open = const(true)));
            Caption = 'Purchase Invoices Due Today';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Purchase Invoices Due Today field.';
        }
        field(10; "Vendors - Payment on Hold"; Integer)
        {

            CalcFormula = count(Vendor where(Blocked = filter(Payment)));
            Caption = 'Vendors - Payment on Hold';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Vendors - Payment on Hold field.';
        }
        field(22; "Open Purchase Orders"; Integer)
        {

            CalcFormula = count("Purchase Header" where("Document Type" = const(Order),
                                                         Status = filter(Open)));
            Caption = 'Open Purchase Orders';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Open Purchase Orders field.';
        }
        field(23; "Released Sales Orders - Today"; Integer)
        {

            CalcFormula = count("Sales Header" where("Document Type" = filter(Order),
                                                      Status = filter(Released),
                                                      "Shipment Date" = field("Date Filter"),
                                                      "Location Code" = field("Location Filter")));
            Caption = 'Released Sales Orders - Today';
            Editable = false;
            FieldClass = FlowField;
        }
        field(24; "Posted Sales Shipments - Today"; Integer)
        {

            CalcFormula = count("Sales Shipment Header" where("Posting Date" = field("Date Filter2"),
                                                               "Location Code" = field("Location Filter")));
            Caption = 'Posted Sales Shipments - Today';
            Editable = false;
            FieldClass = FlowField;
        }
        field(25; "Expected Purch. Orders - Today"; Integer)
        {

            CalcFormula = count("Purchase Header" where("Document Type" = filter(Order),
                                                         Status = filter(Released),
                                                         "Expected Receipt Date" = field("Date Filter"),
                                                         "Location Code" = field("Location Filter")));
            Caption = 'Expected Purchase Orders - Today';
            Editable = false;
            FieldClass = FlowField;
        }
        field(26; "Posted Purch. Receipts - Today"; Integer)
        {

            CalcFormula = count("Purch. Rcpt. Header" where("Posting Date" = field("Date Filter2"),
                                                             "Location Code" = field("Location Filter")));
            Caption = 'Posted Purchase Receipts - Today';
            Editable = false;
            FieldClass = FlowField;
        }
        field(27; "Inventory Picks - Today"; Integer)
        {

            CalcFormula = count("Warehouse Activity Header" where(Type = filter("Invt. Pick"),
                                                                   "Shipment Date" = field("Date Filter"),
                                                                   "Location Code" = field("Location Filter")));
            Caption = 'Inventory Picks - Today';
            Editable = false;
            FieldClass = FlowField;
        }
        field(28; "Inventory Put-aways - Today"; Integer)
        {

            CalcFormula = count("Warehouse Activity Header" where(Type = filter("Invt. Put-away"),
                                                                   "Shipment Date" = field("Date Filter"),
                                                                   "Location Code" = field("Location Filter")));
            Caption = 'Inventory Put-aways - Today';
            Editable = false;
            FieldClass = FlowField;
        }
        field(32; "Open Phys. Invt. Orders"; Integer)
        {

            CalcFormula = count("Phys. Invt. Order Header" where(Status = const(Open)));
            Caption = 'Open Phys. Invt. Orders';
            Editable = false;
            FieldClass = FlowField;
        }
        field(33; "Shipments - Today"; Integer)
        {

            CalcFormula = count("Warehouse Shipment Header" where("Shipment Date" = field("Date Filter"),
                                                                   "Location Code" = field("Location Filter")));
            Caption = 'Shipments - Today';
            Editable = false;
            FieldClass = FlowField;
        }
        field(34; "Posted Shipments - Today"; Integer)
        {

            CalcFormula = count("Posted Whse. Shipment Header" where("Posting Date" = field("Date Filter"),
                                                                      "Location Code" = field("Location Filter")));
            Caption = 'Posted Shipments - Today';
            Editable = false;
            FieldClass = FlowField;
        }
        field(35; "Expected Purchase Orders"; Integer)
        {

            CalcFormula = count("Purchase Header" where("Document Type" = filter(Order),
                                                         Status = filter(Released),
                                                         "Expected Receipt Date" = field("Date Filter"),
                                                         "Location Code" = field("Location Filter")));
            Caption = 'Expected Purchase Orders';
            Editable = false;
            FieldClass = FlowField;
        }
        field(36; Arrivals; Integer)
        {

            CalcFormula = count("Warehouse Receipt Header" where("Location Code" = field("Location Filter")));
            Caption = 'Arrivals';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Arrivals field.';
        }
        field(37; "Posted Receipts - Today"; Integer)
        {

            CalcFormula = count("Posted Whse. Receipt Header" where("Posting Date" = field("Date Filter2"),
                                                                     "Location Code" = field("Location Filter")));
            Caption = 'Posted Receipts - Today';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Posted Receipts - Today field.';
        }
        field(38; "Picked Shipments - Today"; Integer)
        {

            CalcFormula = count("Warehouse Shipment Header" where("Shipment Date" = field("Date Filter"),
                                                                   "Location Code" = field("Location Filter"),
                                                                   "Document Status" = filter("Partially Picked" | "Completely Picked")));
            Caption = 'Picked Shipments - Today';
            Editable = false;
            FieldClass = FlowField;
        }
        field(39; "Return Orders"; Integer)
        {

            CalcFormula = count("Purchase Header" where("Document Type" = const("Return Order")));
            Caption = 'Return Orders';
            Editable = false;
            FieldClass = FlowField;
        }
        field(201; "Due Date Filter"; Date)
        {

            Caption = 'Due Date Filter';
            Editable = false;
            FieldClass = FlowFilter;
        }
        field(202; "Overdue Date Filter"; Date)
        {

            Caption = 'Overdue Date Filter';
            Editable = false;
            FieldClass = FlowFilter;
        }
        field(203; "Date Filter"; Date)
        {

            Caption = 'Date Filter';
            Editable = false;
            FieldClass = FlowFilter;
        }
        field(204; "Date Filter2"; Date)
        {

            Caption = 'Date Filter2';
            Editable = false;
            FieldClass = FlowFilter;
        }
        field(205; "Location Filter"; Code[10])
        {

            Caption = 'Location Filter';
            Editable = false;
            FieldClass = FlowFilter;
        }
        field(300; "No. of Errors EMail Invoiced"; Integer)
        {

            CalcFormula = count("BET FN Email Document Entry" where("Source Type" = const(112),
                                                                 "Email Sent" = const(false),
                                                                 "Error Email Sent" = const(true)));
            Caption = 'No. of Errors EMail Invoiced';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the No. of Errors EMail Invoiced field.';
        }
        field(301; "No. of Errors EMail CrMemo"; Integer)
        {

            CalcFormula = count("BET FN Email Document Entry" where("Source Type" = const(114),
                                                                 "Email Sent" = const(false),
                                                                 "Error Email Sent" = const(true)));
            Caption = 'No. of Errors EMail CrMemo';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the No. of Errors EMail CrMemo field.';
        }
        field(302; "No. of Open EMail Invoiced"; Integer)
        {

            CalcFormula = count("BET FN Email Document Entry" where("Source Type" = const(112),
                                                                 "Email Sent" = const(false),
                                                                 "Error Email Sent" = const(false)));
            Caption = 'No. of Open EMail Invoiced';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the No. of Open EMail Invoiced field.';
        }
        field(303; "No. of Open EMail Credit Memo"; Integer)
        {

            CalcFormula = count("BET FN Email Document Entry" where("Source Type" = const(114),
                                                                 "Email Sent" = const(false),
                                                                 "Error Email Sent" = const(false)));
            Caption = 'No. of Open EMail Credit Memo';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the No. of Open EMail Credit Memo field.';
        }
        field(1000; Campaigns; Integer)
        {

            CalcFormula = count(Campaign);
            Caption = 'Campaigns';
            Editable = false;
            FieldClass = FlowField;
        }
        field(1001; Salesperson; Integer)
        {

            CalcFormula = count("Salesperson/Purchaser");
            Caption = 'Salesperson';
            Editable = false;
            FieldClass = FlowField;
        }
        field(2000; "Job Que Entry Ready"; Integer)
        {

            CalcFormula = count("Job Queue Entry" where(Status = filter(Ready)));
            Caption = 'Job Que Entry Ready';
            Description = 'FN IT';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Job Que Entry Ready field.';
        }
        field(2001; "Job Que Entry On Hold"; Integer)
        {

            CalcFormula = count("Job Queue Entry" where(Status = filter("On Hold")));
            Caption = 'Job Que Entry On Hold';
            Description = 'FN IT';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Job Que Entry On Hold field.';
        }
        field(2002; "Job Que Entry Error"; Integer)
        {

            CalcFormula = count("Job Queue Entry" where(Status = filter(Error)));
            Caption = 'Job Que Entry Error';
            Description = 'FN IT';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Job Que Entry Error field.';
        }
        field(2003; "Job Que Entry In Process"; Integer)
        {

            CalcFormula = count("Job Queue Entry" where(Status = filter("In Process")));
            Caption = 'Job Que Entry In Process';
            Description = 'FN IT';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Job Que Entry In Process field.';
        }
        field(2100; "Active Sessions"; Integer)
        {

            CalcFormula = count("Active Session" where("Client Type" = const("Windows Client")));
            Caption = 'Active Sessions';
            Description = 'FN IT BEDAV SF 22.04.15';
            Editable = false;
            FieldClass = FlowField;
            ToolTip = 'Specifies the value of the Active Sessions field.';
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

