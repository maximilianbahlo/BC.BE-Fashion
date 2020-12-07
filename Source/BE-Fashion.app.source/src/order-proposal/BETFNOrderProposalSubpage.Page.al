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
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    StyleExpr = Strong_G;
                }
                field("Item No. 2"; "Item No. 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. 2.';
                    StyleExpr = Strong_G;
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    StyleExpr = Strong_G;
                }
                field("Description 2"; "Description 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description 2.';
                    StyleExpr = Strong_G;
                    Visible = false;
                }
                field("Location Code"; "Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Location Code.';
                }
                field("Component Line"; "Component Line")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Component Line.';
                    Editable = false;
                }
                field("Size Run"; "Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                }
                field("Size Sequence"; "Size Sequence")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Sequence.';
                    Visible = false;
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
                    Visible = false;
                }
                field("Item Category Code"; "Item Category Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Code.';
                    Visible = false;
                }
                field("Purch. Unit of Measure"; "Purch. Unit of Measure")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit of Measure of purchases.';
                    Editable = false;
                }
                field("Qty. per Unit of Measure"; "Qty. per Unit of Measure")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the quantity per Unit of Measure.';
                    Editable = false;
                    Visible = false;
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
                field("Inventory Quantity"; "Inventory Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory Quantity.';
                }
                field("Outs. Qty. Sales Order (Base)"; "Outs. Qty. Sales Order (Base)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Outstanding Quantity in Sales Orders (Base).';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        OrderProposalMgt_LC: Codeunit "BET FN Order Proposal Mgt";
                    begin
                        OrderProposalMgt_LC.ShowSalesOrderLines(Rec);
                    end;
                }
                field("Outs. Qty. Purch. Order (Base)"; "Outs. Qty. Purch. Order (Base)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Outstanding Quantity in Purchase Orders (Base).';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        OrderProposalMgt_LC: Codeunit "BET FN Order Proposal Mgt";
                    begin
                        OrderProposalMgt_LC.ShowPurchOrderLines(Rec);
                    end;
                }
                field("Outs. Qty. Advice (Base)"; "Outs. Qty. Advice (Base)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Outstanding Quantity in Advices (Base).';

                    trigger OnLookup(var Text: Text): Boolean
                    var
                        OrderProposalMgt_LC: Codeunit "BET FN Order Proposal Mgt";
                    begin
                        OrderProposalMgt_LC.ShowAdviceLines(Rec);
                    end;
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
                    Visible = false;
                }
                field(Balance; Balance)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Balance.';
                }
                field("Replenishment Qty."; "Replenishment Qty.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Replenishment Quantity.';
                    Editable = NOT Sum;
                    Style = Strong;
                    StyleExpr = TRUE;
                }
                field("Create Replenishment"; "Create Replenishment")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if a Replenishment will be created.';
                    Editable = NOT Sum;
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
        area(processing)
        {
            group("&Line")
            {
                Caption = '&Line';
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
            group(Functions)
            {
                Caption = 'Functions';
                action("Delete marked Lines")
                {
                    ApplicationArea = All;
                    Caption = 'Delete Lines (Selection)';
                    Tooltip = 'Delete selected Lines';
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
        if Sum then
            Strong_G := 'Strong'
        else
            Strong_G := '';
    end;

    var
        Strong_G: Text;
}

