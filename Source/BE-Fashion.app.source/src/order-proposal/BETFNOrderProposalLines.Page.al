/// <summary>
/// [order-proposal]
/// Modules: 
/// </summary>
page 5232711 "BET FN Order Proposal Lines"
{
    // beterna MTH 25.07.18 KBS

    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Order Proposal Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Order Proposal Line";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Order Proposal No."; Rec."Order Proposal No.")
                {
                    ToolTip = 'Specifies the Order Proposal No.';
                    Visible = false;
                }
                field("Line No."; Rec."Line No.")
                {
                    ToolTip = 'Specifies the Line No.';
                    Visible = false;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the Location Code.';
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ToolTip = 'Specifies the Vendor No.';
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                    ToolTip = 'Specifies the Vendor Name.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    ToolTip = 'Specifies the Item No. 2.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("Description 2"; Rec."Description 2")
                {
                    ToolTip = 'Specifies the Description 2.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ToolTip = 'Specifies the Size Run.';
                }
                field(Size; Rec.Size)
                {
                    ToolTip = 'Specifies the Size.';
                }
                field(Colour; Rec.Colour)
                {
                    ToolTip = 'Specifies the Colour.';
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ToolTip = 'Specifies the Colour Description.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the Variant Code.';
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ToolTip = 'Specifies the Item Category Code.';
                }
                field("Inventory Quantity"; Rec."Inventory Quantity")
                {
                    ToolTip = 'Specifies the Inventory Quantity.';
                }
                field("Outs. Qty. Sales Order (Base)"; Rec."Outs. Qty. Sales Order (Base)")
                {
                    ToolTip = 'Specifies the Outstanding Quantity in Sales Orders (Base).';
                }
                field("Outs. Qty. Purch. Order (Base)"; Rec."Outs. Qty. Purch. Order (Base)")
                {
                    ToolTip = 'Specifies the Outstanding Quantity in Purchase Orders (Base).';
                }
                field("Outs. Qty. Advice (Base)"; Rec."Outs. Qty. Advice (Base)")
                {
                    ToolTip = 'Specifies the Outstanding Quantity in Advices (Base).';
                }
                field("Outs. Qty. To Provide (Base)"; Rec."Outs. Qty. To Provide (Base)")
                {
                    ToolTip = 'Specifies the Outstanding Quantity To Provide (Base).';
                }
                field("Balance (Base)"; Rec."Balance (Base)")
                {
                    ToolTip = 'Specifies the Balance (Base).';
                }
                field("Replenishment Qty."; Rec."Replenishment Qty.")
                {
                    ToolTip = 'Specifies the Replenishment Quantity.';
                }
                field("Create Replenishment"; Rec."Create Replenishment")
                {
                    ToolTip = 'Specifies if a Replenishment will be created.';
                }
                field("Replenishment Created"; Rec."Replenishment Created")
                {
                    ToolTip = 'Specifies if a Replenishment is Created.';
                }
                field("Replenishment No."; Rec."Replenishment No.")
                {
                    ToolTip = 'Specifies the Replenishment No.';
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

