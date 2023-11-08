/// <summary>
/// [store-manager]
/// Modules: 
/// </summary>
page 5407575 "BET FN Mobile Transfer Orders"
{
    ApplicationArea = All;
    Caption = 'Transfer Orders';
    CardPageID = "BET FN Mobile Transfer Order";
    Editable = false;
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Transfer Header";
    SourceTableView = sorting("No.");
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
                    ToolTip = 'Specifies the number of the involved entry or record, according to the specified number series.';
                }
                field("Transfer-from Code"; Rec."Transfer-from Code")
                {
                    ToolTip = 'Specifies the code of the location that items are transferred from.';
                }
                field("Transfer-to Code"; Rec."Transfer-to Code")
                {
                    ToolTip = 'Specifies the code of the location that the items are transferred to.';
                }
                field(Status; Rec.Status)
                {
                    ToolTip = 'Specifies whether the transfer order is open or has been released for warehouse handling.';
                }
                field("BET FN Quantity"; Rec."BET FN Quantity")
                {
                    ToolTip = 'Specifies the total quantity of the item.';
                }
                field("BET FN Quantity Received"; Rec."BET FN Quantity Received")
                {
                    ToolTip = 'Specifies the quantity of the items that are already received.';
                }
                field("BET FN Quantity Shipped"; Rec."BET FN Quantity Shipped")
                {
                    ToolTip = 'Specifies the quantity of the items that are already shipped.';
                }
                field("BET FN Outstanding Quantity"; Rec."BET FN Outstanding Quantity")
                {
                    ToolTip = 'Specifies the quantity of the items that remains to be shipped.';
                }
                field("Shipment Date"; Rec."Shipment Date")
                {
                    ToolTip = 'Specifies when items on the document are shipped or were shipped. A shipment date is usually calculated from a requested delivery date plus lead time.';
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            #region [scancheck]
            group("Scan")
            {
                Caption = 'Scan';
                Image = BarCode;
                action("BET FN Scan Document")
                {
                    ApplicationArea = All;
                    Caption = 'Scan';
                    ToolTip = 'Creates a new scan document.';
                    Image = BarCode;
                    Gesture = RightSwipe;

                    trigger OnAction()
                    var
                        BETFNScanCheckMgt: Codeunit "BET FN Scan Check Mgt";
                    begin
                        BETFNScanCheckMgt.CreateScanDocument(Rec, true);
                    end;
                }
                action("BET FN Delete Scan Document")
                {
                    ApplicationArea = All;
                    Caption = 'Delete Scan Document';
                    ToolTip = 'Deletes the current scan document. This is necessary if you want to post the document without the scan document!';
                    Image = Delete;

                    trigger OnAction()
                    var
                        BETFNScanCheckMgt: Codeunit "BET FN Scan Check Mgt";
                    begin
                        BETFNScanCheckMgt.DeleteScanCheck(Database::"Transfer Header", 0, Rec."No.", true);
                    end;
                }
                #endregion [scancheck]
            }
        }
        area(Promoted)
        {
            group("BET FN Scanning_Promoted")
            {
                Caption = 'Scanning';
                Image = BarCode;
                ShowAs = SplitButton;

                actionref("BET FN Scan Document_Promoted"; "BET FN Scan Document")
                {
                }
                actionref("BET FN Delete Scan Document_Promoted"; "BET FN Delete Scan Document")
                {
                }
            }
        }
    }
}

