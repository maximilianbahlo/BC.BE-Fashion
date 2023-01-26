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
        area(content)
        {
            repeater(Group)
            {
                field("Order Proposal No."; Rec."Order Proposal No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Proposal No.';
                    Visible = false;
                }
                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line No.';
                    Visible = false;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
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
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. 2.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Description 2"; Rec."Description 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description 2.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                }
                field(Size; Rec.Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Variant Code.';
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Code.';
                }
                field("Inventory Quantity"; Rec."Inventory Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory Quantity.';
                }
                field("Outs. Qty. Sales Order (Base)"; Rec."Outs. Qty. Sales Order (Base)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Outstanding Quantity in Sales Orders (Base).';
                }
                field("Outs. Qty. Purch. Order (Base)"; Rec."Outs. Qty. Purch. Order (Base)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Outstanding Quantity in Purchase Orders (Base).';
                }
                field("Outs. Qty. Advice (Base)"; Rec."Outs. Qty. Advice (Base)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Outstanding Quantity in Advices (Base).';
                }
                field("Outs. Qty. To Provide (Base)"; Rec."Outs. Qty. To Provide (Base)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Outstanding Quantity To Provide (Base).';
                }
                field("Balance (Base)"; Rec."Balance (Base)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Balance (Base).';
                }
                field("Replenishment Qty."; Rec."Replenishment Qty.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Replenishment Quantity.';
                }
                field("Create Replenishment"; Rec."Create Replenishment")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a Replenishment will be created.';
                }
                field("Replenishment Created"; Rec."Replenishment Created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a Replenishment is Created.';
                }
                field("Replenishment No."; Rec."Replenishment No.")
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

