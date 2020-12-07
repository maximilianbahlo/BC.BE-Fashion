/// <summary>
/// [order-proposal]
/// Modules: 
/// </summary>
page 5232711 "BET FN Order Proposal Lines"
{
    // beterna MTH 25.07.18 KBS

    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Order Proposal Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Order Proposal Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Order Proposal No."; "Order Proposal No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Proposal No.';
                    Visible = false;
                }
                field("Line No."; "Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line No.';
                    Visible = false;
                }
                field("Location Code"; "Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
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
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Item No. 2"; "Item No. 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. 2.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Description 2"; "Description 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description 2.';
                }
                field("Size Run"; "Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                }
                field(Size; Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                }
                field(Colour; Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                }
                field("Colour Description"; "Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                }
                field("Variant Code"; "Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Variant Code.';
                }
                field("Item Category Code"; "Item Category Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Code.';
                }
                field("Inventory Quantity"; "Inventory Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory Quantity.';
                }
                field("Outs. Qty. Sales Order (Base)"; "Outs. Qty. Sales Order (Base)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Outstanding Quantity in Sales Orders (Base).';
                }
                field("Outs. Qty. Purch. Order (Base)"; "Outs. Qty. Purch. Order (Base)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Outstanding Quantity in Purchase Orders (Base).';
                }
                field("Outs. Qty. Advice (Base)"; "Outs. Qty. Advice (Base)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Outstanding Quantity in Advices (Base).';
                }
                field("Outs. Qty. To Provide (Base)"; "Outs. Qty. To Provide (Base)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Outstanding Quantity To Provide (Base).';
                }
                field("Balance (Base)"; "Balance (Base)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Balance (Base).';
                }
                field("Replenishment Qty."; "Replenishment Qty.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Replenishment Quantity.';
                }
                field("Create Replenishment"; "Create Replenishment")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a Replenishment will be created.';
                }
                field("Replenishment Created"; "Replenishment Created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a Replenishment is Created.';
                }
                field("Replenishment No."; "Replenishment No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Replenishment No.';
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
                ApplicationArea = All;
                Caption = 'Sales Orders';
                Tooltip = 'Sales Orders';
                Image = ViewDocumentLine;
                Promoted = true;
                PromotedOnly = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    OrderProposalMgt_LC: Codeunit "BET FN Order Proposal Mgt";
                begin
                    OrderProposalMgt_LC.ShowSalesOrderLines(Rec);
                end;
            }
            action("Purchase Orders")
            {
                ApplicationArea = All;
                Caption = 'Purchase Orders';
                Tooltip = 'Purchase Orders';
                Image = ViewDocumentLine;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    OrderProposalMgt_LC: Codeunit "BET FN Order Proposal Mgt";
                begin
                    OrderProposalMgt_LC.ShowPurchOrderLines(Rec);
                end;
            }
            action("Advice Lines")
            {
                ApplicationArea = All;
                Caption = 'Advice Lines';
                Tooltip = 'Advice Lines';
                Image = ViewDocumentLine;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    OrderProposalMgt_LC: Codeunit "BET FN Order Proposal Mgt";
                begin
                    OrderProposalMgt_LC.ShowAdviceLines(Rec);
                end;
            }
        }
    }
}

