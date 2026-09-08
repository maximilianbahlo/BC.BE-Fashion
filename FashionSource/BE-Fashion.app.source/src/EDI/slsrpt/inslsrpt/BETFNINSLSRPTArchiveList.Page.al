/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407779 "BET FN IN SLSRPT Archive List"
{
    AccessByPermission = tabledata "BET FN EDI Setup" = r;
    ApplicationArea = All;
    Caption = 'IN SLSRPT Archives';
    CardPageId = "BET FN IN SLSRPT Archive";
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN IN SLSRPT Header Arch";
    UsageCategory = History;
    Extensible = true;
    Permissions = tabledata "BET FN IN SLSRPT Header Arch" = r,
        tabledata "Sales Cr.Memo Header" = r,
        tabledata "Sales Invoice Header" = r;

    layout
    {
        area(Content)
        {
            repeater(Control71535)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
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
                field("Document Type"; Rec."Document Type")
                {
                    Visible = false;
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
                field("Record Key"; Rec."Record Key")
                {
                }
                field("Message Name"; Rec."Message Name")
                {
                }
                field("Message Version"; Rec."Message Version")
                {
                }
                field("Message Release"; Rec."Message Release")
                {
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
        area(Processing)
        {
            action("Open Document")
            {
                Caption = 'Open Sales Invoice Documents';
                ToolTip = 'Open Sales Invoice Documents';
                Image = OpenJournal;

                trigger OnAction()
                var
                    SalesInvoiceHeader_LT: Record "Sales Invoice Header";
                    PageManagement: Codeunit "Page Management";
                    NoDocExistsMsg: Label 'No Documents Existing.';
                begin
                    SalesInvoiceHeader_LT.Reset();
                    SalesInvoiceHeader_LT.SetRange("BET FN Source Type", Database::"BET FN IN SLSRPT Header");
                    SalesInvoiceHeader_LT.SetRange("BET FN Source No", Rec."No.");
                    SalesInvoiceHeader_LT.SetRange("BET FN Source Subtype", 0);

                    //Statt:
                    // SalesInvoiceHeader_LT.SetRange("Created from IN SLSRPT",true);
                    // SalesInvoiceHeader_LT.SetRange("IN SLSRPT No.","No.");

                    if SalesInvoiceHeader_LT.FindSet() then
                        Page.Run(PageManagement.GetDefaultLookupPageIDByVar(SalesInvoiceHeader_LT), SalesInvoiceHeader_LT)
                    else
                        Message(NoDocExistsMsg);
                end;
            }
            action("Open Document 2")
            {
                Caption = 'Open Sales Cr.Memo Documents';
                ToolTip = 'Open Sales Cr.Memo Documents';
                Image = OpenWorksheet;

                trigger OnAction()
                var
                    SalesCrMemoHeader_LT: Record "Sales Cr.Memo Header";
                    PageManagement: Codeunit "Page Management";
                    NoDocExistsMsg: Label 'No Documents Existing.';
                begin
                    SalesCrMemoHeader_LT.Reset();
                    SalesCrMemoHeader_LT.SetRange("BET FN Source Type", Database::"BET FN IN SLSRPT Header");
                    SalesCrMemoHeader_LT.SetRange("BET FN Source No", Rec."No.");
                    SalesCrMemoHeader_LT.SetRange("BET FN Source Subtype", 0);

                    //statt:
                    // SalesCrMemoHeader_LT.SetRange("Created from IN SLSRPT",true);
                    // SalesCrMemoHeader_LT.SetRange("IN SLSRPT No.","No.");

                    if SalesCrMemoHeader_LT.FindSet() then
                        Page.Run(PageManagement.GetDefaultLookupPageIDByVar(SalesCrMemoHeader_LT), SalesCrMemoHeader_LT)
                    else
                        Message(NoDocExistsMsg);
                end;
            }
            action("Set Duplicate (Selection)")
            {
                Caption = 'Set Duplicate (Selection)';
                ToolTip = 'Mark the selected documents as duplicate. This is needed because another version of the SLSRPT cannot be processed because it has the same "Salesrport No.".';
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
            action("Reset Duplicate (Selection)")
            {
                Caption = 'Reset Duplicate (Selection)';
                ToolTip = 'Reset "Is Duplicate" on selected documents. Unprocessed SLSRPT checks with the same "Salesreport No." will run into an error (default).';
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

                actionref("Open Document_Promoted"; "Open Document")
                {
                }
                actionref("Open Document 2_Promoted"; "Open Document 2")
                {
                }
            }
        }
    }
}