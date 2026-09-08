/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407782 "BET FN IN INVRPT Archive List"
{
    AccessByPermission = tabledata "BET FN EDI Setup" = r;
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
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control71542)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                }
                field(Description; Rec.Description)
                {
                    Visible = false;
                }
                field("Version No."; Rec."Version No.")
                {
                }
                field("Has Error"; Rec."Has Error")
                {
                }
                field("Error Text"; Rec."Error Text")
                {
                }
                field("Document created"; Rec."Document created")
                {
                }
                field("Document Creation Date"; Rec."Document Creation Date")
                {
                }
                field("Document Creation Time"; Rec."Document Creation Time")
                {
                }
                field("Manual Archived"; Rec."Manual Archived")
                {
                }
                field("Time Archived"; Rec."Time Archived")
                {
                }
                field("Date Archived"; Rec."Date Archived")
                {
                }
                field("Archived By"; Rec."Archived By")
                {
                }
                field("Inventory Calculated"; Rec."Inventory Calculated")
                {
                }
                field("Document Date (internal)"; Rec."Document Date (internal)")
                {
                }
                field("Inventory Report Date (int.)"; Rec."Inventory Report Date (int.)")
                {
                }
                field("Location Code (internal)"; Rec."Location Code (internal)")
                {
                }
                field("Transfer-From Loc. Code (int.)"; Rec."Transfer-From Loc. Code (int.)")
                {
                }
                field("Transfer-To Loc. Code (int.)"; Rec."Transfer-To Loc. Code (int.)")
                {
                }
                field("Transfer Date (internal)"; Rec."Transfer Date (internal)")
                {
                }
                field("Sell-to Customer No."; Rec."Sell-to Customer No.")
                {
                }
                field("Bill-to Customer No."; Rec."Bill-to Customer No.")
                {
                }
                field("Currency Code (internal)"; Rec."Currency Code (internal)")
                {
                }
                field("EDI Partner Code"; Rec."EDI Partner Code")
                {
                }
                field("Item Jnl. Templ."; Rec."Item Jnl. Templ.")
                {
                    Visible = false;
                }
                field("Item Jnl. Name"; Rec."Item Jnl. Name")
                {
                    Visible = false;
                }
                field("Import Date"; Rec."Import Date")
                {
                }
                field("Import Time"; Rec."Import Time")
                {
                }
                field("File Name"; Rec."File Name")
                {
                    Visible = false;
                }

                field("File Name (Archive)"; Rec."File Name (Archive)")
                {
                }
                field("Event No."; Rec."Event No.")
                {
                    Visible = false;
                }
                field("Record Key"; Rec."Record Key")
                {
                    Visible = false;
                }
                field("Message Name"; Rec."Message Name")
                {
                    Visible = false;
                }
                field("Message Version"; Rec."Message Version")
                {
                    Visible = false;
                }
                field("Message Release"; Rec."Message Release")
                {
                    Visible = false;
                }
                field("ID Receiver"; Rec."ID Receiver")
                {
                }
                field("ID Sender"; Rec."ID Sender")
                {
                }
                field("Record Key 2"; Rec."Record Key 2")
                {
                    Visible = false;
                }
                field("Inventory Report No."; Rec."Inventory Report No.")
                {
                }
                field("Document Date"; Rec."Document Date")
                {
                    Visible = false;
                }
                field("Inventory Report Date"; Rec."Inventory Report Date")
                {
                    Visible = false;
                }
                field("Start Date"; Rec."Start Date")
                {
                    Visible = false;
                }
                field("End Date"; Rec."End Date")
                {
                    Visible = false;
                }
                field("GLN Seller"; Rec."GLN Seller")
                {
                }
                field("GLN Supplier"; Rec."GLN Supplier")
                {
                }
                field("GLN Reporter"; Rec."GLN Reporter")
                {
                    Visible = false;
                }
                field("Purchasing Department"; Rec."Purchasing Department")
                {
                    Visible = false;
                }
                field("GLN Location"; Rec."GLN Location")
                {
                }
                field("Report Document Type"; Rec."Report Document Type")
                {
                }
                field("GLN Sender Location"; Rec."GLN Sender Location")
                {
                }
                field("GLN Receiver Location"; Rec."GLN Receiver Location")
                {
                }
                field("Transfer Date"; Rec."Transfer Date")
                {
                }
                field("Department of Branch Inv. Rep."; Rec."Department of Branch Inv. Rep.")
                {
                    Visible = false;
                }
                field("Department of Receiving Branch"; Rec."Department of Receiving Branch")
                {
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