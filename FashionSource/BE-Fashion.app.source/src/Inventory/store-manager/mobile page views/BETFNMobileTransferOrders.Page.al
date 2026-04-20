/// <summary>
/// [store-manager]
/// Modules: 
/// </summary>
page 5407575 "BET FN Mobile Transfer Orders"
{
    ApplicationArea = All;
    Caption = 'Transfer Orders';
    CardPageId = "BET FN Mobile Transfer Order";
    Editable = false;
    InsertAllowed = false;
    DeleteAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Transfer Header";
    SourceTableView = sorting("No.");
    UsageCategory = None;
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
                field("Transfer-from Code"; Rec."Transfer-from Code")
                {
                }
                field("Transfer-to Code"; Rec."Transfer-to Code")
                {
                }
                field(Status; Rec.Status)
                {
                }
                field("BET FN Quantity"; Rec."BET FN Quantity")
                {
                }
                field("BET FN Quantity Received"; Rec."BET FN Quantity Received")
                {
                }
                field("BET FN Quantity Shipped"; Rec."BET FN Quantity Shipped")
                {
                }
                field("BET FN Outstanding Quantity"; Rec."BET FN Outstanding Quantity")
                {
                }
                field("Shipment Date"; Rec."Shipment Date")
                {
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            #region [scancheck]
            group(Scan)
            {
                Caption = 'Scan';
                Image = BarCode;
                action("BET FN Scan Document")
                {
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

