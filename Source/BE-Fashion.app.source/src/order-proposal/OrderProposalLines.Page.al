page 5232711 "Order Proposal Lines"
{
    // beterna MTH 25.07.18 KBS

    Caption = 'Order Proposal Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Order Proposal Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Order Proposal No."; "Order Proposal No.")
                {
                    Visible = false;
                }
                field("Line No."; "Line No.")
                {
                    Visible = false;
                }
                field("Location Code"; "Location Code")
                {
                }
                field("Vendor No."; "Vendor No.")
                {
                }
                field("Vendor Name"; "Vendor Name")
                {
                }
                field("Item No."; "Item No.")
                {
                }
                field("Item No. 2"; "Item No. 2")
                {
                }
                field(Description; Description)
                {
                }
                field("Description 2"; "Description 2")
                {
                }
                field("Size Run"; "Size Run")
                {
                }
                field(Size; Size)
                {
                }
                field(Colour; Colour)
                {
                }
                field("Colour Description"; "Colour Description")
                {
                }
                field("Variant Code"; "Variant Code")
                {
                }
                field("Item Category Code"; "Item Category Code")
                {
                }
                field("Inventory Quantity"; "Inventory Quantity")
                {
                }
                field("Outs. Qty. Sales Order (Base)"; "Outs. Qty. Sales Order (Base)")
                {
                }
                field("Outs. Qty. Purch. Order (Base)"; "Outs. Qty. Purch. Order (Base)")
                {
                }
                field("Outs. Qty. Advice (Base)"; "Outs. Qty. Advice (Base)")
                {
                }
                field("Outs. Qty. To Provide (Base)"; "Outs. Qty. To Provide (Base)")
                {
                }
                field("Balance (Base)"; "Balance (Base)")
                {
                }
                field("Replenishment Qty."; "Replenishment Qty.")
                {
                }
                field("Create Replenishment"; "Create Replenishment")
                {
                }
                field("Replenishment Created"; "Replenishment Created")
                {
                }
                field("Replenishment No."; "Replenishment No.")
                {
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            action("Sales Orders")
            {
                Caption = 'Sales Orders';
                Image = ViewDocumentLine;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    OrderProposalMgt_LC: Codeunit "Order Proposal Mgt.";
                begin
                    OrderProposalMgt_LC.ShowSalesOrderLines(Rec);
                end;
            }
            action("Purchase Orders")
            {
                Caption = 'Purchase Orders';
                Image = ViewDocumentLine;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    OrderProposalMgt_LC: Codeunit "Order Proposal Mgt.";
                begin
                    OrderProposalMgt_LC.ShowPurchOrderLines(Rec);
                end;
            }
            action("Advice Lines")
            {
                Caption = 'Advice Lines';
                Image = ViewDocumentLine;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    OrderProposalMgt_LC: Codeunit "Order Proposal Mgt.";
                begin
                    OrderProposalMgt_LC.ShowAdviceLines(Rec);
                end;
            }
        }
    }
}

