/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407782 "BET FN IN INVRPT Archive List"
{
    // BEDAV BL 02.02.2017 : Layout
    // beterna BL 30.07.2018 : Layout

    ApplicationArea = All;
    Caption = 'IN INVRPT Archives';
    CardPageId = "BET FN IN INVRPT Archive";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN IN INVRPT Header Arch";
    UsageCategory = History;

    layout
    {
        area(Content)
        {
            repeater(Control71542)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                    Visible = false;
                }
                field("Version No."; Rec."Version No.")
                {
                    ToolTip = 'Specifies the Version No.';
                }
                field("Has Error"; Rec."Has Error")
                {
                    ToolTip = 'Specifies if the document has an error.';
                }
                field("Error Text"; Rec."Error Text")
                {
                    ToolTip = 'Specifies the Error Text.';
                }
                field("Document created"; Rec."Document created")
                {
                    ToolTip = 'Specifies if the Document has been created.';
                }
                field("Document Creation Date"; Rec."Document Creation Date")
                {
                    ToolTip = 'Specifies the Document Creation Date.';
                }
                field("Document Creation Time"; Rec."Document Creation Time")
                {
                    ToolTip = 'Specifies the Document Creation Time.';
                }
                field("Manual Archived"; Rec."Manual Archived")
                {
                    ToolTip = 'Specifies if the document was manually archived.';
                }
                field("Time Archived"; Rec."Time Archived")
                {
                    ToolTip = 'Specifies the Archive Time.';
                }
                field("Date Archived"; Rec."Date Archived")
                {
                    ToolTip = 'Specifies the Archive Date.';
                }
                field("Archived By"; Rec."Archived By")
                {
                    ToolTip = 'Specifies the user that has archived the document.';
                }
                field("Inventory Calculated"; Rec."Inventory Calculated")
                {
                    ToolTip = 'Specifies the Inventory Calculated.';
                }
                field("Document Date (internal)"; Rec."Document Date (internal)")
                {
                    ToolTip = 'Specifies the Document Date (internal).';
                }
                field("Inventory Report Date (int.)"; Rec."Inventory Report Date (int.)")
                {
                    ToolTip = 'Specifies the Inventory Report Date (internal).';
                }
                field("Location Code (internal)"; Rec."Location Code (internal)")
                {
                    ToolTip = 'Specifies the Location Code (internal).';
                }
                field("Transfer-From Loc. Code (int.)"; Rec."Transfer-From Loc. Code (int.)")
                {
                    ToolTip = 'Specifies the Transfer-From Loc. Code (internal).';
                }
                field("Transfer-To Loc. Code (int.)"; Rec."Transfer-To Loc. Code (int.)")
                {
                    ToolTip = 'Specifies the Transfer-To Loc. Code (internal).';
                }
                field("Transfer Date (internal)"; Rec."Transfer Date (internal)")
                {
                    ToolTip = 'Specifies the Transfer Date (internal).';
                }
                field("Sell-to Customer No."; Rec."Sell-to Customer No.")
                {
                    ToolTip = 'Specifies the Sell-to Customer No.';
                }
                field("Bill-to Customer No."; Rec."Bill-to Customer No.")
                {
                    ToolTip = 'Specifies the Bill-to Customer No.';
                }
                field("Currency Code (internal)"; Rec."Currency Code (internal)")
                {
                    ToolTip = 'Specifies the Currency Code (internal).';
                }
                field("EDI Partner Code"; Rec."EDI Partner Code")
                {
                    ToolTip = 'Specifies the EDI Partner Code.';
                }
                field("Item Jnl. Templ."; Rec."Item Jnl. Templ.")
                {
                    ToolTip = 'Specifies the Item Jnl. Templ.';
                    Visible = false;
                }
                field("Item Jnl. Name"; Rec."Item Jnl. Name")
                {
                    ToolTip = 'Specifies the Item Jnl. Name.';
                    Visible = false;
                }
                field("Import Date"; Rec."Import Date")
                {
                    ToolTip = 'Specifies the Import Date.';
                }
                field("Import Time"; Rec."Import Time")
                {
                    ToolTip = 'Specifies the Import Time.';
                }
                field("File Name"; Rec."File Name")
                {
                    ToolTip = 'Specifies the File Name.';
                }
                field("Event No."; Rec."Event No.")
                {
                    ToolTip = 'Specifies the Event No.';
                    Visible = false;
                }
                field("Record Key"; Rec."Record Key")
                {
                    ToolTip = 'Specifies the Record Key.';
                    Visible = false;
                }
                field("Message Name"; Rec."Message Name")
                {
                    ToolTip = 'Specifies the Message Name.';
                    Visible = false;
                }
                field("Message Version"; Rec."Message Version")
                {
                    ToolTip = 'Specifies the Message Version.';
                    Visible = false;
                }
                field("Message Release"; Rec."Message Release")
                {
                    ToolTip = 'Specifies the Message Release.';
                    Visible = false;
                }
                field("ID Receiver"; Rec."ID Receiver")
                {
                    ToolTip = 'Specifies the Receiver ID.';
                }
                field("ID Sender"; Rec."ID Sender")
                {
                    ToolTip = 'Specifies the Sender ID.';
                }
                field("Record Key 2"; Rec."Record Key 2")
                {
                    ToolTip = 'Specifies the Record Key 2.';
                    Visible = false;
                }
                field("Inventory Report No."; Rec."Inventory Report No.")
                {
                    ToolTip = 'Specifies the Inventory Report No.';
                }
                field("Document Date"; Rec."Document Date")
                {
                    ToolTip = 'Specifies the Document Date.';
                    Visible = false;
                }
                field("Inventory Report Date"; Rec."Inventory Report Date")
                {
                    ToolTip = 'Specifies the Inventory Report Date.';
                    Visible = false;
                }
                field("Start Date"; Rec."Start Date")
                {
                    ToolTip = 'Specifies the Start Date.';
                    Visible = false;
                }
                field("End Date"; Rec."End Date")
                {
                    ToolTip = 'Specifies the End Date.';
                    Visible = false;
                }
                field("GLN Seller"; Rec."GLN Seller")
                {
                    ToolTip = 'Specifies the GLN Seller.';
                }
                field("GLN Supplier"; Rec."GLN Supplier")
                {
                    ToolTip = 'Specifies the GLN Supplier.';
                }
                field("GLN Reporter"; Rec."GLN Reporter")
                {
                    ToolTip = 'Specifies the GLN Reporter.';
                    Visible = false;
                }
                field("Purchasing Department"; Rec."Purchasing Department")
                {
                    ToolTip = 'Specifies the Purchasing Department.';
                    Visible = false;
                }
                field("GLN Location"; Rec."GLN Location")
                {
                    ToolTip = 'Specifies the GLN Location.';
                }
                field("Report Document Type"; Rec."Report Document Type")
                {
                    ToolTip = 'Specifies the Report Document Type.';
                }
                field("GLN Sender Location"; Rec."GLN Sender Location")
                {
                    ToolTip = 'Specifies the GLN Sender Location.';
                }
                field("GLN Receiver Location"; Rec."GLN Receiver Location")
                {
                    ToolTip = 'Specifies the GLN Receiver Location.';
                }
                field("Transfer Date"; Rec."Transfer Date")
                {
                    ToolTip = 'Specifies the Transfer Date.';
                }
                field("Department of Branch Inv. Rep."; Rec."Department of Branch Inv. Rep.")
                {
                    ToolTip = 'Specifies the Department of Branch Inv. Rep.';
                    Visible = false;
                }
                field("Department of Receiving Branch"; Rec."Department of Receiving Branch")
                {
                    ToolTip = 'Specifies the Department of Receiving Branch.';
                    Visible = false;
                }
            }
        }
        area(FactBoxes)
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