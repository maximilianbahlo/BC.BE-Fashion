page 5407779 "IN SLSRPT Archive List"
{
    // BEDAV BL 27.05.2016 : Anpassung an gelöschte Felder in SlsCrMemo & SlsInvoice
    // beterna BL 30.07.2018 : Layout

    Caption = 'IN SLSRPT Archive List';
    CardPageID = "IN SLSRPT Archive";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "IN SLSRPT Header Archive";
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
                }
                field("Version No."; "Version No.")
                {
                }
                field("Has Error"; "Has Error")
                {
                }
                field("Error Text"; "Error Text")
                {
                }
                field("Document created"; "Document created")
                {
                }
                field("Document Type"; "Document Type")
                {
                    Visible = false;
                }
                field("Document No."; "Document No.")
                {
                }
                field("Document Creation Date"; "Document Creation Date")
                {
                }
                field("Document Creation Time"; "Document Creation Time")
                {
                }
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
                field("Import Date"; "Import Date")
                {
                }
                field("Import Time"; "Import Time")
                {
                }
                field("File Name"; "File Name")
                {
                }
                field("Event No."; "Event No.")
                {
                }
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
                field("Record Key"; "Record Key")
                {
                }
                field("Message Name"; "Message Name")
                {
                }
                field("Message Version"; "Message Version")
                {
                }
                field("Message Release"; "Message Release")
                {
                }
                field("ID Receiver"; "ID Receiver")
                {
                }
                field("ID Sender"; "ID Sender")
                {
                }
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
        area(processing)
        {
            action("Open Document")
            {
                Caption = 'Open Sales Invoice Documents';
                Image = OpenJournal;
                Promoted = true;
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
                    SalesInvoiceHeader_LT.SetRange("Source Type", Database::"IN SLSRPT Header");
                    SalesInvoiceHeader_LT.SetRange("Source No.", "No.");
                    SalesInvoiceHeader_LT.SetRange("Source Subtype", 0);

                    //Statt:
                    // SalesInvoiceHeader_LT.SETRANGE("Created from IN SLSRPT",TRUE);
                    // SalesInvoiceHeader_LT.SETRANGE("IN SLSRPT No.","No.");
                    // ... BEDAV BL 27.05.2016

                    if SalesInvoiceHeader_LT.FindSet() then
                        Page.Run(0, SalesInvoiceHeader_LT)
                    else
                        Message(NoDocExistsMsg);
                end;
            }
            action("Open Document 2")
            {
                Caption = 'Open Sales Cr.Memo Documents';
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
                    SalesCrMemoHeader_LT.SetRange("Source Type", Database::"IN SLSRPT Header");
                    SalesCrMemoHeader_LT.SetRange("Source No.", "No.");
                    SalesCrMemoHeader_LT.SetRange("Source Subtype", 0);

                    //statt:
                    // SalesCrMemoHeader_LT.SETRANGE("Created from IN SLSRPT",TRUE);
                    // SalesCrMemoHeader_LT.SETRANGE("IN SLSRPT No.","No.");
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

