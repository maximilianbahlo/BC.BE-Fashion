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
    SourceTableView = sorting("Source Document Type", "Source Document No.", "Source Document Line No.");
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Lines)
            {
                Caption = 'Lines';
                Editable = LinesEditable_G;
                IndentationColumn = Rec.Indentation;
                //The GridLayout property is only supported on controls of type Grid
                //GridLayout = Columns;
                ShowAsTree = true;
                field("Source Document No."; Rec."Source Document No.")
                {
                    ToolTip = 'Specifies the Source Document No.';
                    Editable = false;
                    Style = Strong;
                    StyleExpr = FontBold_G;
                }
                field("Source Document Type"; Rec."Source Document Type")
                {
                    ToolTip = 'Specifies the Source Document Type.';
                    Editable = false;
                }
                field("Source Document Line No."; Rec."Source Document Line No.")
                {
                    ToolTip = 'Specifies the Source Document Line No.';
                    Editable = false;
                }
                field("Currency Code (Document)"; Rec."Currency Code (Document)")
                {
                    ToolTip = 'Specifies the Currency Code (Document).';
                    Editable = false;
                }
                field(Amount; Rec.Amount)
                {
                    ToolTip = 'Specifies the Amount.';
                    Editable = false;
                }
                field("Amount (LCY)"; Rec."Amount (LCY)")
                {
                    ToolTip = 'Specifies the Amount (LCY).';
                    Editable = false;
                }
                field("Amount Including VAT"; Rec."Amount Including VAT")
                {
                    ToolTip = 'Specifies the Amount Including VAT.';
                    Editable = false;
                }
                field("Amount Including VAT (LCY)"; Rec."Amount Including VAT (LCY)")
                {
                    ToolTip = 'Specifies the Amount Including VAT (LCY).';
                    Editable = false;
                }
                field("Discount Amount"; Rec."Discount Amount")
                {
                    ToolTip = 'Specifies the Discount Amount.';
                    Editable = false;
                }
                field("Discount Amount (LCY)"; Rec."Discount Amount (LCY)")
                {
                    ToolTip = 'Specifies the Discount Amount (LCY).';
                    Editable = false;
                }
                field("Discount Amount incl. VAT"; Rec."Discount Amount incl. VAT")
                {
                    ToolTip = 'Specifies the Discount Amount incl. VAT.';
                    Editable = false;
                    Visible = false;
                }
                field("Disc. Amount incl. VAT (LCY)"; Rec."Disc. Amount incl. VAT (LCY)")
                {
                    ToolTip = 'Specifies the Disc. Amount incl. VAT (LCY).';
                    Editable = false;
                    Visible = false;
                }
                field("Base Amount"; Rec."Base Amount")
                {
                    ToolTip = 'Specifies the Base Amount.';
                    Editable = Editable_G;
                }
                field("Base Amount (LCY)"; Rec."Base Amount (LCY)")
                {
                    ToolTip = 'Specifies the Base Amount (LCY).';
                    Editable = Editable_G;
                }
                field("Cash Discount Regarded"; Rec."Cash Discount Regarded")
                {
                    ToolTip = 'Specifies the Cash Discount Regarded.';
                    Editable = false;
                }
                field("Commission %"; Rec."Commission %")
                {
                    ToolTip = 'Specifies the Commission %.';
                    Editable = Editable_G;
                }
                field("Commission Code"; Rec."Commission Code")
                {
                    ToolTip = 'Specifies the Commission Code.';
                    Editable = false;
                }
                field("Commission Allowed"; Rec."Commission Allowed")
                {
                    ToolTip = 'Specifies the Commission Allowed.';
                }
                field("Manual Commission"; Rec."Manual Commission")
                {
                    ToolTip = 'Specifies the Manual Commission.';
                    Editable = false;
                }
                field("No Commission % found"; Rec."No Commission % found")
                {
                    ToolTip = 'Specifies the No Commission % found.';
                    Editable = false;
                }
                field("Commission (Document)"; Rec."Commission (Document)")
                {
                    ToolTip = 'Specifies the Commission (Document).';
                    Editable = false;
                }
                field("Commission (LCY)"; Rec."Commission (LCY)")
                {
                    ToolTip = 'Specifies the Commission (LCY).';
                    Editable = false;
                }
                field("Commission (Agent)"; Rec."Commission (Agent)")
                {
                    ToolTip = 'Specifies the Commission (Agent).';
                    Editable = false;
                }
                field("Original Commission %"; Rec."Original Commission %")
                {
                    ToolTip = 'Specifies the Original Commission %.';
                    Visible = false;
                }
                field("Original Commission Code"; Rec."Original Commission Code")
                {
                    ToolTip = 'Specifies the Original Commission Code.';
                    Visible = false;
                }
                field("Original Base Amount"; Rec."Original Base Amount")
                {
                    ToolTip = 'Specifies the Original Base Amount.';
                    Visible = false;
                }
                field("Original Base Amount (LCY)"; Rec."Original Base Amount (LCY)")
                {
                    ToolTip = 'Specifies the Original Base Amount (LCY).';
                    Visible = false;
                }
                field(Paid; Rec.Paid)
                {
                    ToolTip = 'Specifies if Paid.';
                    Editable = false;
                }
                field("Paid on"; Rec."Paid on")
                {
                    ToolTip = 'Specifies the payment date.';
                    Editable = false;
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                    Editable = false;
                }
                field("Sell-to Customer No."; Rec."Sell-to Customer No.")
                {
                    ToolTip = 'Specifies the Sell-to Customer No.';
                    Editable = false;
                }
                field("Bill-to Customer No."; Rec."Bill-to Customer No.")
                {
                    ToolTip = 'Specifies the Bill-to Customer No.';
                    Editable = false;
                }
                field("Sell-to Customer Name"; Rec."Sell-to Customer Name")
                {
                    ToolTip = 'Specifies the Sell-to Customer Name.';
                    Editable = false;
                }
                field("Currency Factor (Agent)"; Rec."Currency Factor (Agent)")
                {
                    ToolTip = 'Specifies the Currency Factor (Agent).';
                    Editable = false;
                }
                field("Currency Factor (Document)"; Rec."Currency Factor (Document)")
                {
                    ToolTip = 'Specifies the Currency Factor (Document).';
                    Editable = false;
                }
                field("Source Doc. Posting Date"; Rec."Source Doc. Posting Date")
                {
                    ToolTip = 'Specifies the Source Doc. Posting Date.';
                    Editable = false;
                }
                field("Sales Person"; Rec."Sales Person")
                {
                    ToolTip = 'Specifies the Sales Person.';
                    Editable = false;
                }
                field("Order No."; Rec."Order No.")
                {
                    ToolTip = 'Specifies the Order No.';
                    Editable = false;
                }
                field("Order Date"; Rec."Order Date")
                {
                    ToolTip = 'Specifies the Order Date.';
                    Editable = false;
                }
                field("Shipment Date"; Rec."Shipment Date")
                {
                    ToolTip = 'Specifies the Shipment Date.';
                    Editable = false;
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the Quantity.';
                    BlankZero = true;
                    Editable = false;
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                    Editable = false;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the Item Variant Code.';
                    Editable = false;
                }
                field("Size Run"; Rec."Size Run")
                {
                    ToolTip = 'Specifies the Size Run.';
                    Editable = false;
                }
                field(Size; Rec.Size)
                {
                    ToolTip = 'Specifies the Size.';
                    Editable = false;
                }
                field(Colour; Rec.Colour)
                {
                    ToolTip = 'Specifies the Colour.';
                    Editable = false;
                }
                field("Order Season"; Rec."Order Season")
                {
                    ToolTip = 'Specifies the Order Season.';
                    Editable = false;
                }
                field("Commission Entry No."; Rec."Commission Entry No.")
                {
                    ToolTip = 'Specifies the Commission Entry No.';
                    BlankZero = true;
                    Editable = false;
                }
                field("Agent No."; Rec."Agent No.")
                {
                    ToolTip = 'Specifies the Agent No.';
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
                    ToolTip = 'Specifies the "Applies to Document Line No.".';
                    Editable = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Open Source Document")
            {
                Caption = 'Open Source Document';
                ToolTip = 'Open Source Document';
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
        Editable_G: Boolean;
        FontBold_G: Boolean;
        LinesEditable_G: Boolean;

    /// <summary>
    /// ControlOnFormat.
    /// </summary>
    procedure ControlOnFormat()
    var
        ComCalculationHeader_LT: Record "BET FN Commission Calcu Hdr";
    begin
        if ComCalculationHeader_LT.Get(Rec."Document No.") then  // BEDAV USC 14.11.14 if .. then ergänzt
            LinesEditable_G := ComCalculationHeader_LT.Status = ComCalculationHeader_LT.Status::open;

        FontBold_G := Rec.Indentation = 0;
        Editable_G := Rec.Indentation <> 0;
    end;
}

