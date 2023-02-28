page 5407557 "BET FN Store Mgr. Whse. Rcpts."
{
    Caption = 'BET FN Store Mgr. Whse. Rcpts.';
    DataCaptionFields = "No.";
    Editable = false;
    PageType = List;
    SourceTable = "Warehouse Receipt Header";

    layout
    {
        area(content)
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
        area(factboxes)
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

        area(navigation)
        {
            action("BET FN Scan Document")
            {
                ApplicationArea = All;
                Caption = 'Scan Document';
                ToolTip = 'Specifies the Scan Document.';
                Promoted = true;
                PromotedIsBig = true;
                PromotedOnly = true;
                Image = Check;

                trigger OnAction()
                var
                    ScanCheckMgt_LC: Codeunit "BET FN Scan Check Mgt";
                begin
                    // [licensing]
                    CheckLicence();

                    ScanCheckMgt_LC.CreateScanDocument(Rec, true);
                end;
            }

            group("&Receipt")
            {
                Caption = '&Receipt';
                Image = Receipt;
                action("Co&mments")
                {
                    ApplicationArea = Warehouse;
                    Caption = 'Co&mments';
                    Image = ViewComments;
                    RunObject = Page "Warehouse Comment Sheet";
                    RunPageLink = "Table Name" = CONST("Whse. Receipt"),
                                  Type = CONST(" "),
                                  "No." = FIELD("No.");
                    ToolTip = 'View or add comments for the record.';
                }
                action("Posted &Whse. Receipts")
                {
                    ApplicationArea = Warehouse;
                    Caption = 'Posted &Whse. Receipts';
                    Image = PostedReceipts;
                    RunObject = Page "Posted Whse. Receipt List";
                    RunPageLink = "Whse. Receipt No." = FIELD("No.");
                    RunPageView = SORTING("Whse. Receipt No.");
                    ToolTip = 'View the quantity that has been posted as received.';
                }
            }
        }
    }
    local procedure CheckLicence(): Boolean;
    var
        BETFNLicenseCheckMgt: Codeunit "BET FN License Check Mgt";
    begin
        // [licensing]
        BETFNLicenseCheckMgt.CheckLicense();
    end;
}