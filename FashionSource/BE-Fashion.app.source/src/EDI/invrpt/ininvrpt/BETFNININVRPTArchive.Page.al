/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407780 "BET FN IN INVRPT Archive"
{

    Caption = 'IN INVRPT Archive';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    SourceTable = "BET FN IN INVRPT Header Arch";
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
                group(Control5079200)
                {
                    ShowCaption = false;
                    field("No."; Rec."No.")
                    {
                    }
                    field("Version No."; Rec."Version No.")
                    {
                    }
                    field(Description; Rec.Description)
                    {
                    }
                    field("Has Error"; Rec."Has Error")
                    {
                        Editable = false;
                    }
                    field("Error Text"; Rec."Error Text")
                    {
                    }
                }
                group(Control5079203)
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
                group(Control5079201)
                {
                    ShowCaption = false;
                    field("Document created"; Rec."Document created")
                    {
                        Editable = false;
                    }
                    field("Document Creation Date"; Rec."Document Creation Date")
                    {
                        Editable = false;
                    }
                    field("Document Creation Time"; Rec."Document Creation Time")
                    {
                        Editable = false;
                    }
                }
                group(Control5079202)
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
                    }
                    field("Message Release"; Rec."Message Release")
                    {
                        Editable = false;
                    }
                    field("ID Receiver"; Rec."ID Receiver")
                    {
                    }
                    field("ID Sender"; Rec."ID Sender")
                    {
                    }
                }
            }
            part(Control71525; "BET FN IN INVRPT Archive Subp")
            {
                SubPageLink = "Document No." = field("No."),
                              "Version No." = field("Version No.");
            }
            group("Header Data")
            {
                Caption = 'Header Data';
                field("Record Key 2"; Rec."Record Key 2")
                {
                    Editable = false;
                }
                field("Inventory Report No."; Rec."Inventory Report No.")
                {
                }
                field("Document Date"; Rec."Document Date")
                {
                }
                field("Inventory Report Date"; Rec."Inventory Report Date")
                {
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
                    Visible = false;
                }
                field("GLN Reporter"; Rec."GLN Reporter")
                {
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
            group("Internal Fields")
            {
                Caption = 'Internal Fields';
                field("EDI Partner Code"; Rec."EDI Partner Code")
                {
                }
                field("Document Date (internal)"; Rec."Document Date (internal)")
                {
                }
                field("Inventory Report Date (int.)"; Rec."Inventory Report Date (int.)")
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
                field("New Posting Date"; Rec."New Posting Date")
                {
                }
            }
            group(Processing)
            {
                Caption = 'Processing';
                field("Process Inventory"; Rec."Process Inventory")
                {
                }
                field("Transit Location Code Branch"; Rec."Transit Location Code Branch")
                {
                }
                field("Transit Location Code Central"; Rec."Transit Location Code Central")
                {
                }
                field("Multiple INVRPTs allowed"; Rec."Multiple INVRPTs allowed")
                {
                }
                field("Allow Lines without Phys. Inv"; Rec."Allow Lines without Phys. Inv")
                {
                }
                field("Process Transfer"; Rec."Process Transfer")
                {
                }
                field("Process Transit Transfer"; Rec."Process Transit Transfer")
                {
                }
                field("Process Inventory Correction"; Rec."Process Inventory Correction")
                {
                }
                field("Process Returned Quantity"; Rec."Process Returned Quantity")
                {
                }
                field("Process Inventory Withdraw"; Rec."Process Inventory Withdraw")
                {
                }
                field("Post INVRPT Correction as Sale"; Rec."Post INVRPT Correction as Sale")
                {
                }
                field("Post INVRPT Returned Qty Imm."; Rec."Post INVRPT Returned Qty Imm.")
                {
                }
                field("Post INVRPT Inventory Imm."; Rec."Post INVRPT Inventory Imm.")
                {
                }
                field("Return Order Mandatory"; Rec."Return Order Mandatory")
                {
                }
                field("Return Order for Invt. Withdr."; Rec."Return Order for Invt. Withdr.")
                {
                }
            }
            group("File Information")
            {
                Caption = 'File Information';
                Editable = false;
                field("File Name"; Rec."File Name")
                {
                    Editable = false;
                    Importance = Additional;
                }

                field("File Name (Archive)"; Rec."File Name (Archive)")
                {
                    Editable = false;
                }
                field("Import Date"; Rec."Import Date")
                {
                    Editable = false;
                }
                field("Import Time"; Rec."Import Time")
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
        area(Navigation)
        {
            action("Sales Orders / Return Orders")
            {
                Caption = 'Sales Orders / Return Orders';
                ToolTip = 'Sales Orders / Return Orders';
                Image = "Order";
                RunObject = page "Sales List";
                RunPageLink = "BET FN Source Type" = const(5079465),
                              "BET FN Source No" = field("No.");
            }
            action("Posted Shipments")
            {
                Caption = 'Posted Shipments';
                ToolTip = 'Posted Shipments';
                Image = SalesShipment;
                RunObject = page "Posted Sales Shipments";
                RunPageLink = "BET FN Source Type" = const(5079465),
                              "BET FN Source No" = field("No.");
            }
            action("Posted Sales Invoice")
            {
                Caption = 'Posted Sales Invoice';
                ToolTip = 'Posted Sales Invoice';
                Image = Invoice;
                RunObject = page "Posted Sales Invoices";
                RunPageLink = "BET FN Source Type" = const(5079465),
                              "BET FN Source No" = field("No.");
            }
            action("Posted Return Receipts")
            {
                Caption = 'Posted Return Receipts';
                ToolTip = 'Posted Return Receipts';
                Image = ReturnReceipt;
                RunObject = page "Posted Return Receipts";
                RunPageLink = "BET FN Source Type" = const(5079465),
                              "BET FN Source No" = field("No.");
            }
            action("Posted Credit Memos")
            {
                Caption = 'Posted Credit Memos';
                ToolTip = 'Posted Credit Memos';
                Image = CreditMemo;
                RunObject = page "Posted Sales Credit Memos";
                RunPageLink = "BET FN Source Type" = const(5079465),
                              "BET FN Source No" = field("No.");
            }
            action("Phys. Inventory Orders")
            {
                Caption = 'Phys. Inventory Orders';
                ToolTip = 'Phys. Inventory Orders';
                Image = PhysicalInventory;
                RunObject = page "Physical Inventory Orders";
                RunPageLink = "BET FN Source Type" = const(5079465),
                              "BET FN Source No" = field("No.");
            }
            action("Posted Phys. Inventory Orders")
            {
                Caption = 'Posted Phys. Inventory Orders';
                ToolTip = 'Posted Phys. Inventory Orders';
                Image = PhysicalInventoryLedger;
                RunObject = page "Posted Phys. Invt. Order List";
                RunPageLink = "BET FN Source Type" = const(5079465),
                              "BET FN Source No" = field("No.");
            }
            action("&Navigate")
            {
                Caption = 'Navigate';
                ToolTip = 'Navigate';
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