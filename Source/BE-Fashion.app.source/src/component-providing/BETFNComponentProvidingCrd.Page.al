/// <summary>
/// [component-providing]
/// Modules: 
/// </summary>
page 5407834 "BET FN Component Providing Crd"
{
    // beterna MTH 25.07.18 KBS

    Caption = 'Component Providing Card';
    PageType = Card;
    SourceTable = "BET FN Component Providing Hdr";
    UsageCategory = None;

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                Editable = not Rec."Providing Registered";
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';

                    trigger OnAssistEdit()
                    begin
                        Rec.AssistEdit();
                    end;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No.';
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Name.';
                }
                field("Vendor Component Location Code"; Rec."Vendor Component Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Component Location Code.';
                    Editable = false;
                }
                group(Control5079206)
                {
                    ShowCaption = false;
                    field("Shipment Date"; Rec."Shipment Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Shipment Date.';
                    }
                    field("Initial Shipment Date"; Rec."Initial Shipment Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Initial Shipment Date.';
                        Editable = false;
                    }
                }
                field("Providing Registered"; Rec."Providing Registered")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the providing is registered.';
                    Editable = false;
                }
            }
            part(Control5079214; "BET FN Component Prov Subp")
            {
                ApplicationArea = All;
                Editable = not Rec."Providing Registered";
                SubPageLink = "Document No." = FIELD("No.");
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("Function")
            {
                Caption = 'F&unktion';
                action(GetLines)
                {
                    ApplicationArea = All;
                    Caption = 'Get components';
                    Tooltip = 'Get components';
                    Ellipsis = true;
                    Image = GetLines;

                    trigger OnAction()
                    begin
                        Clear(ComponentProvidingMgt_GC);
                        ComponentProvidingMgt_GC.CreateComponentProvidingLinesFromPurchaseOrder(Rec);
                    end;
                }
                action(UpdateInventory)
                {
                    ApplicationArea = All;
                    Caption = 'Update Inventory';
                    Tooltip = 'Update Inventory';
                    Image = Recalculate;

                    trigger OnAction()
                    begin
                        Clear(ComponentProvidingMgt_GC);
                        ComponentProvidingMgt_GC.UpdateInventory(Rec, true, true);
                    end;
                }
                action(CreateTransferShipment)
                {
                    ApplicationArea = All;
                    Caption = 'Register';
                    Tooltip = 'Register';
                    Image = PostedShipment;

                    trigger OnAction()
                    begin
                        Clear(ComponentProvidingMgt_GC);
                        ComponentProvidingMgt_GC.CallRegisterComponentProviding(Rec, true);
                    end;
                }
                action(CancelRegistration)
                {
                    ApplicationArea = All;
                    Caption = 'Cancel registration';
                    Tooltip = 'Cancel registration';
                    Image = ReopenCancelled;

                    trigger OnAction()
                    var
                        RegisterComponentProviding_LC: Codeunit "BET FN Register Component Prov";
                    begin
                        Clear(RegisterComponentProviding_LC);
                        RegisterComponentProviding_LC.UndoRegistration(Rec, true);
                    end;
                }
            }
        }
        area(navigation)
        {
            action(PurchOrders)
            {
                ApplicationArea = All;
                Caption = 'Purchase Orders';
                Tooltip = 'Purchase Orders';
                Image = OrderList;

                trigger OnAction()
                begin
                    Clear(ComponentProvidingMgt_GC);
                    ComponentProvidingMgt_GC.GetPurchaseOrders(Rec);
                end;
            }
            action(TransferOrder)
            {
                ApplicationArea = All;
                Caption = 'Transfer Orders';
                Tooltip = 'Transfer Orders';
                Image = TransferOrder;
                RunObject = Page "Transfer Orders";
                RunPageLink = "BET FN Source Type" = CONST(5407832),
                              "BET FN Source No" = FIELD("No.");
            }
            action("S&hipments")
            {
                ApplicationArea = Location;
                Caption = 'S&hipments';
                Image = Shipment;
                RunObject = Page "Posted Transfer Shipments";
                RunPageLink = "BET FN Source Type" = CONST(5407832),
                              "BET FN Source No" = FIELD("No.");
                ToolTip = 'View related posted transfer shipments.';
            }
            action("Re&ceipts")
            {
                ApplicationArea = Location;
                Caption = 'Re&ceipts';
                Image = PostedReceipts;
                RunObject = Page "Posted Transfer Receipts";
                RunPageLink = "BET FN Source Type" = CONST(5407832),
                              "BET FN Source No" = FIELD("No.");
                ToolTip = 'View related posted transfer receipts.';
            }
            action(SalesInv)
            {
                ApplicationArea = All;
                Caption = 'Posted Sales Invoices';
                Tooltip = 'Open the list of posted sales credit memos.';
                Image = ItemInvoice;
                RunObject = Page "Posted Sales Invoices";
                RunPageLink = "BET FN Component Prov Doc No" = FIELD("No.");
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(GetLines_Promoted; GetLines)
                {
                }
                actionref(UpdateInventory_Promoted; UpdateInventory)
                {
                }
                actionref(CreateTransferShipment_Promoted; CreateTransferShipment)
                {
                }
            }
        }
    }

    var
        ComponentProvidingMgt_GC: Codeunit "BET FN Component Providing Mgt";
}

