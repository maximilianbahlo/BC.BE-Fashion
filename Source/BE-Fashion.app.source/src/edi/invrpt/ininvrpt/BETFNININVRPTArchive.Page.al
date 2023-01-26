/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407780 "BET FN IN INVRPT Archive"
{
    // BEDAV BL 01.02.2017 : Layout
    // BEDAV BL 02.02.2017 : Navigate Aktionen eingefügt
    // beterna BL 30.07.2018 : Layout

    Caption = 'IN INVRPT Archive';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    SourceTable = "BET FN IN INVRPT Header Arch";
    UsageCategory = None;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                group(Control5079200)
                {
                    ShowCaption = false;
                    field("No."; Rec."No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the No.';
                    }
                    field("Version No."; Rec."Version No.")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Version No.';
                    }
                    field(Description; Rec.Description)
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Description.';
                    }
                    field("Has Error"; Rec."Has Error")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if the document has an error.';
                        Editable = false;
                    }
                    field("Error Text"; Rec."Error Text")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Error Text.';
                    }
                }
                group(Control5079203)
                {
                    ShowCaption = false;
                    field("Manual Archived"; Rec."Manual Archived")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if the document was manually archived.';
                    }
                    field("Time Archived"; Rec."Time Archived")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Archive Time.';
                    }
                    field("Date Archived"; Rec."Date Archived")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Archive Date.';
                    }
                    field("Archived By"; Rec."Archived By")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the user that has archived the document.';
                    }
                }
                group(Control5079201)
                {
                    ShowCaption = false;
                    field("Document created"; Rec."Document created")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies if the Document has been created.';
                        Editable = false;
                    }
                    field("Document Creation Date"; Rec."Document Creation Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Document Creation Date.';
                        Editable = false;
                    }
                    field("Document Creation Time"; Rec."Document Creation Time")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Document Creation Time.';
                        Editable = false;
                    }
                }
                group(Control5079202)
                {
                    ShowCaption = false;
                    field("Record Key"; Rec."Record Key")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Record Key.';
                        Editable = false;
                    }
                    field("Message Name"; Rec."Message Name")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Message Name.';
                        Editable = false;
                    }
                    field("Message Version"; Rec."Message Version")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Message Version.';
                        Editable = false;
                    }
                    field("Message Release"; Rec."Message Release")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Message Release.';
                        Editable = false;
                    }
                    field("ID Receiver"; Rec."ID Receiver")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Receiver ID.';
                    }
                    field("ID Sender"; Rec."ID Sender")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Sender ID.';
                    }
                }
            }
            part(Control71525; "BET FN IN INVRPT Archive Subp")
            {
                ApplicationArea = All;
                SubPageLink = "Document No." = FIELD("No."),
                              "Version No." = FIELD("Version No.");
            }
            group("Header Data")
            {
                Caption = 'Header Data';
                field("Record Key 2"; Rec."Record Key 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Record Key 2.';
                    Editable = false;
                }
                field("Inventory Report No."; Rec."Inventory Report No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory Report No.';
                }
                field("Document Date"; Rec."Document Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Date.';
                }
                field("Inventory Report Date"; Rec."Inventory Report Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory Report Date.';
                }
                field("Start Date"; Rec."Start Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Start Date.';
                    Visible = false;
                }
                field("End Date"; Rec."End Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the End Date.';
                    Visible = false;
                }
                field("GLN Seller"; Rec."GLN Seller")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Seller.';
                }
                field("GLN Supplier"; Rec."GLN Supplier")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Supplier.';
                    Visible = false;
                }
                field("GLN Reporter"; Rec."GLN Reporter")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Reporter.';
                }
                field("Purchasing Department"; Rec."Purchasing Department")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchasing Department.';
                    Visible = false;
                }
                field("GLN Location"; Rec."GLN Location")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Location.';
                }
                field("Report Document Type"; Rec."Report Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Report Document Type.';
                }
                field("GLN Sender Location"; Rec."GLN Sender Location")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Sender Location.';
                }
                field("GLN Receiver Location"; Rec."GLN Receiver Location")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the GLN Receiver Location.';
                }
                field("Transfer Date"; Rec."Transfer Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transfer Date.';
                }
                field("Department of Branch Inv. Rep."; Rec."Department of Branch Inv. Rep.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Department of Branch Inv. Rep.';
                    Visible = false;
                }
                field("Department of Receiving Branch"; Rec."Department of Receiving Branch")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Department of Receiving Branch.';
                    Visible = false;
                }
            }
            group("Internal Fields")
            {
                Caption = 'Internal Fields';
                field("EDI Partner Code"; Rec."EDI Partner Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the EDI Partner Code.';
                }
                field("Document Date (internal)"; Rec."Document Date (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document Date (internal).';
                }
                field("Inventory Report Date (int.)"; Rec."Inventory Report Date (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory Report Date (internal).';
                }
                field("Sell-to Customer No."; Rec."Sell-to Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sell-to Customer No.';
                }
                field("Bill-to Customer No."; Rec."Bill-to Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bill-to Customer No.';
                }
                field("Currency Code (internal)"; Rec."Currency Code (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code (internal).';
                }
                field("Location Code (internal)"; Rec."Location Code (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code (internal).';
                }
                field("Transfer-From Loc. Code (int.)"; Rec."Transfer-From Loc. Code (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transfer-From Loc. Code (internal).';
                }
                field("Transfer-To Loc. Code (int.)"; Rec."Transfer-To Loc. Code (int.)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transfer-To Loc. Code (internal).';
                }
                field("Transfer Date (internal)"; Rec."Transfer Date (internal)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transfer Date (internal).';
                }
                field("New Posting Date"; Rec."New Posting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the New Posting Date.';
                }
            }
            group(Processing)
            {
                Caption = 'Processing';
                field("Process Inventory"; Rec."Process Inventory")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Process Inventory.';
                }
                field("Transit Location Code Branch"; Rec."Transit Location Code Branch")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transit Location Code Branch.';
                }
                field("Transit Location Code Central"; Rec."Transit Location Code Central")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Transit Location Code Central.';
                }
                field("Multiple INVRPTs allowed"; Rec."Multiple INVRPTs allowed")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Multiple INVRPTs allowed.';
                }
                field("Allow Lines without Phys. Inv"; Rec."Allow Lines without Phys. Inv")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Allow Lines without Phys. Inv.';
                }
                field("Process Transfer"; Rec."Process Transfer")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Process Transfer.';
                }
                field("Process Transit Transfer"; Rec."Process Transit Transfer")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Process Transit Transfer.';
                }
                field("Process Inventory Correction"; Rec."Process Inventory Correction")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Process Inventory Correction.';
                }
                field("Process Returned Quantity"; Rec."Process Returned Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Process Returned Quantity.';
                }
                field("Process Inventory Withdraw"; Rec."Process Inventory Withdraw")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Process Inventory Withdraw.';
                }
                field("Post INVRPT Correction as Sale"; Rec."Post INVRPT Correction as Sale")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Post INVRPT Correction as Sale.';
                }
                field("Post INVRPT Returned Qty Imm."; Rec."Post INVRPT Returned Qty Imm.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Post INVRPT Returned Qty Imm.';
                }
                field("Post INVRPT Inventory Imm."; Rec."Post INVRPT Inventory Imm.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Post INVRPT Inventory Imm.';
                }
                field("Return Order Mandatory"; Rec."Return Order Mandatory")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a return order is mandatory.';
                }
                field("Return Order for Invt. Withdr."; Rec."Return Order for Invt. Withdr.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Return Order for Invt. Withdr.';
                }
            }
            group("File Information")
            {
                Caption = 'File Information';
                Editable = false;
                field("File Name"; Rec."File Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the File Name.';
                    Editable = false;
                }
                field("Import Date"; Rec."Import Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Import Date.';
                    Editable = false;
                }
                field("Import Time"; Rec."Import Time")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Import Time.';
                    Editable = false;
                }
                field("Event No."; Rec."Event No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Event No.';
                    Editable = false;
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
        area(navigation)
        {
            action("Sales Orders / Return Orders")
            {
                ApplicationArea = All;
                Caption = 'Sales Orders / Return Orders';
                Tooltip = 'Sales Orders / Return Orders';
                Image = "Order";
                RunObject = Page "Sales List";
                RunPageLink = "BET FN Source Type" = CONST(5079465),
                              "BET FN Source No" = FIELD("No.");
            }
            action("Posted Shipments")
            {
                ApplicationArea = All;
                Caption = 'Posted Shipments';
                Tooltip = 'Posted Shipments';
                Image = SalesShipment;
                RunObject = Page "Posted Sales Shipments";
                RunPageLink = "BET FN Source Type" = CONST(5079465),
                              "BET FN Source No" = FIELD("No.");
            }
            action("Posted Sales Invoice")
            {
                ApplicationArea = All;
                Caption = 'Posted Sales Invoice';
                Tooltip = 'Posted Sales Invoice';
                Image = Invoice;
                RunObject = Page "Posted Sales Invoices";
                RunPageLink = "BET FN Source Type" = CONST(5079465),
                              "BET FN Source No" = FIELD("No.");
            }
            action("Posted Return Receipts")
            {
                ApplicationArea = All;
                Caption = 'Posted Return Receipts';
                Tooltip = 'Posted Return Receipts';
                Image = ReturnReceipt;
                RunObject = Page "Posted Return Receipts";
                RunPageLink = "BET FN Source Type" = CONST(5079465),
                              "BET FN Source No" = FIELD("No.");
            }
            action("Posted Credit Memos")
            {
                ApplicationArea = All;
                Caption = 'Posted Credit Memos';
                Tooltip = 'Posted Credit Memos';
                Image = CreditMemo;
                RunObject = Page "Posted Sales Credit Memos";
                RunPageLink = "BET FN Source Type" = CONST(5079465),
                              "BET FN Source No" = FIELD("No.");
            }
            action("Phys. Inventory Orders")
            {
                ApplicationArea = All;
                Caption = 'Phys. Inventory Orders';
                Tooltip = 'Phys. Inventory Orders';
                Image = PhysicalInventory;
                RunObject = Page "Physical Inventory Orders";
                RunPageLink = "BET FN Source Type" = CONST(5079465),
                              "BET FN Source No" = FIELD("No.");
            }
            action("Posted Phys. Inventory Orders")
            {
                ApplicationArea = All;
                Caption = 'Posted Phys. Inventory Orders';
                Tooltip = 'Posted Phys. Inventory Orders';
                Image = PhysicalInventoryLedger;
                RunObject = Page "Posted Phys. Invt. Order List";
                RunPageLink = "BET FN Source Type" = CONST(5079465),
                              "BET FN Source No" = FIELD("No.");
            }
            action("&Navigate")
            {
                ApplicationArea = All;
                Caption = '&Navigate';
                Tooltip = '&Navigate';
                Image = Navigate;

                trigger OnAction()
                begin
                    Navigate();
                end;
            }
        }
        area(Processing)
        {
            action(DownloadFile)
            {
                ApplicationArea = All;
                Caption = 'Download file';
                ToolTip = 'Downloads the file';
                Image = Export;

                trigger OnAction()
                var
                    BETFNEDIMgt: Codeunit "BET FN EDI Mgt";
                begin
                    BETFNEDIMgt.DownloadImportFile(Rec."File Name");
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Sales Orders / Return Orders_Promoted"; "Sales Orders / Return Orders")
                {
                }
                actionref("Posted Shipments_Promoted"; "Posted Shipments")
                {
                }
                actionref("Posted Sales Invoice_Promoted"; "Posted Sales Invoice")
                {
                }
                actionref("Posted Return Receipts_Promoted"; "Posted Return Receipts")
                {
                }
                actionref("Posted Credit Memos_Promoted"; "Posted Credit Memos")
                {
                }
                actionref("Phys. Inventory Orders_Promoted"; "Phys. Inventory Orders")
                {
                }
                actionref("&Navigate_Promoted"; "&Navigate")
                {
                }
            }
        }
    }

    procedure Navigate()
    var
        NavigateForm: Page Navigate;
    begin
        if Rec."New Posting Date" <> 0D then
            NavigateForm.SetDoc(Rec."New Posting Date", Rec."No.")
        else
            NavigateForm.SetDoc(Rec."Inventory Report Date (int.)", Rec."No.");

        NavigateForm.Run();
    end;
}