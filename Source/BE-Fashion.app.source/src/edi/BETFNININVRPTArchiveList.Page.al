/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407782 "BET FN IN INVRPT Archive List"
{
    // BEDAV BL 02.02.2017 : Layout
    // beterna BL 30.07.2018 : Layout

    ApplicationArea = All;
    Caption = 'IN INVRPT Archive List';
    CardPageID = "BET FN IN INVRPT Archive";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN IN INVRPT Header Arch";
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
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Visible = false;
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
                field("Inventory Calculated"; "Inventory Calculated")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory Calculated.';
                }
                field("Document Date (internal)"; "Document Date (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Date (internal).';
                }
                field("Inventory Report Date (int.)"; "Inventory Report Date (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory Report Date (internal).';
                }
                field("Location Code (internal)"; "Location Code (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code (internal).';
                }
                field("Transfer-From Loc. Code (int.)"; "Transfer-From Loc. Code (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transfer-From Loc. Code (internal).';
                }
                field("Transfer-To Loc. Code (int.)"; "Transfer-To Loc. Code (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transfer-To Loc. Code (internal).';
                }
                field("Transfer Date (internal)"; "Transfer Date (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transfer Date (internal).';
                }
                field("Sell-to Customer No."; "Sell-to Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sell-to Customer No.';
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
                field("EDI Partner Code"; "EDI Partner Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EDI Partner Code.';
                }
                field("Item Jnl. Templ."; "Item Jnl. Templ.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Jnl. Templ.';
                    Visible = false;
                }
                field("Item Jnl. Name"; "Item Jnl. Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Jnl. Name.';
                    Visible = false;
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
                    Visible = false;
                }
                field("Record Key"; "Record Key")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key.';
                    Visible = false;
                }
                field("Message Name"; "Message Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Message Name.';
                    Visible = false;
                }
                field("Message Version"; "Message Version")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Message Version.';
                    Visible = false;
                }
                field("Message Release"; "Message Release")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Message Release.';
                    Visible = false;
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
                    Visible = false;
                }
                field("Inventory Report No."; "Inventory Report No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory Report No.';
                }
                field("Document Date"; "Document Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Date.';
                    Visible = false;
                }
                field("Inventory Report Date"; "Inventory Report Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory Report Date.';
                    Visible = false;
                }
                field("Start Date"; "Start Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Start Date.';
                    Visible = false;
                }
                field("End Date"; "End Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the End Date.';
                    Visible = false;
                }
                field("GLN Seller"; "GLN Seller")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Seller.';
                }
                field("GLN Supplier"; "GLN Supplier")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Supplier.';
                }
                field("GLN Reporter"; "GLN Reporter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Reporter.';
                    Visible = false;
                }
                field("Purchasing Department"; "Purchasing Department")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchasing Department.';
                    Visible = false;
                }
                field("GLN Location"; "GLN Location")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Location.';
                }
                field("Report Document Type"; "Report Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Report Document Type.';
                }
                field("GLN Sender Location"; "GLN Sender Location")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Sender Location.';
                }
                field("GLN Receiver Location"; "GLN Receiver Location")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Receiver Location.';
                }
                field("Transfer Date"; "Transfer Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transfer Date.';
                }
                field("Department of Branch Inv. Rep."; "Department of Branch Inv. Rep.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Department of Branch Inv. Rep.';
                    Visible = false;
                }
                field("Department of Receiving Branch"; "Department of Receiving Branch")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Department of Receiving Branch.';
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
    }
}

