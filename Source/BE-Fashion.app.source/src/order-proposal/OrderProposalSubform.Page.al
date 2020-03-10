page 5232712 "Order Proposal Subform"
{
    // beterna MTH 25.07.18 KBS
    // beterna MTH 17.08.18 Artikelnummer muss 1. Feld in der Page sein - sonst fumktioniert die Indentation nicht!

    Caption = 'Lines';
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "Order Proposal Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                IndentationColumn = Indention;
                IndentationControls = "Item No.";
                ShowAsTree = true;
                field("Item No."; "Item No.")
                {
                    StyleExpr = Strong_G;
                }
                field("Item No. 2"; "Item No. 2")
                {
                    StyleExpr = Strong_G;
                }
                field(Description; Description)
                {
                    StyleExpr = Strong_G;
                }
                field("Description 2"; "Description 2")
                {
                    StyleExpr = Strong_G;
                    Visible = false;
                }
                field("Location Code"; "Location Code")
                {
                }
                field("Component Line"; "Component Line")
                {
                    Editable = false;
                }
                field("Size Run"; "Size Run")
                {
                }
                field("Size Sequence"; "Size Sequence")
                {
                    Visible = false;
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
                    Visible = false;
                }
                field("Item Category Code"; "Item Category Code")
                {
                    Visible = false;
                }
                field("Purch. Unit of Measure"; "Purch. Unit of Measure")
                {
                    Editable = false;
                }
                field("Qty. per Unit of Measure"; "Qty. per Unit of Measure")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Vendor No."; "Vendor No.")
                {
                }
                field("Vendor Name"; "Vendor Name")
                {
                }
                field("Inventory Quantity"; "Inventory Quantity")
                {
                }
                field("Outs. Qty. Sales Order (Base)"; "Outs. Qty. Sales Order (Base)")
                {

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        OrderProposalMgt_LC: Codeunit "Order Proposal Mgt.";
                    begin
                        OrderProposalMgt_LC.ShowSalesOrderLines(Rec);
                    end;
                }
                field("Outs. Qty. Purch. Order (Base)"; "Outs. Qty. Purch. Order (Base)")
                {

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        OrderProposalMgt_LC: Codeunit "Order Proposal Mgt.";
                    begin
                        OrderProposalMgt_LC.ShowPurchOrderLines(Rec);
                    end;
                }
                field("Outs. Qty. Advice (Base)"; "Outs. Qty. Advice (Base)")
                {

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        OrderProposalMgt_LC: Codeunit "Order Proposal Mgt.";
                    begin
                        OrderProposalMgt_LC.ShowAdviceLines(Rec);
                    end;
                }
                field("Outs. Qty. To Provide (Base)"; "Outs. Qty. To Provide (Base)")
                {
                }
                field("Balance (Base)"; "Balance (Base)")
                {
                    Visible = false;
                }
                field(Balance; Balance)
                {
                }
                field("Replenishment Qty."; "Replenishment Qty.")
                {
                    Editable = NOT Sum;
                    Style = Strong;
                    StyleExpr = TRUE;
                }
                field("Create Replenishment"; "Create Replenishment")
                {
                    Editable = NOT Sum;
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
        area(processing)
        {
            group("&Line")
            {
                Caption = '&Line';
                action("Sales Orders")
                {
                    Caption = 'Sales Orders';
                    Image = ViewDocumentLine;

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

                    trigger OnAction()
                    var
                        OrderProposalMgt_LC: Codeunit "Order Proposal Mgt.";
                    begin
                        OrderProposalMgt_LC.ShowAdviceLines(Rec);
                    end;
                }
            }
            group(Functions)
            {
                Caption = 'Functions';
                action("Delete marked Lines")
                {
                    Caption = 'Delete marked Lines';
                    Image = Delete;

                    trigger OnAction()
                    var
                        OrderProposalLine_LC: Record "Order Proposal Line";
                        OrderProposalMgt_LC: Codeunit "Order Proposal Mgt.";
                    begin
                        CurrPage.SetSelectionFilter(OrderProposalLine_LC);
                        OrderProposalMgt_LC.DeleteLines(OrderProposalLine_LC);
                    end;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        if Sum then
            Strong_G := 'Strong'
        else
            Strong_G := '';
    end;

    var
        Strong_G: Text;
}

