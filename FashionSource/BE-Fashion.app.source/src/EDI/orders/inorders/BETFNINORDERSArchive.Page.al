/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407784 "BET FN IN ORDERS Archive"
{

    Caption = 'IN ORDERS Archive';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    SourceTable = "BET FN IN ORDERS Header Arch";
    UsageCategory = None;
    ApplicationArea = All;
    Extensible = true;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                group(Control5079218)
                {
                    ShowCaption = false;
                    field("No."; Rec."No.")
                    {
                    }
                    field(Description; Rec.Description)
                    {
                    }
                    field("Has Error"; Rec."Has Error")
                    {
                    }
                    field("Error Text"; Rec."Error Text")
                    {
                    }
                }
                group(Control5079221)
                {
                    ShowCaption = false;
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
                }
                group(Control5079219)
                {
                    ShowCaption = false;
                    field("Document created"; Rec."Document created")
                    {
                    }
                    field("Document Creation Date"; Rec."Document Creation Date")
                    {
                    }
                    field("Document Creation Time"; Rec."Document Creation Time")
                    {
                    }
                    field("Document Type"; Rec."Document Type")
                    {
                    }
                    field("Document No."; Rec."Document No.")
                    {
                    }
                }
                group(Control5079220)
                {
                    ShowCaption = false;
                    field("Record Key"; Rec."Record Key")
                    {
                        Editable = false;
                    }
                    field("Message Name"; Rec."Message Name")
                    {
                        Editable = false;
                    }
                    field("Message Version"; Rec."Message Version")
                    {
                        Editable = false;
                        Visible = false;
                    }
                    field("Message Release"; Rec."Message Release")
                    {
                        Editable = false;
                        Visible = false;
                    }
                    field("ID Receiver"; Rec."ID Receiver")
                    {
                    }
                    field("ID Sender"; Rec."ID Sender")
                    {
                    }
                }
            }
            part(Control60; "BET FN IN ORDERS Archive Sub")
            {
                SubPageLink = "Document No." = field("No."), "Version No." = field("Version No.");
                SubPageView = sorting("Document No.", "Line No.");
            }
            group("Header Data")
            {
                Caption = 'Header Data';
                field("Record Key 2"; Rec."Record Key 2")
                {
                }
                field("Order Type Code"; Rec."Order Type Code")
                {
                }
                field("Order No."; Rec."Order No.")
                {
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
                field("GLN Invoicing Party"; Rec."GLN Invoicing Party")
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
                field("Vendor Account No."; Rec."Vendor Account No.")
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
            }
            group("Sum")
            {
                Caption = 'Sum';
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
            group("Internal Fields")
            {
                Caption = 'Internal Fields';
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
                field("Order Type (variable)"; Rec."Order Type (variable)")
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
            }
            group(Processing)
            {
                Caption = 'Processing';
                field("Transfer Customer"; Rec."Transfer Customer")
                {
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = '#48036 Pending removal - replaced by field "Transf./ Shadow Loc. Customer" (will be removed in 30.2)';
                    ObsoleteTag = '28.2';
                }
                field("Transf./ Shadow Loc. Customer"; Rec."Transf./ Shadow Loc. Customer")
                {
                }
                field("No Sales Order Relase"; Rec."No Sales Order Relase")
                {
                }
            }
            group("File Information")
            {
                Caption = 'File Information';
                Editable = false;
                field("Import Date"; Rec."Import Date")
                {
                    Editable = false;
                }
                field("Import Time"; Rec."Import Time")
                {
                    Editable = false;
                }
                field("File Name"; Rec."File Name")
                {
                    Editable = false;
                    Importance = Additional;
                }
                field("File Name (Archive)"; Rec."File Name (Archive)")
                {
                    Editable = false;
                }
                field("Event No."; Rec."Event No.")
                {
                    Editable = false;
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
            action(DownloadFile)
            {
                Caption = 'Download file';
                ToolTip = 'Downloads the file';
                Image = Export;

                trigger OnAction()
                var
                    BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
                begin
                    if Rec."File Name (Archive)" <> '' then
                        BETFNEDIMgt.DownloadImportFile(Rec."File Name (Archive)")
                    else
                        BETFNEDIMgt.DownloadImportFile(Rec."File Name");
                end;
            }
        }
    }
}