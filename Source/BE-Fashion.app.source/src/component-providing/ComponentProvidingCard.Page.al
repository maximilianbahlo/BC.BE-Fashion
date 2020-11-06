/// <summary>
/// [component-providing]
/// Modules: 
/// </summary>
page 5407834 "Component Providing Card"
{
    // beterna MTH 25.07.18 KBS

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Component Providing Card';
    PageType = Card;
    SourceTable = "Component Providing Header";

    layout
    {
        area(content)
        {
            group(Allgemein)
            {
                Editable = NOT "Providing Registered";
                field("No."; "No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';

                    trigger OnAssistEdit()
                    begin
                        AssistEdit();
                    end;
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Vendor No."; "Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor No.';
                }
                field("Vendor Name"; "Vendor Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Name.';
                }
                field("Vendor Component Location Code"; "Vendor Component Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Component Location Code.';
                    Editable = false;
                }
                group(Control5079206)
                {
                    ShowCaption = false;
                    field("Shipment Date"; "Shipment Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Shipment Date.';
                    }
                    field("Initial Shipment Date"; "Initial Shipment Date")
                    {
                        ApplicationArea = All;
                        Tooltip = 'Specifies the Initial Shipment Date.';
                        Editable = false;
                    }
                }
                field("Providing Registered"; "Providing Registered")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if the providing is registered.';
                    Editable = false;
                }
            }
            part(Control5079214; "Component Providing SubPage")
            {
                ApplicationArea = All;
                Editable = NOT "Providing Registered";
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
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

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
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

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
                    Promoted = true;
                    PromotedCategory = Process;
                    PromotedIsBig = true;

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
                        RegisterComponentProviding_LC: Codeunit "Register Component Providing";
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
                RunPageLink = "Source Type" = CONST(5407832),
                              "Source No." = FIELD("No.");
            }
            action("S&hipments")
            {
                ApplicationArea = Location;
                Caption = 'S&hipments';
                Image = Shipment;
                RunObject = Page "Posted Transfer Shipments";
                RunPageLink = "Source Type" = CONST(5407832),
                              "Source No." = FIELD("No.");
                ToolTip = 'View related posted transfer shipments.';
            }
            action("Re&ceipts")
            {
                ApplicationArea = Location;
                Caption = 'Re&ceipts';
                Image = PostedReceipts;
                RunObject = Page "Posted Transfer Receipts";
                RunPageLink = "Source Type" = CONST(5407832),
                              "Source No." = FIELD("No.");
                ToolTip = 'View related posted transfer receipts.';
            }
            action(SalesInv)
            {
                ApplicationArea = All;
                Caption = 'Posted Sales Invoices';
                Tooltip = 'Posted Sales Invoices';
                Image = ItemInvoice;
                RunObject = Page "Posted Sales Invoices";
                RunPageLink = "Comp. Prov. Document No." = FIELD("No.");
            }
        }
    }

    var
        ComponentProvidingMgt_GC: Codeunit "Component Providing Mgt.";
}

