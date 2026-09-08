/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407786 "BET FN IN ORDERS Archive List"
{
    AccessByPermission = tabledata "BET FN EDI Setup" = r;
    ApplicationArea = All;
    Caption = 'IN ORDERs';
    CardPageId = "BET FN IN ORDERS Archive";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN IN ORDERS Header Arch";
    UsageCategory = History;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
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
                field("Document Type"; Rec."Document Type")
                {
                }
                field("Document No."; Rec."Document No.")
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
                field("Version No."; Rec."Version No.")
                {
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
                }
                field("EDI Partner Code"; Rec."EDI Partner Code")
                {
                }
                field("EDI Partner Description"; Rec."EDI Partner Description")
                {
                }
                field("Order Date (internal)"; Rec."Order Date (internal)")
                {
                }
                field("First Delivery Date (internal)"; Rec."First Delivery Date (internal)")
                {
                }
                field("Last Delivery Date (internal)"; Rec."Last Delivery Date (internal)")
                {
                }
                field("Sell-to Customer No."; Rec."Sell-to Customer No.")
                {
                }
                field("Bill-to Customer No."; Rec."Bill-to Customer No.")
                {
                }
                field("Ship-to Code"; Rec."Ship-to Code")
                {
                }
                field("Currency Code (internal)"; Rec."Currency Code (internal)")
                {
                }
                field("Record Key"; Rec."Record Key")
                {
                }
                field("Message Name"; Rec."Message Name")
                {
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
                }
                field("GLN Invoicing Party"; Rec."GLN Invoicing Party")
                {
                    Visible = false;
                }
                field("Vendor Account No."; Rec."Vendor Account No.")
                {
                    Visible = false;
                }
                field("Blanket Order No."; Rec."Blanket Order No.")
                {
                    Visible = false;
                }
                field("Message Function Code"; Rec."Message Function Code")
                {
                    Visible = false;
                }
                field("Order Date"; Rec."Order Date")
                {
                }
                field("First Delivery Date"; Rec."First Delivery Date")
                {
                }
                field("Last Delivery Date"; Rec."Last Delivery Date")
                {
                    Visible = false;
                }
                field("GLN Vendor"; Rec."GLN Vendor")
                {
                    Visible = false;
                }
                field("GLN Customer"; Rec."GLN Customer")
                {
                }
                field("GLN Invoice Recipient"; Rec."GLN Invoice Recipient")
                {
                }
                field("GLN Consignee"; Rec."GLN Consignee")
                {
                }
                field("Sales Campaign Code"; Rec."Sales Campaign Code")
                {
                    Visible = false;
                }
                field("Price Catalog Code"; Rec."Price Catalog Code")
                {
                    Visible = false;
                }
                field("Currency Code"; Rec."Currency Code")
                {
                }
                field("GLN Distributive Channel"; Rec."GLN Distributive Channel")
                {
                    Visible = false;
                }
                field("Purchasing Dept. Code"; Rec."Purchasing Dept. Code")
                {
                    Visible = false;
                }
                field("Contact Customer"; Rec."Contact Customer")
                {
                    Visible = false;
                }
                field("Valuta Date"; Rec."Valuta Date")
                {
                    Visible = false;
                }
                field("Type Of Shipping"; Rec."Type Of Shipping")
                {
                    Visible = false;
                }
                field("Carrier Name"; Rec."Carrier Name")
                {
                    Visible = false;
                }
                field("Consignee Name"; Rec."Consignee Name")
                {
                }
                field("Consignee Address"; Rec."Consignee Address")
                {
                }
                field("Consignee City"; Rec."Consignee City")
                {
                }
                field("Consignee Post Code"; Rec."Consignee Post Code")
                {
                }
                field("Remain Correction Indicator"; Rec."Remain Correction Indicator")
                {
                    Visible = false;
                }
                field("Record Key 3"; Rec."Record Key 3")
                {
                    Visible = false;
                }
                field("Number of Lines"; Rec."Number of Lines")
                {
                    Visible = false;
                }
                field("Total Order Quantity"; Rec."Total Order Quantity")
                {
                    Visible = false;
                }
            }
        }
        area(FactBoxes)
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
        area(Processing)
        {
            group("F&unctions")
            {
                Caption = 'Functions';
            }
        }
    }
}