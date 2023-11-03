/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407777 "BET FN IN SLSRPT Archive"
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
    SourceTable = "BET FN IN SLSRPT Header Arch";
    UsageCategory = None;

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
                    field("No."; Rec."No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the No.';
                    }
                    field(Description; Rec.Description)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Description.';
                    }
                    field("Has Error"; Rec."Has Error")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if the document has an error.';
                    }
                    field("Error Text"; Rec."Error Text")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Error Text.';
                    }
                }
                group(Control5079201)
                {
                    ShowCaption = false;
                    field("Manual Archived"; Rec."Manual Archived")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if the document was manually archived.';
                    }
                    field("Time Archived"; Rec."Time Archived")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Archive Time.';
                    }
                    field("Date Archived"; Rec."Date Archived")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Archive Date.';
                    }
                    field("Archived By"; Rec."Archived By")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the user that has archived the document.';
                    }
                    field("Version No."; Rec."Version No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Version No.';
                    }
                }
                group(Control5079202)
                {
                    ShowCaption = false;
                    field("Document created"; Rec."Document created")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if the Document has been created.';
                    }
                    field("Document Creation Date"; Rec."Document Creation Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Document Creation Date.';
                    }
                    field("Document Creation Time"; Rec."Document Creation Time")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Document Creation Time.';
                    }
                    field("Document Type"; Rec."Document Type")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Document Type.';
                    }
                    field("Document No."; Rec."Document No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Document No.';
                    }
                }
                group(Control5079203)
                {
                    ShowCaption = false;
                    field("Record Key"; Rec."Record Key")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Record Key.';
                        Editable = false;
                    }
                    field("Message Name"; Rec."Message Name")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Message Name.';
                        Editable = false;
                    }
                    field("Message Version"; Rec."Message Version")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Message Version.';
                        Editable = false;
                    }
                    field("Message Release"; Rec."Message Release")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Message Release.';
                        Editable = false;
                    }
                    field("ID Receiver"; Rec."ID Receiver")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Receiver ID.';
                    }
                    field("ID Sender"; Rec."ID Sender")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Sender ID.';
                    }
                }
            }
            part(Control71513; "BET FN IN SLSRPT Archive Subp")
            {
                ApplicationArea = All;
                SubPageLink = "Document No." = field("No."),
                              "Version No." = field("Version No.");
            }
            group(Kopfdaten)
            {
                Caption = 'Kopfdaten';
                field("Record Key 2"; Rec."Record Key 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key 2.';
                }
                field("Salesreport No."; Rec."Salesreport No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Salesreport No.';
                }
                field("Document Date"; Rec."Document Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Date.';
                }
                field("Sales Period Beginning"; Rec."Sales Period Beginning")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Period Beginning.';
                }
                field("Sales Period End"; Rec."Sales Period End")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Period End.';
                }
                field("GLN Sender/Seller"; Rec."GLN Sender/Seller")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Sender/Seller.';
                }
                field("GLN Receiver/Supplier"; Rec."GLN Receiver/Supplier")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Receiver/Supplier.';
                    Visible = false;
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code.';
                }
                field("Purchasing Department"; Rec."Purchasing Department")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchasing Department.';
                    Visible = false;
                }
            }
            group("Internal Fields")
            {
                Caption = 'Internal Fields';
                field("EDI Partner Code"; Rec."EDI Partner Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EDI Partner Code.';
                }
                field("Document Date (internal)"; Rec."Document Date (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Date (internal).';
                }
                field("Sales Period Beginning (int.)"; Rec."Sales Period Beginning (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Period Beginning (internal).';
                }
                field("Sales Period End (internal)"; Rec."Sales Period End (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Period End (internal).';
                }
                field("Bill-to Customer No."; Rec."Bill-to Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bill-to Customer No.';
                }
                field("Currency Code (internal)"; Rec."Currency Code (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code (internal).';
                }
                field("New Posting Date"; Rec."New Posting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the New Posting Date.';
                }
            }
            group(Processing)
            {
                Caption = 'Processing';
                field("SLSRPT Proccesing Type"; Rec."SLSRPT Proccesing Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the SLSRPT Proccesing Type.';
                }
                field("Create Inv. per Sell-to Cust."; Rec."Create Inv. per Sell-to Cust.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if invoices are created per Sell-to Customer.';
                }
                field("SLSRPT Invoice Posting Date"; Rec."SLSRPT Invoice Posting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the SLSRPT Invoice Posting Date.';
                }
                field("Return Order Mandatory"; Rec."Return Order Mandatory")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a return order is mandatory.';
                }
            }
            group("File Information")
            {
                Caption = 'File Information';
                Editable = false;
                field("File Name"; Rec."File Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the File Name.';
                    Editable = false;
                }
                field("Import Date"; Rec."Import Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Import Date.';
                    Editable = false;
                }
                field("Import Time"; Rec."Import Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Import Time.';
                    Editable = false;
                }
                field("Event No."; Rec."Event No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Event No.';
                    Editable = false;
                }
            }
        }
        area(factboxes)
        {
            systempart(Control71501; Links)
            {
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control71500; Notes)
            {
                ApplicationArea = All;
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
                ApplicationArea = All;
                Caption = 'Sales Orders / Return Orders';
                Tooltip = 'Sales Orders / Return Orders';
                Image = "Order";
                RunObject = Page "Sales List";
                RunPageLink = "BET FN Source Type" = const(5079460),
                              "BET FN Source No" = field("No.");
            }
            action("Posted Shipments")
            {
                ApplicationArea = All;
                Caption = 'Posted Shipments';
                Tooltip = 'Posted Shipments';
                Image = SalesShipment;
                RunObject = Page "Posted Sales Shipments";
                RunPageLink = "BET FN Source Type" = const(5079460),
                              "BET FN Source No" = field("No.");
            }
            action("Posted Sales Invoice")
            {
                ApplicationArea = All;
                Caption = 'Posted Sales Invoice';
                Tooltip = 'Posted Sales Invoice';
                Image = Invoice;
                RunObject = Page "Posted Sales Invoices";
                RunPageLink = "BET FN Source Type" = const(5079460),
                              "BET FN Source No" = field("No.");
            }
            action("Posted Return Receipts")
            {
                ApplicationArea = All;
                Caption = 'Posted Return Receipts';
                Tooltip = 'Posted Return Receipts';
                Image = ReturnReceipt;
                RunObject = Page "Posted Return Receipts";
                RunPageLink = "BET FN Source Type" = const(5079460),
                              "BET FN Source No" = field("No.");
            }
            action("Posted Credit Memos")
            {
                ApplicationArea = All;
                Caption = 'Posted Credit Memos';
                Tooltip = 'Posted Credit Memos';
                Image = CreditMemo;
                RunObject = Page "Posted Sales Credit Memos";
                RunPageLink = "BET FN Source Type" = const(5079460),
                              "BET FN Source No" = field("No.");
            }
            action("IN SLSRPT Statistic Entries")
            {
                ApplicationArea = All;
                Caption = 'IN SLSRPT Statistic Entries';
                Tooltip = 'IN SLSRPT Statistic Entries';
                Image = Statistics;
                RunObject = Page "BET FN IN SLSRPT Stat Ent List";
                RunPageLink = "IN SLSRPT Document No." = field("Document No.");
            }
        }
        area(Processing)
        {
            action(DownloadFile)
            {
                ApplicationArea = All;
                Caption = 'Download file';
                ToolTip = 'Downloads the file';
                Image = Export;

                trigger OnAction()
                var
                    BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
                begin
                    BETFNEDIMgt.DownloadImportFile(Rec."File Name");
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Sales Orders / Return Orders_Promoted"; "Sales Orders / Return Orders")
                {
                }
                actionref("Posted Shipments_Promoted"; "Posted Shipments")
                {
                }
                actionref("Posted Sales Invoice_Promoted"; "Posted Sales Invoice")
                {
                }
                actionref("Posted Return Receipts_Promoted"; "Posted Return Receipts")
                {
                }
                actionref("Posted Credit Memos_Promoted"; "Posted Credit Memos")
                {
                }
                actionref("IN SLSRPT Statistic Entries_Promoted"; "IN SLSRPT Statistic Entries")
                {
                }
            }
        }
    }
}