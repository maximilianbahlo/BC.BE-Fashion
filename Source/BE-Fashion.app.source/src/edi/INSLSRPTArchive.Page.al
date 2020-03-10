page 5407777 "IN SLSRPT Archive"
{
    // BEDAV BL 22.12.2016 : SubPageLink ergänzt
    // BEDAV BL 01.02.2017 : Layout angleichen
    // BEDAV BL 02.02.2017 : Navigate Aktionen eingefügt, Seite nicht editierbar
    // beterna BL 30.07.2018 : Layout

    Caption = 'IN SLSRPT Archive';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    SourceTable = "IN SLSRPT Header Archive";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                Editable = false;
                group(Control5079200)
                {
                    ShowCaption = false;
                    field("No."; "No.")
                    {
                    }
                    field(Description; Description)
                    {
                    }
                    field("Has Error"; "Has Error")
                    {
                    }
                    field("Error Text"; "Error Text")
                    {
                    }
                }
                group(Control5079201)
                {
                    ShowCaption = false;
                    field("Manual Archived"; "Manual Archived")
                    {
                    }
                    field("Time Archived"; "Time Archived")
                    {
                    }
                    field("Date Archived"; "Date Archived")
                    {
                    }
                    field("Archived By"; "Archived By")
                    {
                    }
                    field("Version No."; "Version No.")
                    {
                    }
                }
                group(Control5079202)
                {
                    ShowCaption = false;
                    field("Document created"; "Document created")
                    {
                    }
                    field("Document Creation Date"; "Document Creation Date")
                    {
                    }
                    field("Document Creation Time"; "Document Creation Time")
                    {
                    }
                    field("Document Type"; "Document Type")
                    {
                    }
                    field("Document No."; "Document No.")
                    {
                    }
                }
                group(Control5079203)
                {
                    ShowCaption = false;
                    field("Record Key"; "Record Key")
                    {
                        Editable = false;
                    }
                    field("Message Name"; "Message Name")
                    {
                        Editable = false;
                    }
                    field("Message Version"; "Message Version")
                    {
                        Editable = false;
                    }
                    field("Message Release"; "Message Release")
                    {
                        Editable = false;
                    }
                    field("ID Receiver"; "ID Receiver")
                    {
                    }
                    field("ID Sender"; "ID Sender")
                    {
                    }
                }
            }
            part(Control71513; "IN SLSRPT Archive Subform")
            {
                SubPageLink = "Document No." = FIELD("No."),
                              "Version No." = FIELD("Version No.");
            }
            group(Kopfdaten)
            {
                Caption = 'Kopfdaten';
                field("Record Key 2"; "Record Key 2")
                {
                }
                field("Salesreport No."; "Salesreport No.")
                {
                }
                field("Document Date"; "Document Date")
                {
                }
                field("Sales Period Beginning"; "Sales Period Beginning")
                {
                }
                field("Sales Period End"; "Sales Period End")
                {
                }
                field("GLN Sender/Seller"; "GLN Sender/Seller")
                {
                }
                field("GLN Receiver/Supplier"; "GLN Receiver/Supplier")
                {
                    Visible = false;
                }
                field("Currency Code"; "Currency Code")
                {
                }
                field("Purchasing Department"; "Purchasing Department")
                {
                    Visible = false;
                }
            }
            group("Internal Fields")
            {
                Caption = 'Internal Fields';
                field("EDI Partner Code"; "EDI Partner Code")
                {
                }
                field("Document Date (internal)"; "Document Date (internal)")
                {
                }
                field("Sales Period Beginning (int.)"; "Sales Period Beginning (int.)")
                {
                }
                field("Sales Period End (internal)"; "Sales Period End (internal)")
                {
                }
                field("Bill-to Customer No."; "Bill-to Customer No.")
                {
                }
                field("Currency Code (internal)"; "Currency Code (internal)")
                {
                }
                field("New Posting Date"; "New Posting Date")
                {
                }
            }
            group(Processing)
            {
                Caption = 'Processing';
                field("SLSRPT Proccesing Type"; "SLSRPT Proccesing Type")
                {
                }
                field("Create Inv. per Sell-to Cust."; "Create Inv. per Sell-to Cust.")
                {
                }
                field("SLSRPT Invoice Posting Date"; "SLSRPT Invoice Posting Date")
                {
                }
                field("Return Order Mandatory"; "Return Order Mandatory")
                {
                }
            }
            group("File Information")
            {
                Caption = 'File Information';
                Editable = false;
                field("File Name"; "File Name")
                {
                    Editable = false;
                }
                field("Import Date"; "Import Date")
                {
                    Editable = false;
                }
                field("Import Time"; "Import Time")
                {
                    Editable = false;
                }
                field("Event No."; "Event No.")
                {
                    Editable = false;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control71501; Links)
            {
                Visible = false;
            }
            systempart(Control71500; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(navigation)
        {
            action("Sales Orders / Return Orders")
            {
                Caption = 'Sales Orders / Return Orders';
                Image = "Order";
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Sales List";
                RunPageLink = "Source Type" = CONST(5079460),
                              "Source No." = FIELD("No.");
            }
            action("Posted Shipments")
            {
                Caption = 'Posted Shipments';
                Image = SalesShipment;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Posted Sales Shipments";
                RunPageLink = "Source Type" = CONST(5079460),
                              "Source No." = FIELD("No.");
            }
            action("Posted Sales Invoice")
            {
                Caption = 'Posted Sales Invoice';
                Image = Invoice;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Posted Sales Invoices";
                RunPageLink = "Source Type" = CONST(5079460),
                              "Source No." = FIELD("No.");
            }
            action("Posted Return Receipts")
            {
                Caption = 'Posted Return Receipts';
                Image = ReturnReceipt;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Posted Return Receipts";
                RunPageLink = "Source Type" = CONST(5079460),
                              "Source No." = FIELD("No.");
            }
            action("Posted Credit Memos")
            {
                Caption = 'Posted Credit Memos';
                Image = CreditMemo;
                Promoted = true;
                PromotedCategory = Process;
                RunObject = Page "Posted Sales Credit Memos";
                RunPageLink = "Source Type" = CONST(5079460),
                              "Source No." = FIELD("No.");
            }
        }
    }
}

