/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407777 "BET FN IN SLSRPT Archive"
{

    Caption = 'IN SLSRPT Archive';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Document;
    SourceTable = "BET FN IN SLSRPT Header Arch";
    UsageCategory = None;
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata "BET FN IN SLSRPT Header Arch" = r;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                Editable = false;
                group(Control5079200)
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
                group(Control5079201)
                {
                    ShowCaption = false;
                    field("Manual Archived"; Rec."Manual Archived")
                    {
                    }
                    field("Is Duplicate"; Rec."Is Duplicate")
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
                }
                group(Control5079202)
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
                group(Control5079203)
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
            part(Control71513; "BET FN IN SLSRPT Archive Subp")
            {
                SubPageLink = "Document No." = field("No."),
                              "Version No." = field("Version No.");
            }
            group(Kopfdaten)
            {
                Caption = 'Kopfdaten';
                field("Record Key 2"; Rec."Record Key 2")
                {
                }
                field("Salesreport No."; Rec."Salesreport No.")
                {
                }
                field("Document Date"; Rec."Document Date")
                {
                }
                field("Sales Period Beginning"; Rec."Sales Period Beginning")
                {
                }
                field("Sales Period End"; Rec."Sales Period End")
                {
                }
                field("GLN Sender/Seller"; Rec."GLN Sender/Seller")
                {
                }
                field("GLN Receiver/Supplier"; Rec."GLN Receiver/Supplier")
                {
                    Visible = false;
                }
                field("Currency Code"; Rec."Currency Code")
                {
                }
                field("Purchasing Department"; Rec."Purchasing Department")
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
                field("Sales Period Beginning (int.)"; Rec."Sales Period Beginning (int.)")
                {
                }
                field("Sales Period End (internal)"; Rec."Sales Period End (internal)")
                {
                }
                field("Bill-to Customer No."; Rec."Bill-to Customer No.")
                {
                }
                field("Currency Code (internal)"; Rec."Currency Code (internal)")
                {
                }
                field("New Posting Date"; Rec."New Posting Date")
                {
                }
            }
            group(Processing)
            {
                Caption = 'Processing';
                field("SLSRPT Proccesing Type"; Rec."SLSRPT Proccesing Type")
                {
                }
                field("Create Inv. per Sell-to Cust."; Rec."Create Inv. per Sell-to Cust.")
                {
                }
                field("SLSRPT Invoice Posting Date"; Rec."SLSRPT Invoice Posting Date")
                {
                }
                field("Return Order Mandatory"; Rec."Return Order Mandatory")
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
                RunPageLink = "BET FN Source Type" = const(5079460),
                              "BET FN Source No" = field("No.");
            }
            action("Posted Shipments")
            {
                Caption = 'Posted Shipments';
                ToolTip = 'Posted Shipments';
                Image = SalesShipment;
                RunObject = page "Posted Sales Shipments";
                RunPageLink = "BET FN Source Type" = const(5079460),
                              "BET FN Source No" = field("No.");
            }
            action("Posted Sales Invoice")
            {
                Caption = 'Posted Sales Invoice';
                ToolTip = 'Posted Sales Invoice';
                Image = Invoice;
                RunObject = page "Posted Sales Invoices";
                RunPageLink = "BET FN Source Type" = const(5079460),
                              "BET FN Source No" = field("No.");
            }
            action("Posted Return Receipts")
            {
                Caption = 'Posted Return Receipts';
                ToolTip = 'Posted Return Receipts';
                Image = ReturnReceipt;
                RunObject = page "Posted Return Receipts";
                RunPageLink = "BET FN Source Type" = const(5079460),
                              "BET FN Source No" = field("No.");
            }
            action("Posted Credit Memos")
            {
                Caption = 'Posted Credit Memos';
                ToolTip = 'Posted Credit Memos';
                Image = CreditMemo;
                RunObject = page "Posted Sales Credit Memos";
                RunPageLink = "BET FN Source Type" = const(5079460),
                              "BET FN Source No" = field("No.");
            }
            action("IN SLSRPT Statistic Entries")
            {
                Caption = 'IN SLSRPT Statistic Entries';
                ToolTip = 'IN SLSRPT Statistic Entries';
                Image = Statistics;
                RunObject = page "BET FN IN SLSRPT Stat Ent List";
                RunPageLink = "IN SLSRPT Document No." = field("No.");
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

            action("Set Duplicate")
            {
                Caption = 'Set Duplicate';
                ToolTip = 'Mark the selected document as duplicate. This is needed because another version of the SLSRPT cannot be processed because it has the same "Salesrport No.".';
                Image = CheckDuplicates;

                trigger OnAction()
                var
                    BETFNINSLSRPTHeaderArch: Record "BET FN IN SLSRPT Header Arch";
                    BETFNINSLSRPTMgt: Codeunit "BET FN IN SLSRPT Mgt";
                begin
                    CurrPage.SetSelectionFilter(BETFNINSLSRPTHeaderArch);
                    BETFNINSLSRPTMgt.SetDuplicate(BETFNINSLSRPTHeaderArch, true);
                end;
            }
            action("Reset Duplicate")
            {
                Caption = 'Reset Duplicate';
                ToolTip = 'Reset "Is Duplicate" on selected document. Unprocessed SLSRPT checks with the same "Salesreport No." will now run into an error (default).';
                Image = CheckDuplicates;

                trigger OnAction()
                var
                    BETFNINSLSRPTHeaderArch: Record "BET FN IN SLSRPT Header Arch";
                    BETFNINSLSRPTMgt: Codeunit "BET FN IN SLSRPT Mgt";
                begin
                    CurrPage.SetSelectionFilter(BETFNINSLSRPTHeaderArch);
                    BETFNINSLSRPTMgt.SetDuplicate(BETFNINSLSRPTHeaderArch, false);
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
                actionref("IN SLSRPT Statistic Entries_Promoted"; "IN SLSRPT Statistic Entries")
                {
                }
            }
        }
    }
}