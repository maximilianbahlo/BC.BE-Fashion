/// <summary>
/// [order-proposal]
/// Modules: 
/// </summary>
page 5232711 "BET FN Order Proposal Lines"
{
    AccessByPermission = tabledata "BET FN Order Proposal Header" = R;
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Order Proposal Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Order Proposal Line";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Order Proposal No."; Rec."Order Proposal No.")
                {
                    Visible = false;
                }
                field("Line No."; Rec."Line No.")
                {
                    Visible = false;
                }
                field("Location Code"; Rec."Location Code")
                {
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                }
                field("Item No."; Rec."Item No.")
                {
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Description 2"; Rec."Description 2")
                {
                }
                field("Size Run"; Rec."Size Run")
                {
                }
                field(Size; Rec.Size)
                {
                }
                field(Colour; Rec.Colour)
                {
                }
                field("Colour Description"; Rec."Colour Description")
                {
                }
                field("Variant Code"; Rec."Variant Code")
                {
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                }
                field("Inventory Quantity"; Rec."Inventory Quantity")
                {
                }
                field("Outs. Qty. Sales Order (Base)"; Rec."Outs. Qty. Sales Order (Base)")
                {
                }
                field("Outs. Qty. Purch. Order (Base)"; Rec."Outs. Qty. Purch. Order (Base)")
                {
                }
                field("Outs. Qty. Advice (Base)"; Rec."Outs. Qty. Advice (Base)")
                {
                }
                field("Outs. Qty. To Provide (Base)"; Rec."Outs. Qty. To Provide (Base)")
                {
                }
                field("Balance (Base)"; Rec."Balance (Base)")
                {
                }
                field("Replenishment Qty."; Rec."Replenishment Qty.")
                {
                }
                field("Create Replenishment"; Rec."Create Replenishment")
                {
                }
                field("Replenishment Created"; Rec."Replenishment Created")
                {
                }
                field("Replenishment No."; Rec."Replenishment No.")
                {
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action("Sales Orders")
            {
                Caption = 'Sales Orders';
                ToolTip = 'Sales Orders';
                Image = ViewDocumentLine;

                trigger OnAction()
                var
                    OrderProposalMgt_LC: Codeunit "BET FN Order Proposal Mgt";
                begin
                    OrderProposalMgt_LC.ShowSalesOrderLines(Rec);
                end;
            }
            action("Purchase Orders")
            {
                Caption = 'Purchase Orders';
                ToolTip = 'Purchase Orders';
                Image = ViewDocumentLine;

                trigger OnAction()
                var
                    OrderProposalMgt_LC: Codeunit "BET FN Order Proposal Mgt";
                begin
                    OrderProposalMgt_LC.ShowPurchOrderLines(Rec);
                end;
            }
            action("Advice Lines")
            {
                Caption = 'Advice Lines';
                ToolTip = 'Advice Lines';
                Image = ViewDocumentLine;

                trigger OnAction()
                var
                    OrderProposalMgt_LC: Codeunit "BET FN Order Proposal Mgt";
                begin
                    OrderProposalMgt_LC.ShowAdviceLines(Rec);
                end;
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref("Sales Orders_Promoted"; "Sales Orders")
                {
                }
                actionref("Purchase Orders_Promoted"; "Purchase Orders")
                {
                }
                actionref("Advice Lines_Promoted"; "Advice Lines")
                {
                }
            }
        }
    }
}

