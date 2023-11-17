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
                    ToolTip = 'Specifies the Item No.';
                    StyleExpr = Strong_G;
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    ToolTip = 'Specifies the Item No. 2.';
                    StyleExpr = Strong_G;
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                    StyleExpr = Strong_G;
                }
                field("Description 2"; Rec."Description 2")
                {
                    ToolTip = 'Specifies the Description 2.';
                    StyleExpr = Strong_G;
                    Visible = false;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the Location Code.';
                }
                field("Component Line"; Rec."Component Line")
                {
                    ToolTip = 'Specifies the Component Line.';
                    Editable = false;
                }
                field("Size Run"; Rec."Size Run")
                {
                    ToolTip = 'Specifies the Size Run.';
                }
                field("Size Sequence"; Rec."Size Sequence")
                {
                    ToolTip = 'Specifies the Size Sequence.';
                    Visible = false;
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
                    Visible = false;
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ToolTip = 'Specifies the Item Category Code.';
                    Visible = false;
                }
                field("Purch. Unit of Measure"; Rec."Purch. Unit of Measure")
                {
                    ToolTip = 'Specifies the Unit of Measure of purchases.';
                    Editable = false;
                }
                field("Qty. per Unit of Measure"; Rec."Qty. per Unit of Measure")
                {
                    ToolTip = 'Specifies the quantity per Unit of Measure.';
                    Editable = false;
                    Visible = false;
                }
                field("Vendor No."; Rec."Vendor No.")
                {
                    ToolTip = 'Specifies the Vendor No.';
                }
                field("Vendor Name"; Rec."Vendor Name")
                {
                    ToolTip = 'Specifies the Vendor Name.';
                }
                field("Inventory Quantity"; Rec."Inventory Quantity")
                {
                    ToolTip = 'Specifies the Inventory Quantity.';
                }
                field("Outs. Qty. Sales Order (Base)"; Rec."Outs. Qty. Sales Order (Base)")
                {
                    ToolTip = 'Specifies the Outstanding Quantity in Sales Orders (Base).';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        OrderProposalMgt_LC: Codeunit "BET FN Order Proposal Mgt";
                    begin
                        OrderProposalMgt_LC.ShowSalesOrderLines(Rec);
                    end;
                }
                field("Outs. Qty. Purch. Order (Base)"; Rec."Outs. Qty. Purch. Order (Base)")
                {
                    ToolTip = 'Specifies the Outstanding Quantity in Purchase Orders (Base).';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        OrderProposalMgt_LC: Codeunit "BET FN Order Proposal Mgt";
                    begin
                        OrderProposalMgt_LC.ShowPurchOrderLines(Rec);
                    end;
                }
                field("Outs. Qty. Advice (Base)"; Rec."Outs. Qty. Advice (Base)")
                {
                    ToolTip = 'Specifies the Outstanding Quantity in Advices (Base).';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        OrderProposalMgt_LC: Codeunit "BET FN Order Proposal Mgt";
                    begin
                        OrderProposalMgt_LC.ShowAdviceLines(Rec);
                    end;
                }
                field("Outs. Qty. To Provide (Base)"; Rec."Outs. Qty. To Provide (Base)")
                {
                    ToolTip = 'Specifies the Outstanding Quantity To Provide (Base).';
                }
                field("Balance (Base)"; Rec."Balance (Base)")
                {
                    ToolTip = 'Specifies the Balance (Base).';
                    Visible = false;
                }
                field(Balance; Rec.Balance)
                {
                    ToolTip = 'Specifies the Balance.';
                }
                field("Replenishment Qty."; Rec."Replenishment Qty.")
                {
                    ToolTip = 'Specifies the Replenishment Quantity.';
                    Editable = not Rec.Sum;
                    Style = Strong;
                    StyleExpr = true;
                }
                field("Create Replenishment"; Rec."Create Replenishment")
                {
                    ToolTip = 'Specifies if a Replenishment will be created.';
                    Editable = not Rec.Sum;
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

