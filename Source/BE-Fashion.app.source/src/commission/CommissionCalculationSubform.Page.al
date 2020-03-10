page 5079329 "Commission Calculation Subform"
{
    // BEDAV USC 14.11.14

    Caption = 'Lines';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = ListPart;
    ShowFilter = false;
    SourceTable = "Commission Calculation Line";
    SourceTableView = SORTING("Source Document Type", "Source Document No.", "Source Document Line No.");

    layout
    {
        area(content)
        {
            repeater(Lines)
            {
                Caption = 'Lines';
                Editable = LinesEditable_G;
                IndentationColumn = Indentation;
                //The GridLayout property is only supported on controls of type Grid
                //GridLayout = Columns;
                ShowAsTree = true;
                field("Source Document No."; "Source Document No.")
                {
                    Editable = false;
                    Style = Strong;
                    StyleExpr = FontBold_G;
                }
                field("Source Document Type"; "Source Document Type")
                {
                    Editable = false;
                }
                field("Source Document Line No."; "Source Document Line No.")
                {
                    Editable = false;
                }
                field("Currency Code (Document)"; "Currency Code (Document)")
                {
                    Editable = false;
                }
                field(Amount; Amount)
                {
                    Editable = false;
                }
                field("Amount (LCY)"; "Amount (LCY)")
                {
                    Editable = false;
                }
                field("Amount Including VAT"; "Amount Including VAT")
                {
                    Editable = false;
                }
                field("Amount Including VAT (LCY)"; "Amount Including VAT (LCY)")
                {
                    Editable = false;
                }
                field("Discount Amount"; "Discount Amount")
                {
                    Editable = false;
                }
                field("Discount Amount (LCY)"; "Discount Amount (LCY)")
                {
                    Editable = false;
                }
                field("Discount Amount incl. VAT"; "Discount Amount incl. VAT")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Disc. Amount incl. VAT (LCY)"; "Disc. Amount incl. VAT (LCY)")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Base Amount"; "Base Amount")
                {
                    Editable = Editable_G;
                }
                field("Base Amount (LCY)"; "Base Amount (LCY)")
                {
                    Editable = Editable_G;
                }
                field("Cash Discount Regarded"; "Cash Discount Regarded")
                {
                    Editable = false;
                }
                field("Commission %"; "Commission %")
                {
                    Editable = Editable_G;
                }
                field("Commission Code"; "Commission Code")
                {
                    Editable = false;
                }
                field("Commission Allowed"; "Commission Allowed")
                {
                }
                field("Manual Commission"; "Manual Commission")
                {
                    Editable = false;
                }
                field("No Commission % found"; "No Commission % found")
                {
                    Editable = false;
                }
                field("Commission (Document)"; "Commission (Document)")
                {
                    Editable = false;
                }
                field("Commission (LCY)"; "Commission (LCY)")
                {
                    Editable = false;
                }
                field("Commission (Agent)"; "Commission (Agent)")
                {
                    Editable = false;
                }
                field("Original Commission %"; "Original Commission %")
                {
                    Visible = false;
                }
                field("Original Commission Code"; "Original Commission Code")
                {
                    Visible = false;
                }
                field("Original Base Amount"; "Original Base Amount")
                {
                    Visible = false;
                }
                field("Original Base Amount (LCY)"; "Original Base Amount (LCY)")
                {
                    Visible = false;
                }
                field(Paid; Paid)
                {
                    Editable = false;
                }
                field("Paid on"; "Paid on")
                {
                    Editable = false;
                }
                field(Description; Description)
                {
                    Editable = false;
                }
                field("Sell-to Customer No."; "Sell-to Customer No.")
                {
                    Editable = false;
                }
                field("Bill-to Customer No."; "Bill-to Customer No.")
                {
                    Editable = false;
                }
                field("Sell-to Customer Name"; "Sell-to Customer Name")
                {
                    Editable = false;
                }
                field("Currency Factor (Agent)"; "Currency Factor (Agent)")
                {
                    Editable = false;
                }
                field("Currency Factor (Document)"; "Currency Factor (Document)")
                {
                    Editable = false;
                }
                field("Source Doc. Posting Date"; "Source Doc. Posting Date")
                {
                    Editable = false;
                }
                field("Sales Person"; "Sales Person")
                {
                    Editable = false;
                }
                field("Order No."; "Order No.")
                {
                    Editable = false;
                }
                field("Order Date"; "Order Date")
                {
                    Editable = false;
                }
                field("Shipment Date"; "Shipment Date")
                {
                    Editable = false;
                }
                field(Quantity; Quantity)
                {
                    BlankZero = true;
                    Editable = false;
                }
                field("Item No."; "Item No.")
                {
                    Editable = false;
                }
                field("Variant Code"; "Variant Code")
                {
                    Editable = false;
                }
                field("Size Run"; "Size Run")
                {
                    Editable = false;
                }
                field(Size; Size)
                {
                    Editable = false;
                }
                field(Colour; Colour)
                {
                    Editable = false;
                }
                field("Order Season"; "Order Season")
                {
                    Editable = false;
                }
                field("Commission Entry No."; "Commission Entry No.")
                {
                    BlankZero = true;
                    Editable = false;
                }
                field("Agent No."; "Agent No.")
                {
                    Editable = false;
                }
                field("Applies to Document Type"; "Applies to Document Type")
                {
                    Editable = false;
                }
                field("Applies to Document No."; "Applies to Document No.")
                {
                    Editable = false;
                }
                field("Applies to Document Line No."; "Applies to Document Line No.")
                {
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Open Source Document")
            {
                Caption = 'Open Source Document';
                Image = SourceDocLine;
                //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                //PromotedCategory = Process;

                trigger OnAction()
                begin
                    Clear(CommissionMgt_GC);
                    CommissionMgt_GC.OpenSourceDoc(Rec);
                end;
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        ControlOnFormat();
    end;

    var
        CommissionMgt_GC: Codeunit "Commission Mgt.";
        FontBold_G: Boolean;
        Editable_G: Boolean;
        LinesEditable_G: Boolean;

    [Scope('OnPrem')]
    procedure ControlOnFormat()
    var
        ComCalculationHeader_LT: Record "Commission Calculation Header";
    begin
        if ComCalculationHeader_LT.Get("Document No.") then  // BEDAV USC 14.11.14 IF .. THEN ergänzt
            LinesEditable_G := ComCalculationHeader_LT.Status = ComCalculationHeader_LT.Status::open;

        FontBold_G := Indentation = 0;
        Editable_G := Indentation <> 0;
    end;
}

