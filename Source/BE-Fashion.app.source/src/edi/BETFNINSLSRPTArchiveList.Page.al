/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407779 "BET FN IN SLSRPT Archive List"
{
    // BEDAV BL 27.05.2016 : Anpassung an gelöschte Felder in SlsCrMemo & SlsInvoice
    // beterna BL 30.07.2018 : Layout

    ApplicationArea = All;
    Caption = 'IN SLSRPT Archive List';
    CardPageID = "BET FN IN SLSRPT Archive";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN IN SLSRPT Header Arch";
    UsageCategory = History;

    layout
    {
        area(content)
        {
            repeater(Control71535)
            {
                ShowCaption = false;
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field("Version No."; "Version No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Version No.';
                }
                field("Has Error"; "Has Error")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the document has an error.';
                }
                field("Error Text"; "Error Text")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Error Text.';
                }
                field("Document created"; "Document created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the Document has been created.';
                }
                field("Document Type"; "Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Type.';
                    Visible = false;
                }
                field("Document No."; "Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                }
                field("Document Creation Date"; "Document Creation Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Creation Date.';
                }
                field("Document Creation Time"; "Document Creation Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Creation Time.';
                }
                field("Manual Archived"; "Manual Archived")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the document was manually archived.';
                }
                field("Time Archived"; "Time Archived")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Archive Time.';
                }
                field("Date Archived"; "Date Archived")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Archive Date.';
                }
                field("Archived By"; "Archived By")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the user that has archived the document.';
                }
                field("Import Date"; "Import Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Import Date.';
                }
                field("Import Time"; "Import Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Import Time.';
                }
                field("File Name"; "File Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the File Name.';
                }
                field("Event No."; "Event No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Event No.';
                }
                field("EDI Partner Code"; "EDI Partner Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EDI Partner Code.';
                }
                field("Document Date (internal)"; "Document Date (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Date (internal).';
                }
                field("Sales Period Beginning (int.)"; "Sales Period Beginning (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Period Beginning (internal).';
                }
                field("Sales Period End (internal)"; "Sales Period End (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Period End (internal).';
                }
                field("Bill-to Customer No."; "Bill-to Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bill-to Customer No.';
                }
                field("Currency Code (internal)"; "Currency Code (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code (internal).';
                }
                field("Record Key"; "Record Key")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key.';
                }
                field("Message Name"; "Message Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Message Name.';
                }
                field("Message Version"; "Message Version")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Message Version.';
                }
                field("Message Release"; "Message Release")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Message Release.';
                }
                field("ID Receiver"; "ID Receiver")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Receiver ID.';
                }
                field("ID Sender"; "ID Sender")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sender ID.';
                }
                field("Record Key 2"; "Record Key 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key 2.';
                }
                field("Salesreport No."; "Salesreport No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Salesreport No.';
                }
                field("Document Date"; "Document Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Date.';
                }
                field("Sales Period Beginning"; "Sales Period Beginning")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Period Beginning.';
                }
                field("Sales Period End"; "Sales Period End")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Period End.';
                }
                field("GLN Sender/Seller"; "GLN Sender/Seller")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Sender/Seller.';
                }
                field("GLN Receiver/Supplier"; "GLN Receiver/Supplier")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Receiver/Supplier.';
                    Visible = false;
                }
                field("Currency Code"; "Currency Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code.';
                }
                field("Purchasing Department"; "Purchasing Department")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchasing Department.';
                    Visible = false;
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
        area(processing)
        {
            action("Open Document")
            {
                ApplicationArea = All;
                Caption = 'Open Sales Invoice Documents';
                Tooltip = 'Open Sales Invoice Documents';
                Image = OpenJournal;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    SalesInvoiceHeader_LT: Record "Sales Invoice Header";
                    NoDocExistsMsg: Label 'No Documents Existing.';
                begin
                    // BEDAV OL CZ 14.11.14
                    SalesInvoiceHeader_LT.Reset();

                    // BEDAV BL 27.05.2016 ...
                    SalesInvoiceHeader_LT.SetRange("BET FN Source Type", Database::"BET FN IN SLSRPT Header");
                    SalesInvoiceHeader_LT.SetRange("BET FN Source No", "No.");
                    SalesInvoiceHeader_LT.SetRange("BET FN Source Subtype", 0);

                    //Statt:
                    // SalesInvoiceHeader_LT.SetRange("Created from IN SLSRPT",TRUE);
                    // SalesInvoiceHeader_LT.SetRange("IN SLSRPT No.","No.");
                    // ... BEDAV BL 27.05.2016

                    if SalesInvoiceHeader_LT.FindSet() then
                        Page.Run(0, SalesInvoiceHeader_LT)
                    else
                        Message(NoDocExistsMsg);
                end;
            }
            action("Open Document 2")
            {
                ApplicationArea = All;
                Caption = 'Open Sales Cr.Memo Documents';
                Tooltip = 'Open Sales Cr.Memo Documents';
                Image = OpenWorksheet;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    SalesCrMemoHeader_LT: Record "Sales Cr.Memo Header";
                    NoDocExistsMsg: Label 'No Documents Existing.';
                begin
                    // BEDAV OL CZ 27.11.14
                    SalesCrMemoHeader_LT.Reset();

                    // BEDAV BL 27.05.2016 ...
                    SalesCrMemoHeader_LT.SetRange("BET FN Source Type", Database::"BET FN IN SLSRPT Header");
                    SalesCrMemoHeader_LT.SetRange("BET FN Source No", "No.");
                    SalesCrMemoHeader_LT.SetRange("BET FN Source Subtype", 0);

                    //statt:
                    // SalesCrMemoHeader_LT.SetRange("Created from IN SLSRPT",TRUE);
                    // SalesCrMemoHeader_LT.SetRange("IN SLSRPT No.","No.");
                    // ... BEDAV BL 27.05.2016

                    if SalesCrMemoHeader_LT.FindSet() then
                        Page.Run(0, SalesCrMemoHeader_LT)
                    else
                        Message(NoDocExistsMsg);
                end;
            }
        }
    }
}

