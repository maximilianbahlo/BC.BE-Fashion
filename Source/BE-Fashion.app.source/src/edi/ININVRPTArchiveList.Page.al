page 5407782 "IN INVRPT Archive List"
{
    // BEDAV BL 02.02.2017 : Layout
    // beterna BL 30.07.2018 : Layout

    Caption = 'IN INVRPT Archive List';
    CardPageID = "IN INVRPT Archive";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "IN INVRPT Header Archive";
    UsageCategory = History;

    layout
    {
        area(content)
        {
            repeater(Control71542)
            {
                ShowCaption = false;
                field("No."; "No.")
                {
                }
                field(Description; Description)
                {
                    Visible = false;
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
                field("Inventory Calculated"; "Inventory Calculated")
                {
                }
                field("Document Date (internal)"; "Document Date (internal)")
                {
                }
                field("Inventory Report Date (int.)"; "Inventory Report Date (int.)")
                {
                }
                field("Location Code (internal)"; "Location Code (internal)")
                {
                }
                field("Transfer-From Loc. Code (int.)"; "Transfer-From Loc. Code (int.)")
                {
                }
                field("Transfer-To Loc. Code (int.)"; "Transfer-To Loc. Code (int.)")
                {
                }
                field("Transfer Date (internal)"; "Transfer Date (internal)")
                {
                }
                field("Sell-to Customer No."; "Sell-to Customer No.")
                {
                }
                field("Bill-to Customer No."; "Bill-to Customer No.")
                {
                }
                field("Currency Code (internal)"; "Currency Code (internal)")
                {
                }
                field("EDI Partner Code"; "EDI Partner Code")
                {
                }
                field("Item Jnl. Templ."; "Item Jnl. Templ.")
                {
                    Visible = false;
                }
                field("Item Jnl. Name"; "Item Jnl. Name")
                {
                    Visible = false;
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
                    Visible = false;
                }
                field("Record Key"; "Record Key")
                {
                    Visible = false;
                }
                field("Message Name"; "Message Name")
                {
                    Visible = false;
                }
                field("Message Version"; "Message Version")
                {
                    Visible = false;
                }
                field("Message Release"; "Message Release")
                {
                    Visible = false;
                }
                field("ID Receiver"; "ID Receiver")
                {
                }
                field("ID Sender"; "ID Sender")
                {
                }
                field("Record Key 2"; "Record Key 2")
                {
                    Visible = false;
                }
                field("Inventory Report No."; "Inventory Report No.")
                {
                }
                field("Document Date"; "Document Date")
                {
                    Visible = false;
                }
                field("Inventory Report Date"; "Inventory Report Date")
                {
                    Visible = false;
                }
                field("Start Date"; "Start Date")
                {
                    Visible = false;
                }
                field("End Date"; "End Date")
                {
                    Visible = false;
                }
                field("GLN Seller"; "GLN Seller")
                {
                }
                field("GLN Supplier"; "GLN Supplier")
                {
                }
                field("GLN Reporter"; "GLN Reporter")
                {
                    Visible = false;
                }
                field("Purchasing Department"; "Purchasing Department")
                {
                    Visible = false;
                }
                field("GLN Location"; "GLN Location")
                {
                }
                field("Report Document Type"; "Report Document Type")
                {
                }
                field("GLN Sender Location"; "GLN Sender Location")
                {
                }
                field("GLN Receiver Location"; "GLN Receiver Location")
                {
                }
                field("Transfer Date"; "Transfer Date")
                {
                }
                field("Department of Branch Inv. Rep."; "Department of Branch Inv. Rep.")
                {
                    Visible = false;
                }
                field("Department of Receiving Branch"; "Department of Receiving Branch")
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
    }
}

