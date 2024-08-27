/// <summary>
/// [store-manager]
/// Modules: 
/// </summary>
page 5407557 "BET FN Mobile Whse Receipts"
{
    Caption = 'Warehouse Receipts';
    DataCaptionFields = "No.";
    Editable = false;
    PageType = List;
    SourceTable = "Warehouse Receipt Header";
    CardPageId = "Warehouse Receipt";
    ApplicationArea = All;
    UsageCategory = None;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("No."; Rec."No.")
                {
                    ApplicationArea = Warehouse;
                    ToolTip = 'Specifies the number of the involved entry or record, according to the specified number series.';
                }
                field("Expected Receipt Date"; Rec."BET FN Expected Receipt Date")
                {
                    ApplicationArea = Location;
                    ToolTip = 'Specifies the expected receipt date.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = Location;
                    ToolTip = 'Specifies the code of the location in which the items are being received.';
                }
                field("Vendor No"; Rec."BET FN Vendor No")
                {
                    ApplicationArea = Location;
                    ToolTip = 'Specifies the vendor of warehouse receipt.';
                }
                field("Total Quantity"; Rec."BET FN Total Quantity")
                {
                    ApplicationArea = Location;
                    ToolTip = 'Specifies the quantity of warehouse receipt.';
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1900383207; Links)
            {
                ApplicationArea = RecordLinks;
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                ApplicationArea = Notes;
                Visible = true;
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("BET FN Scan Document")
            {
                Caption = 'Scan';
                ToolTip = 'Creates a new scan document.';
                Image = BarCode;
                Gesture = RightSwipe;

                trigger OnAction()
                var
                    ScanCheckMgt_LC: Codeunit "BET FN Scan Check Mgt";
                begin
                    ScanCheckMgt_LC.CreateScanDocument(Rec, true);
                end;
            }
            action("BET FN Delete Scan Document")
            {
                Caption = 'Delete Scan Document';
                ToolTip = 'Deletes the current scan document. This is necessary if you want to post the document without the scan document!';
                Image = Delete;

                trigger OnAction()
                var
                    BETFNScanCheckMgt: Codeunit "BET FN Scan Check Mgt";
                begin
                    BETFNScanCheckMgt.DeleteScanCheck(Database::"Warehouse Receipt Header", 0, Rec."No.", true);
                end;
            }
        }
        area(Navigation)
        {
            group("&Receipt")
            {
                Caption = 'Receipt';
                Image = Receipt;
                action("Co&mments")
                {
                    ApplicationArea = Warehouse;
                    Caption = 'Comments';
                    Image = ViewComments;
                    RunObject = page "Warehouse Comment Sheet";
                    RunPageLink = "Table Name" = const("Whse. Receipt"),
                                  Type = const(" "),
                                  "No." = field("No.");
                    ToolTip = 'View or add comments for the record.';
                }
                action("Posted &Whse. Receipts")
                {
                    ApplicationArea = Warehouse;
                    Caption = 'Posted Whse. Receipts';
                    Image = PostedReceipts;
                    RunObject = page "Posted Whse. Receipt List";
                    RunPageLink = "Whse. Receipt No." = field("No.");
                    RunPageView = sorting("Whse. Receipt No.");
                    ToolTip = 'View the quantity that has been posted as received.';
                }
            }
            action("Scan Documents")
            {
                Caption = 'Scan Documents';
                ToolTip = 'Scan Documents.';
                Image = ShowList;
                RunObject = page "BET FN Scan Check List";
                RunPageLink = "Source No." = field("No.");
                RunPageView = sorting("Source No.", "Source Type", "Source Subtype", "Source Batch Name");
            }
        }
        area(Promoted)
        {
            group(Navigate)
            {
                Caption = 'Navigate';
                actionref("Scan Checks_Promoted"; "Scan Documents")
                {
                }
            }
            group(Process)
            {
                Caption = 'Process';
                actionref("Scan Document_Promoted"; "BET FN Scan Document")
                {
                    Visible = false;
                }
            }
            group(Scanning)
            {
                Caption = 'Scanning';
                Image = BarCode;
                ShowAs = SplitButton;
                actionref("Scan Document_Promoted2"; "BET FN Scan Document")
                {
                }
                actionref("BET FN Delete Scan Document_Promoted"; "BET FN Delete Scan Document")
                {
                }
            }
        }
    }
    views
    {
        view("Whse. Rcpts. All")
        {
            Caption = 'Receipts - All';
            Filters = where("Location Code" = field("BET FN Location Filter"));
            SharedLayout = true;
        }
        view("Whse. Rcpt. from Purch. Orders")
        {
            Caption = 'Receipts - Purchase Orders';
            Filters = where("Location Code" = field("BET FN Location Filter"), "BET FN Source Type" = const(Database::"Purchase Line"));
            SharedLayout = true;
        }
        view("Whse. Rcpt. from Trans. Orders")
        {
            Caption = 'Receipts - Transfer Orders';
            Filters = where("Location Code" = field("BET FN Location Filter"), "BET FN Source Type" = const(Database::"Transfer Line"));
            SharedLayout = true;
        }
        view("Whse. Rcpt. from Item Requests")
        {
            Caption = 'Receipts - Item Requests';
            Filters = where("Location Code" = field("BET FN Location Filter"), "BET FN Source Type" = const(Database::"Transfer Line"), "BET FN TO Source Type2" = const("Item Request"));
            SharedLayout = true;
        }
    }
    var
        BETFNMobileStoremanagerMgt: Codeunit "BET FN Mobile Storemanager Mgt";

    trigger OnAfterGetRecord()
    begin
        Rec."BET FN Location Filter" := BETFNMobileStoremanagerMgt.GetStore(false);
        Rec.Modify();
    end;
}