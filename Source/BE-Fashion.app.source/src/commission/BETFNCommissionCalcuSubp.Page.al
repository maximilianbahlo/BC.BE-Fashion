/// <summary>
/// [commission]
/// Modules: 
/// </summary>
page 5079329 "BET FN Commission Calcu Subp"
{
    // BEDAV USC 14.11.14

    Caption = 'Lines';
    DeleteAllowed = false;
    InsertAllowed = false;
    PageType = ListPart;
    ShowFilter = false;
    SourceTable = "BET FN Commission Calcu Ln";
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
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Document No.';
                    Editable = false;
                    Style = Strong;
                    StyleExpr = FontBold_G;
                }
                field("Source Document Type"; "Source Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Document Type.';
                    Editable = false;
                }
                field("Source Document Line No."; "Source Document Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Document Line No.';
                    Editable = false;
                }
                field("Currency Code (Document)"; "Currency Code (Document)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Code (Document).';
                    Editable = false;
                }
                field(Amount; Amount)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount.';
                    Editable = false;
                }
                field("Amount (LCY)"; "Amount (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount (LCY).';
                    Editable = false;
                }
                field("Amount Including VAT"; "Amount Including VAT")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount Including VAT.';
                    Editable = false;
                }
                field("Amount Including VAT (LCY)"; "Amount Including VAT (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Amount Including VAT (LCY).';
                    Editable = false;
                }
                field("Discount Amount"; "Discount Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Discount Amount.';
                    Editable = false;
                }
                field("Discount Amount (LCY)"; "Discount Amount (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Discount Amount (LCY).';
                    Editable = false;
                }
                field("Discount Amount incl. VAT"; "Discount Amount incl. VAT")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Discount Amount incl. VAT.';
                    Editable = false;
                    Visible = false;
                }
                field("Disc. Amount incl. VAT (LCY)"; "Disc. Amount incl. VAT (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Disc. Amount incl. VAT (LCY).';
                    Editable = false;
                    Visible = false;
                }
                field("Base Amount"; "Base Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Base Amount.';
                    Editable = Editable_G;
                }
                field("Base Amount (LCY)"; "Base Amount (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Base Amount (LCY).';
                    Editable = Editable_G;
                }
                field("Cash Discount Regarded"; "Cash Discount Regarded")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cash Discount Regarded.';
                    Editable = false;
                }
                field("Commission %"; "Commission %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Commission %.';
                    Editable = Editable_G;
                }
                field("Commission Code"; "Commission Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Commission Code.';
                    Editable = false;
                }
                field("Commission Allowed"; "Commission Allowed")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Commission Allowed.';
                }
                field("Manual Commission"; "Manual Commission")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Manual Commission.';
                    Editable = false;
                }
                field("No Commission % found"; "No Commission % found")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No Commission % found.';
                    Editable = false;
                }
                field("Commission (Document)"; "Commission (Document)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Commission (Document).';
                    Editable = false;
                }
                field("Commission (LCY)"; "Commission (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Commission (LCY).';
                    Editable = false;
                }
                field("Commission (Agent)"; "Commission (Agent)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Commission (Agent).';
                    Editable = false;
                }
                field("Original Commission %"; "Original Commission %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Original Commission %.';
                    Visible = false;
                }
                field("Original Commission Code"; "Original Commission Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Original Commission Code.';
                    Visible = false;
                }
                field("Original Base Amount"; "Original Base Amount")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Original Base Amount.';
                    Visible = false;
                }
                field("Original Base Amount (LCY)"; "Original Base Amount (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Original Base Amount (LCY).';
                    Visible = false;
                }
                field(Paid; Paid)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Paid.';
                    Editable = false;
                }
                field("Paid on"; "Paid on")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the payment date.';
                    Editable = false;
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Editable = false;
                }
                field("Sell-to Customer No."; "Sell-to Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sell-to Customer No.';
                    Editable = false;
                }
                field("Bill-to Customer No."; "Bill-to Customer No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Bill-to Customer No.';
                    Editable = false;
                }
                field("Sell-to Customer Name"; "Sell-to Customer Name")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sell-to Customer Name.';
                    Editable = false;
                }
                field("Currency Factor (Agent)"; "Currency Factor (Agent)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Factor (Agent).';
                    Editable = false;
                }
                field("Currency Factor (Document)"; "Currency Factor (Document)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Currency Factor (Document).';
                    Editable = false;
                }
                field("Source Doc. Posting Date"; "Source Doc. Posting Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Source Doc. Posting Date.';
                    Editable = false;
                }
                field("Sales Person"; "Sales Person")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Sales Person.';
                    Editable = false;
                }
                field("Order No."; "Order No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order No.';
                    Editable = false;
                }
                field("Order Date"; "Order Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Date.';
                    Editable = false;
                }
                field("Shipment Date"; "Shipment Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Shipment Date.';
                    Editable = false;
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                    BlankZero = true;
                    Editable = false;
                }
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Editable = false;
                }
                field("Variant Code"; "Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Variant Code.';
                    Editable = false;
                }
                field("Size Run"; "Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                    Editable = false;
                }
                field(Size; Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                    Editable = false;
                }
                field(Colour; Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                    Editable = false;
                }
                field("Order Season"; "Order Season")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Order Season.';
                    Editable = false;
                }
                field("Commission Entry No."; "Commission Entry No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Commission Entry No.';
                    BlankZero = true;
                    Editable = false;
                }
                field("Agent No."; "Agent No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Agent No.';
                    Editable = false;
                }
                field("Applies to Document Type"; "Applies to Document Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "Applies to Document Type".';
                    Editable = false;
                }
                field("Applies to Document No."; "Applies to Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "Applies to Document No".';
                    Editable = false;
                }
                field("Applies to Document Line No."; "Applies to Document Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the "Applies to Document Line No.".';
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
                ApplicationArea = All;
                Caption = 'Open Source Document';
                Tooltip = 'Open Source Document';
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
        CommissionMgt_GC: Codeunit "BET FN Commission Mgt";
        FontBold_G: Boolean;
        Editable_G: Boolean;
        LinesEditable_G: Boolean;

    [Scope('OnPrem')]
    procedure ControlOnFormat()
    var
        ComCalculationHeader_LT: Record "BET FN Commission Calcu Hdr";
    begin
        if ComCalculationHeader_LT.Get("Document No.") then  // BEDAV USC 14.11.14 IF .. THEN ergänzt
            LinesEditable_G := ComCalculationHeader_LT.Status = ComCalculationHeader_LT.Status::open;

        FontBold_G := Indentation = 0;
        Editable_G := Indentation <> 0;
    end;
}

