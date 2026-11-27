namespace BeTerna.Fashion.Commission.Ledger;

using BeTerna.Fashion.Commission;
using BeTerna.Fashion.Commission.Setup;
using BeTerna.Fashion.Commission.Document;
using BeTerna.Fashion.Commission.Settlement;

/// <summary>
/// [commission]
/// Modules: 
/// </summary>
page 5595071 CommissionCalculationSubpage
{

    Caption = 'Lines';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = ListPart;
    ShowFilter = false;
    SourceTable = CommissionCalculationLine;
    SourceTableView = sorting("Source Document Type", "Source Document No.", "Source Document Line No.");
    ApplicationArea = All;
    Extensible = true;
    Permissions = tabledata CommissionCalculationHeader = r;

    layout
    {
        area(Content)
        {
            repeater(Lines)
            {
                Caption = 'Lines';
                Editable = LinesEditable;
                IndentationColumn = Rec.Indentation;
                //The GridLayout property is only supported on controls of type Grid
                //GridLayout = Columns;
                ShowAsTree = true;
                field("Source Document No."; Rec."Source Document No.")
                {
                    Editable = false;
                    Style = Strong;
                    StyleExpr = FontBold;
                }
                field("Source Document Type"; Rec."Source Document Type")
                {
                    Editable = false;
                }
                field("Source Document Line No."; Rec."Source Document Line No.")
                {
                    Editable = false;
                }
                field("Currency Code (Document)"; Rec."Currency Code (Document)")
                {
                    Editable = false;
                }
                field(Amount; Rec.Amount)
                {
                    Editable = false;
                }
                field("Amount (LCY)"; Rec."Amount (LCY)")
                {
                    Editable = false;
                }
                field("Amount Including VAT"; Rec."Amount Including VAT")
                {
                    Editable = false;
                }
                field("Amount Including VAT (LCY)"; Rec."Amount Including VAT (LCY)")
                {
                    Editable = false;
                }
                field("Discount Amount"; Rec."Discount Amount")
                {
                    Editable = false;
                }
                field("Discount Amount (LCY)"; Rec."Discount Amount (LCY)")
                {
                    Editable = false;
                }
                field("Discount Amount incl. VAT"; Rec."Discount Amount incl. VAT")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Disc. Amount incl. VAT (LCY)"; Rec."Disc. Amount incl. VAT (LCY)")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Base Amount"; Rec."Base Amount")
                {
                    Editable = EditableState;
                }
                field("Base Amount (LCY)"; Rec."Base Amount (LCY)")
                {
                    Editable = EditableState;
                }
                field("Cash Discount Regarded"; Rec."Cash Discount Regarded")
                {
                    Editable = false;
                }
                field("Commission %"; Rec."Commission Rate")
                {
                    Editable = EditableState;
                }
                field("Commission Code"; Rec."Commission Code")
                {
                    Editable = false;
                }
                field("Commission Allowed"; Rec."Commission Allowed")
                {
                }
                field("Manual Commission"; Rec."Manual Commission")
                {
                    Editable = false;
                }
                field("No Commission % found"; Rec."No Commission Rate found")
                {
                    Editable = false;
                }
                field("Commission (Document)"; Rec."Commission (Document)")
                {
                    Editable = false;
                }
                field("Commission (LCY)"; Rec."Commission (LCY)")
                {
                    Editable = false;
                }
                field("Commission (Agent)"; Rec."Commission (Agent)")
                {
                    Editable = false;
                }
                field("Original Commission %"; Rec."Original Commission Rate")
                {
                    Visible = false;
                }
                field("Original Commission Code"; Rec."Original Commission Code 20")
                {
                    Visible = false;
                }
                field("Original Base Amount"; Rec."Original Base Amount")
                {
                    Visible = false;
                }
                field("Original Base Amount (LCY)"; Rec."Original Base Amount (LCY)")
                {
                    Visible = false;
                }
                field(Paid; Rec.Paid)
                {
                    ToolTip = 'Specifies if Paid.';
                    Editable = false;
                }
                field("Paid on"; Rec."Paid on")
                {
                    Editable = false;
                }
                field(Description; Rec.Description)
                {
                    Editable = false;
                }
                field("Sell-to Customer No."; Rec."Sell-to Customer No.")
                {
                    Editable = false;
                }
                field("Bill-to Customer No."; Rec."Bill-to Customer No.")
                {
                    Editable = false;
                }
                field("Sell-to Customer Name"; Rec."Sell-to Customer Name")
                {
                    Editable = false;
                }
                field("Currency Factor (Agent)"; Rec."Currency Factor (Agent)")
                {
                    Editable = false;
                }
                field("Currency Factor (Document)"; Rec."Currency Factor (Document)")
                {
                    Editable = false;
                }
                field("Source Doc. Posting Date"; Rec."Source Doc. Posting Date")
                {
                    Editable = false;
                }
                field("Sales Person"; Rec."Sales Person")
                {
                    Editable = false;
                }
                field("Order No."; Rec."Order No.")
                {
                    Editable = false;
                }
                field("Order Date"; Rec."Order Date")
                {
                    Editable = false;
                }
                field("Shipment Date"; Rec."Shipment Date")
                {
                    Editable = false;
                }
                field(Quantity; Rec.Quantity)
                {
                    BlankZero = true;
                    Editable = false;
                }
                field("Item No."; Rec."Item No.")
                {
                    Editable = false;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    Editable = false;
                }
                field("Size Run"; Rec."Size Run")
                {
                    Editable = false;
                }
                field(Size; Rec.Size)
                {
                    Editable = false;
                }
                field(Colour; Rec.Colour)
                {
                    Editable = false;
                }
                field("Order Season"; Rec."Order Season")
                {
                    Editable = false;
                }
                field("Commission Entry No."; Rec."Commission Entry No.")
                {
                    BlankZero = true;
                    Editable = false;
                }
                field("Agent No."; Rec."Agent No.")
                {
                    Editable = false;
                }
                field("Applies to Document Type"; Rec."Applies to Document Type")
                {
                    ToolTip = 'Specifies the "Applies to Document Type".';
                    Editable = false;
                }
                field("Applies to Document No."; Rec."Applies to Document No.")
                {
                    ToolTip = 'Specifies the "Applies to Document No".';
                    Editable = false;
                }
                field("Applies to Document Line No."; Rec."Applies to Document Line No.")
                {
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
        }
    }

    trigger OnAfterGetRecord()
    begin
        ControlOnFormat();
    end;

    var
        EditableState: Boolean;
        FontBold: Boolean;
        LinesEditable: Boolean;

    /// <summary>
    /// ControlOnFormat.
    /// </summary>
    procedure ControlOnFormat()
    var
        ComCalculationHeader: Record CommissionCalculationHeader;
    begin
        ComCalculationHeader.SetLoadFields(Status);
        if ComCalculationHeader.Get(Rec."Document No.") then
            LinesEditable := ComCalculationHeader.Status = ComCalculationHeader.Status::open;

        FontBold := Rec.Indentation = 0;
        EditableState := Rec.Indentation <> 0;
    end;
}

