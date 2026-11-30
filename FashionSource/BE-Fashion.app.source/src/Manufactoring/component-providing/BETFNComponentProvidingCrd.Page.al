/// <summary>
/// [component-providing]
/// Modules: 
/// </summary>
page 5407834 "BET FN Component Providing Crd"
{
    Caption = 'Component Providing Card';
    PageType = Card;
    SourceTable = "BET FN Component Providing Hdr";
    UsageCategory = None;
    Extensible = true;

    layout
    {
        area(Content)
        {
            group(Allgemein)
            {
                Editable = not Rec."Providing Registered";
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    trigger OnAssistEdit()
                    begin
                        Rec.AssistEdit();
                    end;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
                field("Weekly Planning"; Rec."Weekly Planning")
                {
                    ApplicationArea = All;
                }
                field("Purchase Order No."; Rec."Purchase Order No.")
                {
                    ApplicationArea = All;
                }
                field("Get Document Header"; Rec."Get Document Header")
                {
                    ApplicationArea = All;
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ApplicationArea = All;
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                    ApplicationArea = All;
                }
                field("Vendor Component Location Code"; Rec."Vendor Component Location Code")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field("Providing Date Filter"; Rec."Providing Date Filter")
                {
                    ApplicationArea = All;
                }
                group(Control5079206)
                {
                    ShowCaption = false;
                    field("Shipment Date"; Rec."Shipment Date")
                    {
                        ApplicationArea = All;
                    }
                    field("Initial Shipment Date"; Rec."Initial Shipment Date")
                    {
                        ApplicationArea = All;
                        Editable = false;
                    }
                }
                field("Providing Registered"; Rec."Providing Registered")
                {
                    ApplicationArea = All;
                    Editable = false;
                }
                field(Canceled; Rec.Canceled)
                {
                    ApplicationArea = All;
                    Editable = false;
                }
            }
            part(Control5079214; "BET FN Component Prov Subp")
            {
                ApplicationArea = All;
                Editable = not Rec."Providing Registered";
                SubPageLink = "Document No." = field("No.");
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(Function)
            {
                Caption = 'Function';
                action(GetLines)
                {
                    ApplicationArea = All;
                    Caption = 'Get components';
                    ToolTip = 'Get components';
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
                    ToolTip = 'Update Inventory';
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
                    ToolTip = 'Register';
                    Image = PostedShipment;
                    Enabled = not Rec."Weekly Planning";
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
                    ToolTip = 'Cancel registration';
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
        area(Navigation)
        {
            action(PurchOrders)
            {
                ApplicationArea = All;
                Caption = 'Purchase Orders';
                ToolTip = 'Purchase Orders';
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
                ToolTip = 'Transfer Orders';
                Image = TransferOrder;
                RunObject = page "Transfer Orders";
                RunPageLink = "BET FN Source Type" = const(5407832),
                              "BET FN Source No" = field("No.");
            }
            action(WarehouseShipments)
            {
                ApplicationArea = All;
                Caption = 'Warehouse Shipments';
                ToolTip = 'Open warehouse shipments that were created from transfer orders for this component providing document.';
                Image = Shipment;

                trigger OnAction()
                begin
                    Clear(ComponentProvidingMgt_GC);
                    ComponentProvidingMgt_GC.ShowWarehouseShipments(Rec);
                end;
            }
            action("S&hipments")
            {
                ApplicationArea = Location;
                Caption = 'Shipments';
                Image = Shipment;
                RunObject = page "Posted Transfer Shipments";
                RunPageLink = "BET FN Source Type" = const(5407832),
                              "BET FN Source No" = field("No.");
                ToolTip = 'View related posted transfer shipments.';
            }
            action("Re&ceipts")
            {
                ApplicationArea = Location;
                Caption = 'Receipts';
                Image = PostedReceipts;
                RunObject = page "Posted Transfer Receipts";
                RunPageLink = "BET FN Source Type" = const(5407832),
                              "BET FN Source No" = field("No.");
                ToolTip = 'View related posted transfer receipts.';
            }
            action(SalesInv)
            {
                ApplicationArea = All;
                Caption = 'Posted Sales Invoices';
                ToolTip = 'Open the list of posted sales credit memos.';
                Image = ItemInvoice;
                RunObject = page "Posted Sales Invoices";
                RunPageLink = "BET FN Component Prov Doc No" = field("No.");
            }
            action(PostingEntries)
            {
                ApplicationArea = All;
                Caption = 'Posting Entries';
                ToolTip = 'Open the posting evidence entries for this component providing document.';
                Image = Entries;

                trigger OnAction()
                var
                    BETFNPostingCompProvMgt: Codeunit "BET FN Posting Comp Prov Mgt";
                begin
                    BETFNPostingCompProvMgt.ShowPostingEntriesForComponentProviding(Rec);
                end;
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

