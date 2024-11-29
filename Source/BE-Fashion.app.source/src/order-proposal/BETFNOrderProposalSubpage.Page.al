/// <summary>
/// [order-proposal]
/// Modules: 
/// </summary>
page 5232712 "BET FN Order Proposal Subpage"
{
    // beterna MTH 25.07.18 KBS
    // beterna MTH 17.08.18 Artikelnummer muss 1. Feld in der Page sein - sonst fumktioniert die Indentation nicht!

    Caption = 'Lines';
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN Order Proposal Line";
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                IndentationColumn = Rec.Indention;
                IndentationControls = "Item No.";
                ShowAsTree = true;
                field("Item No."; Rec."Item No.")
                {
                    StyleExpr = Strong_G;
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    StyleExpr = Strong_G;
                }
                field(Description; Rec.Description)
                {
                    StyleExpr = Strong_G;
                }
                field("Description 2"; Rec."Description 2")
                {
                    StyleExpr = Strong_G;
                    Visible = false;
                }
                field("Location Code"; Rec."Location Code")
                {
                }
                field("Component Line"; Rec."Component Line")
                {
                    Editable = false;
                }
                field("Size Run"; Rec."Size Run")
                {
                }
                field("Size Sequence"; Rec."Size Sequence")
                {
                    Visible = false;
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
                    Visible = false;
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    Visible = false;
                }
                field("Purch. Unit of Measure"; Rec."Purch. Unit of Measure")
                {
                    Editable = false;
                }
                field("Qty. per Unit of Measure"; Rec."Qty. per Unit of Measure")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                }
                field("Inventory Quantity"; Rec."Inventory Quantity")
                {
                }
                field("Outs. Qty. Sales Order (Base)"; Rec."Outs. Qty. Sales Order (Base)")
                {
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        OrderProposalMgt_LC: Codeunit "BET FN Order Proposal Mgt";
                    begin
                        OrderProposalMgt_LC.ShowSalesOrderLines(Rec);
                    end;
                }
                field("Outs. Qty. Purch. Order (Base)"; Rec."Outs. Qty. Purch. Order (Base)")
                {
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        OrderProposalMgt_LC: Codeunit "BET FN Order Proposal Mgt";
                    begin
                        OrderProposalMgt_LC.ShowPurchOrderLines(Rec);
                    end;
                }
                field("Outs. Qty. Advice (Base)"; Rec."Outs. Qty. Advice (Base)")
                {
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        OrderProposalMgt_LC: Codeunit "BET FN Order Proposal Mgt";
                    begin
                        OrderProposalMgt_LC.ShowAdviceLines(Rec);
                    end;
                }
                field("Outs. Qty. To Provide (Base)"; Rec."Outs. Qty. To Provide (Base)")
                {
                }
                field("Balance (Base)"; Rec."Balance (Base)")
                {
                    Visible = false;
                }
                field(Balance; Rec.Balance)
                {
                }
                field("Replenishment Qty."; Rec."Replenishment Qty.")
                {
                    Editable = not Rec.Sum;
                    Style = Strong;
                    StyleExpr = true;
                }
                field("Create Replenishment"; Rec."Create Replenishment")
                {
                    Editable = not Rec.Sum;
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
        area(Processing)
        {
            group("&Line")
            {
                Caption = 'Line';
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
            group(Functions)
            {
                Caption = 'Functions';
                action("Delete marked Lines")
                {
                    Caption = 'Delete Lines (Selection)';
                    ToolTip = 'Delete selected Lines';
                    Image = Delete;

                    trigger OnAction()
                    var
                        OrderProposalLine_LC: Record "BET FN Order Proposal Line";
                        OrderProposalMgt_LC: Codeunit "BET FN Order Proposal Mgt";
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
        if Rec.Sum then
            Strong_G := 'Strong'
        else
            Strong_G := '';
    end;

    var
        Strong_G: Text;
}

