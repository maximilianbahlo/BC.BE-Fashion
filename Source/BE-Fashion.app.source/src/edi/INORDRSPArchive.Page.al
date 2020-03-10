page 5079481 "IN ORDRSP Archive"
{
    // BEDAV BL 02.02.2017 : Layout
    // beterna BL 30.07.2018 : Layout

    Caption = 'IN ORDRSP Archive';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    SourceTable = "IN ORDRSP Header Archive";

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                group(Control5079203)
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
                group(Control5079204)
                {
                    ShowCaption = false;
                    field("Manual Archived"; "Manual Archived")
                    {
                    }
                    field("Date Archived"; "Date Archived")
                    {
                    }
                    field("Time Archived"; "Time Archived")
                    {
                    }
                    field("Archived By"; "Archived By")
                    {
                    }
                    field("Version No."; "Version No.")
                    {
                    }
                }
                group(Control5079205)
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
                group(Control5079206)
                {
                    ShowCaption = false;
                    field("Record Key"; "Record Key")
                    {
                    }
                    field("Message Name"; "Message Name")
                    {
                    }
                    field("ID Receiver"; "ID Receiver")
                    {
                    }
                    field("Receiver Name"; "Receiver Name")
                    {
                    }
                    field("ID Sender"; "ID Sender")
                    {
                    }
                }
            }
            part(Control1000000042; "IN ORDRSP Archive Subform")
            {
                Editable = false;
                SubPageLink = "Document No." = FIELD("No."),
                              "Version No." = FIELD("Version No.");
            }
            group("Internal Fields")
            {
                Caption = 'Internal Fields';
                field("EDI Partner Code"; "EDI Partner Code")
                {
                    Editable = false;
                }
                field("EDI Partner Description"; "EDI Partner Description")
                {
                }
                field("GLN Participant Name"; "GLN Participant Name")
                {
                }
                field("GLN Vendor (internal)"; "GLN Vendor (internal)")
                {
                }
                field("Buy-from Vendor No."; "Buy-from Vendor No.")
                {
                }
                field("Pay-to Vendor No."; "Pay-to Vendor No.")
                {
                }
                field("Currency Code (internal)"; "Currency Code (internal)")
                {
                }
                field("Currency Factor (internal)"; "Currency Factor (internal)")
                {
                }
                field("Order Response No. (internal)"; "Order Response No. (internal)")
                {
                }
                field("Order Response Date (internal)"; "Order Response Date (internal)")
                {
                }
                field("Vendor Order No. (internal)"; "Vendor Order No. (internal)")
                {
                }
                field("Customer Order No. (internal)"; "Customer Order No. (internal)")
                {
                }
            }
            group(Processing)
            {
                Caption = 'Processing';
                field("Create Purch. Order"; "Create Purch. Order")
                {
                }
            }
            group("Datei Informationen")
            {
                Caption = 'Datei Informationen';
                Editable = false;
                field("File Name"; "File Name")
                {
                }
                field("Import Date"; "Import Date")
                {
                }
                field("Import Time"; "Import Time")
                {
                }
                field("Event No."; "Event No.")
                {
                }
            }
            group(Information)
            {
                Caption = 'Information';
            }
        }
        area(factboxes)
        {
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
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
                Caption = 'Open Document';
                Image = OpenJournal;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    PurchaseHeader_LT: Record "Purchase Header";
                    FashionPurchaseOrder_LP: Page "Purchase Order";
                begin
                    // BEDAV OL CZ 14.11.14
                    PurchaseHeader_LT.Reset();
                    PurchaseHeader_LT.SetRange("Source Type", Database::"IN ORDRSP Header");
                    PurchaseHeader_LT.SetRange("Source Subtype", 0);
                    PurchaseHeader_LT.SetRange("Source No.", "No.");
                    if PurchaseHeader_LT.FindSet() then begin
                        Clear(FashionPurchaseOrder_LP);
                        FashionPurchaseOrder_LP.SetTableView(PurchaseHeader_LT);
                        FashionPurchaseOrder_LP.Run();
                    end;
                end;
            }
        }
    }
}

