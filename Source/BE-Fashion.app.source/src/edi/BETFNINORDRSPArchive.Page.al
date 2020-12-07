/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5079481 "BET FN IN ORDRSP Archive"
{
    // BEDAV BL 02.02.2017 : Layout
    // beterna BL 30.07.2018 : Layout

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'IN ORDRSP Archive';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    SourceTable = "BET FN IN ORDRSP Hdr Archive";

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
                        ApplicationArea = All;
                        Tooltip = 'Specifies the No.';
                    }
                    field(Description; Description)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Description.';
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
                }
                group(Control5079204)
                {
                    ShowCaption = false;
                    field("Manual Archived"; "Manual Archived")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if the document was manually archived.';
                    }
                    field("Date Archived"; "Date Archived")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Archive Date.';
                    }
                    field("Time Archived"; "Time Archived")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Archive Time.';
                    }
                    field("Archived By"; "Archived By")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the user that has archived the document.';
                    }
                    field("Version No."; "Version No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Version No.';
                    }
                }
                group(Control5079205)
                {
                    ShowCaption = false;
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
                    field("Document Type"; "Document Type")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Document Type.';
                    }
                    field("Document No."; "Document No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Document No.';
                    }
                }
                group(Control5079206)
                {
                    ShowCaption = false;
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
                    field("ID Receiver"; "ID Receiver")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Receiver ID.';
                    }
                    field("Receiver Name"; "Receiver Name")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Receiver Name.';
                    }
                    field("ID Sender"; "ID Sender")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Sender ID.';
                    }
                }
            }
            part(Control1000000042; "BET FN IN ORDRSP Arch Subpage")
            {
                ApplicationArea = All;
                Editable = false;
                SubPageLink = "Document No." = FIELD("No."),
                              "Version No." = FIELD("Version No.");
            }
            group("Internal Fields")
            {
                Caption = 'Internal Fields';
                field("EDI Partner Code"; "EDI Partner Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EDI Partner Code.';
                    Editable = false;
                }
                field("EDI Partner Description"; "EDI Partner Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EDI Partner Description.';
                }
                field("GLN Participant Name"; "GLN Participant Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Participant Name.';
                }
                field("GLN Vendor (internal)"; "GLN Vendor (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Vendor (internal).';
                }
                field("Buy-from Vendor No."; "Buy-from Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Buy-from Vendor No.';
                }
                field("Pay-to Vendor No."; "Pay-to Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Pay-to Vendor No.';
                }
                field("Currency Code (internal)"; "Currency Code (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code (internal).';
                }
                field("Currency Factor (internal)"; "Currency Factor (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Factor (internal).';
                }
                field("Order Response No. (internal)"; "Order Response No. (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Response No. (internal).';
                }
                field("Order Response Date (internal)"; "Order Response Date (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Response Date (internal).';
                }
                field("Vendor Order No. (internal)"; "Vendor Order No. (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Order No. (internal).';
                }
                field("Customer Order No. (internal)"; "Customer Order No. (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Customer Order No. (internal).';
                }
            }
            group(Processing)
            {
                Caption = 'Processing';
                field("Create Purch. Order"; "Create Purch. Order")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a purchase order should be created.';
                }
            }
            group("Datei Informationen")
            {
                Caption = 'Datei Informationen';
                Editable = false;
                field("File Name"; "File Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the File Name.';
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
                field("Event No."; "Event No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Event No.';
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
                ApplicationArea = All;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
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
                Caption = 'Open Document';
                Tooltip = 'Open Document';
                Image = OpenJournal;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                var
                    PurchaseHeader_LT: Record "Purchase Header";
                    FashionPurchaseOrder_LP: Page "Purchase Order";
                begin
                    // BEDAV OL CZ 14.11.14
                    PurchaseHeader_LT.Reset();
                    PurchaseHeader_LT.SetRange("BET FN Source Type", Database::"BET FN IN ORDRSP Header");
                    PurchaseHeader_LT.SetRange("BET FN Source Subtype", 0);
                    PurchaseHeader_LT.SetRange("BET FN Source No", "No.");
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

