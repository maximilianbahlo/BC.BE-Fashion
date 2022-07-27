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
            DataClassification = CustomerContent;
            Caption = 'Primary Key';
        }
        field(2; "Released Sales Quotes"; Integer)
        {

            CalcFormula = Count("Sales Header" WHERE("Document Type" = CONST(Quote),
                                                      Status = FILTER(Released)));
            Caption = 'Released Sales Quotes';
            Editable = false;
            FieldClass = FlowField;
        }
        field(3; "Open Sales Orders"; Integer)
        {

            CalcFormula = Count("Sales Header" WHERE("Document Type" = CONST(Order),
                                                      Status = FILTER(Open)));
            Caption = 'Open Sales Orders';
            Editable = false;
            FieldClass = FlowField;
        }
        field(4; "Released Sales Orders"; Integer)
        {

            CalcFormula = Count("Sales Header" WHERE("Document Type" = CONST(Order),
                                                      Status = FILTER(Released)));
            Caption = 'Released Sales Orders';
            Editable = false;
            FieldClass = FlowField;
        }
        field(5; "Released Purchase Orders"; Integer)
        {

            CalcFormula = Count("Purchase Header" WHERE("Document Type" = CONST(Order),
                                                         Status = FILTER(Released)));
            Caption = 'Released Purchase Orders';
            Editable = false;
            FieldClass = FlowField;
        }
        field(6; "Overdue Sales Invoices"; Integer)
        {

            CalcFormula = Count("Cust. Ledger Entry" WHERE("Document Type" = FILTER(Invoice | "Credit Memo"),
                                                            "Due Date" = FIELD("Overdue Date Filter"),
                                                            Open = CONST(true)));
            Caption = 'Overdue Sales Invoices';
            Editable = false;
            FieldClass = FlowField;
        }
        field(7; "SOs Shipped Not Invoiced"; Integer)
        {

            CalcFormula = Count("Sales Header" WHERE("Document Type" = CONST(Order),
                                                      "Completely Shipped" = CONST(true),
                                                      Invoice = CONST(false)));
            Caption = 'SOs Shipped Not Invoiced';
            Editable = false;
            FieldClass = FlowField;
        }
        field(8; "Customers - Blocked"; Integer)
        {

            CalcFormula = Count(Customer WHERE(Blocked = FILTER(<> " ")));
            Caption = 'Customers - Blocked';
            Editable = false;
            FieldClass = FlowField;
        }
        field(9; "Purchase Invoices Due Today"; Integer)
        {

            CalcFormula = Count("Vendor Ledger Entry" WHERE("Document Type" = FILTER(Invoice | "Credit Memo"),
                                                             "Due Date" = FIELD("Due Date Filter"),
                                                             Open = CONST(true)));
            Caption = 'Purchase Invoices Due Today';
            Editable = false;
            FieldClass = FlowField;
        }
        field(10; "Vendors - Payment on Hold"; Integer)
        {

            CalcFormula = Count(Vendor WHERE(Blocked = FILTER(Payment)));
            Caption = 'Vendors - Payment on Hold';
            Editable = false;
            FieldClass = FlowField;
        }
        field(22; "Open Purchase Orders"; Integer)
        {

            CalcFormula = Count("Purchase Header" WHERE("Document Type" = CONST(Order),
                                                         Status = FILTER(Open)));
            Caption = 'Open Purchase Orders';
            Editable = false;
            FieldClass = FlowField;
        }
        field(23; "Released Sales Orders - Today"; Integer)
        {

            CalcFormula = Count("Sales Header" WHERE("Document Type" = FILTER(Order),
                                                      Status = FILTER(Released),
                                                      "Shipment Date" = FIELD("Date Filter"),
                                                      "Location Code" = FIELD("Location Filter")));
            Caption = 'Released Sales Orders - Today';
            Editable = false;
            FieldClass = FlowField;
        }
        field(24; "Posted Sales Shipments - Today"; Integer)
        {

            CalcFormula = Count("Sales Shipment Header" WHERE("Posting Date" = FIELD("Date Filter2"),
                                                               "Location Code" = FIELD("Location Filter")));
            Caption = 'Posted Sales Shipments - Today';
            Editable = false;
            FieldClass = FlowField;
        }
        field(25; "Expected Purch. Orders - Today"; Integer)
        {

            CalcFormula = Count("Purchase Header" WHERE("Document Type" = FILTER(Order),
                                                         Status = FILTER(Released),
                                                         "Expected Receipt Date" = FIELD("Date Filter"),
                                                         "Location Code" = FIELD("Location Filter")));
            Caption = 'Expected Purchase Orders - Today';
            Editable = false;
            FieldClass = FlowField;
        }
        field(26; "Posted Purch. Receipts - Today"; Integer)
        {

            CalcFormula = Count("Purch. Rcpt. Header" WHERE("Posting Date" = FIELD("Date Filter2"),
                                                             "Location Code" = FIELD("Location Filter")));
            Caption = 'Posted Purchase Receipts - Today';
            Editable = false;
            FieldClass = FlowField;
        }
        field(27; "Inventory Picks - Today"; Integer)
        {

            CalcFormula = Count("Warehouse Activity Header" WHERE(Type = FILTER("Invt. Pick"),
                                                                   "Shipment Date" = FIELD("Date Filter"),
                                                                   "Location Code" = FIELD("Location Filter")));
            Caption = 'Inventory Picks - Today';
            Editable = false;
            FieldClass = FlowField;
        }
        field(28; "Inventory Put-aways - Today"; Integer)
        {

            CalcFormula = Count("Warehouse Activity Header" WHERE(Type = FILTER("Invt. Put-away"),
                                                                   "Shipment Date" = FIELD("Date Filter"),
                                                                   "Location Code" = FIELD("Location Filter")));
            Caption = 'Inventory Put-aways - Today';
            Editable = false;
            FieldClass = FlowField;
        }
        field(32; "Open Phys. Invt. Orders"; Integer)
        {

            CalcFormula = Count("Phys. Invt. Order Header" WHERE(Status = CONST(Open)));
            Caption = 'Open Phys. Invt. Orders';
            Editable = false;
            FieldClass = FlowField;
        }
        field(33; "Shipments - Today"; Integer)
        {

            CalcFormula = Count("Warehouse Shipment Header" WHERE("Shipment Date" = FIELD("Date Filter"),
                                                                   "Location Code" = FIELD("Location Filter")));
            Caption = 'Shipments - Today';
            Editable = false;
            FieldClass = FlowField;
        }
        field(34; "Posted Shipments - Today"; Integer)
        {

            CalcFormula = Count("Posted Whse. Shipment Header" WHERE("Posting Date" = FIELD("Date Filter"),
                                                                      "Location Code" = FIELD("Location Filter")));
            Caption = 'Posted Shipments - Today';
            Editable = false;
            FieldClass = FlowField;
        }
        field(35; "Expected Purchase Orders"; Integer)
        {

            CalcFormula = Count("Purchase Header" WHERE("Document Type" = FILTER(Order),
                                                         Status = FILTER(Released),
                                                         "Expected Receipt Date" = FIELD("Date Filter"),
                                                         "Location Code" = FIELD("Location Filter")));
            Caption = 'Expected Purchase Orders';
            Editable = false;
            FieldClass = FlowField;
        }
        field(36; Arrivals; Integer)
        {

            CalcFormula = Count("Warehouse Receipt Header" WHERE("Location Code" = FIELD("Location Filter")));
            Caption = 'Arrivals';
            Editable = false;
            FieldClass = FlowField;
        }
        field(37; "Posted Receipts - Today"; Integer)
        {

            CalcFormula = Count("Posted Whse. Receipt Header" WHERE("Posting Date" = FIELD("Date Filter2"),
                                                                     "Location Code" = FIELD("Location Filter")));
            Caption = 'Posted Receipts - Today';
            Editable = false;
            FieldClass = FlowField;
        }
        field(38; "Picked Shipments - Today"; Integer)
        {

            CalcFormula = Count("Warehouse Shipment Header" WHERE("Shipment Date" = FIELD("Date Filter"),
                                                                   "Location Code" = FIELD("Location Filter"),
                                                                   "Document Status" = FILTER("Partially Picked" | "Completely Picked")));
            Caption = 'Picked Shipments - Today';
            Editable = false;
            FieldClass = FlowField;
        }
        field(39; "Return Orders"; Integer)
        {

            CalcFormula = Count("Purchase Header" WHERE("Document Type" = CONST("Return Order")));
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

            CalcFormula = Count("BET FN Email Document Entry" WHERE("Source Type" = CONST(112),
                                                                 "Email Sent" = CONST(false),
                                                                 "Error Email Sent" = CONST(true)));
            Caption = 'No. of Errors EMail Invoiced';
            Editable = false;
            FieldClass = FlowField;
        }
        field(301; "No. of Errors EMail CrMemo"; Integer)
        {

            CalcFormula = Count("BET FN Email Document Entry" WHERE("Source Type" = CONST(114),
                                                                 "Email Sent" = CONST(false),
                                                                 "Error Email Sent" = CONST(true)));
            Caption = 'No. of Errors EMail CrMemo';
            Editable = false;
            FieldClass = FlowField;
        }
        field(302; "No. of Open EMail Invoiced"; Integer)
        {

            CalcFormula = Count("BET FN Email Document Entry" WHERE("Source Type" = CONST(112),
                                                                 "Email Sent" = CONST(false),
                                                                 "Error Email Sent" = CONST(false)));
            Caption = 'No. of Open EMail Invoiced';
            Editable = false;
            FieldClass = FlowField;
        }
        field(303; "No. of Open EMail Credit Memo"; Integer)
        {

            CalcFormula = Count("BET FN Email Document Entry" WHERE("Source Type" = CONST(114),
                                                                 "Email Sent" = CONST(false),
                                                                 "Error Email Sent" = CONST(false)));
            Caption = 'No. of Open EMail Credit Memo';
            Editable = false;
            FieldClass = FlowField;
        }
        field(1000; Campaigns; Integer)
        {

            CalcFormula = Count(Campaign);
            Caption = 'Campaigns';
            Editable = false;
            FieldClass = FlowField;
        }
        field(1001; Salesperson; Integer)
        {

            CalcFormula = Count("Salesperson/Purchaser");
            Caption = 'Salesperson';
            Editable = false;
            FieldClass = FlowField;
        }
        field(2000; "Job Que Entry Ready"; Integer)
        {

            CalcFormula = Count("Job Queue Entry" WHERE(Status = FILTER(Ready)));
            Caption = 'Job Que Entry Ready';
            Description = 'FN IT';
            Editable = false;
            FieldClass = FlowField;
        }
        field(2001; "Job Que Entry On Hold"; Integer)
        {

            CalcFormula = Count("Job Queue Entry" WHERE(Status = FILTER("On Hold")));
            Caption = 'Job Que Entry On Hold';
            Description = 'FN IT';
            Editable = false;
            FieldClass = FlowField;
        }
        field(2002; "Job Que Entry Error"; Integer)
        {

            CalcFormula = Count("Job Queue Entry" WHERE(Status = FILTER(Error)));
            Caption = 'Job Que Entry Error';
            Description = 'FN IT';
            Editable = false;
            FieldClass = FlowField;
        }
        field(2003; "Job Que Entry In Process"; Integer)
        {

            CalcFormula = Count("Job Queue Entry" WHERE(Status = FILTER("In Process")));
            Caption = 'Job Que Entry In Process';
            Description = 'FN IT';
            Editable = false;
            FieldClass = FlowField;
        }
        field(2100; "Active Sessions"; Integer)
        {

            CalcFormula = Count("Active Session" WHERE("Client Type" = CONST("Windows Client")));
            Caption = 'Active Sessions';
            Description = 'FN IT BEDAV SF 22.04.15';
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

