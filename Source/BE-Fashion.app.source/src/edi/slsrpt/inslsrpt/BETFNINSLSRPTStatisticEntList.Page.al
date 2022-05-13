page 5079338 "BET FN IN SLSRPT Stat Ent List"
{
    ApplicationArea = All;
    Caption = 'IN SLSRPT Statistic Entries';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN IN SLSRPT Statistic Ent";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {

                field("Entry No."; Rec."Entry No.")
                {
                    ToolTip = 'Specifies the value of the Entry No. field.';
                    ApplicationArea = All;
                }
                field("Statistic Only"; Rec."Statistic Only")
                {
                    ToolTip = 'Specifies the value of the Statistic Only field.';
                    ApplicationArea = All;
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ToolTip = 'Specifies the value of the Posting Date field.';
                    ApplicationArea = All;
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the value of the Location Code field.';
                    ApplicationArea = All;
                }
                field("IN SLSRPT Document No."; Rec."IN SLSRPT Document No.")
                {
                    ToolTip = 'Specifies the value of the Document No. field.';
                    ApplicationArea = All;
                }
                field("IN SLSRPT Line No."; Rec."IN SLSRPT Line No.")
                {
                    ToolTip = 'Specifies the value of the Line No. field.';
                    ApplicationArea = All;
                }
                field("IN SLSPRT Position No."; Rec."IN SLSPRT Position No.")
                {
                    ToolTip = 'Specifies the value of the Position No. field.';
                    ApplicationArea = All;
                }
                field("Destination Document Type"; Rec."Destination Document Type")
                {
                    ToolTip = 'Specifies the value of the Document Type field.';
                    ApplicationArea = All;
                }
                field("Destination Document No."; Rec."Destination Document No.")
                {
                    ToolTip = 'Specifies the value of the Document No. field.';
                    ApplicationArea = All;
                }
                field("Destination Line No."; Rec."Destination Line No.")
                {
                    ToolTip = 'Specifies the value of the Destination Line No. field.';
                    ApplicationArea = All;
                }
                field("Sales Period Beginning"; Rec."Sales Period Beginning")
                {
                    ToolTip = 'Specifies the value of the Sales Period Beginning (int.) field.';
                    ApplicationArea = All;
                }
                field("Sales Period End"; Rec."Sales Period End")
                {
                    ToolTip = 'Specifies the value of the Sales Period End (internal) field.';
                    ApplicationArea = All;
                }
                field("Sales Quantity"; Rec."Sales Quantity")
                {
                    ToolTip = 'Specifies the value of the Sales Quantity (internal) field.';
                    ApplicationArea = All;
                }
                field("Realized Sales Price (LCY)"; Rec."Realized Sales Price (LCY)")
                {
                    ToolTip = 'Specifies the value of the Realized Sales Price (LCY) field.';
                    ApplicationArea = All;
                }
                field("Original Sales Price (LCY)"; Rec."Original Sales Price (LCY)")
                {
                    ToolTip = 'Specifies the value of the Original Sales Price (LCY) field.';
                    ApplicationArea = All;
                }
                field("Discount Amount Gross (LCY)"; Rec."Discount Amount Gross (LCY)")
                {
                    ToolTip = 'Specifies the value of the Discount Amount Gross (LCY) field.';
                    ApplicationArea = All;
                }
                field("Amount Gross (LCY)"; Rec."Amount Gross (LCY)")
                {
                    ToolTip = 'Specifies the value of the Amount Gross (LCY) field.';
                    ApplicationArea = All;
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the value of the Item No. field.';
                    ApplicationArea = All;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the value of the Variant Code field.';
                    ApplicationArea = All;
                }
                field("Size Run"; Rec."Size Run")
                {
                    ToolTip = 'Specifies the value of the Size Run Code field.';
                    ApplicationArea = All;
                }
                field(Size; Rec.Size)
                {
                    ToolTip = 'Specifies the value of the Size field.';
                    ApplicationArea = All;
                }
                field(Colour; Rec.Colour)
                {
                    ToolTip = 'Specifies the value of the Colour Code field.';
                    ApplicationArea = All;
                }
                field(EAN; Rec.EAN)
                {
                    ToolTip = 'Specifies the value of the EAN Code field.';
                    ApplicationArea = All;
                }
                field("Item Layout"; Rec."Item Layout")
                {
                    ToolTip = 'Specifies the value of the Item Layout field.';
                    ApplicationArea = All;
                }
                field("Sell-to Customer No."; Rec."Sell-to Customer No.")
                {
                    ToolTip = 'Specifies the value of the Sell-to Customer No. field.';
                    ApplicationArea = All;
                }
                field("Bill-to Customer No."; Rec."Bill-to Customer No.")
                {
                    ToolTip = 'Specifies the value of the Bill-to Customer No. field.';
                    ApplicationArea = All;
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    ToolTip = 'Specifies the value of the Currency Code field.';
                    ApplicationArea = All;
                }
                field("Realized Sales Price"; Rec."Realized Sales Price")
                {
                    ToolTip = 'Specifies the value of the Realized Sales Price field.';
                    ApplicationArea = All;
                }
                field("Original Sales Price"; Rec."Original Sales Price")
                {
                    ToolTip = 'Specifies the value of the Original Sales Price field.';
                    ApplicationArea = All;
                }
                field("Currency Factor"; Rec."Currency Factor")
                {
                    ToolTip = 'Specifies the value of the Currency Factor field.';
                    ApplicationArea = All;
                }
                field(Canceled; Rec.Canceled)
                {
                    ToolTip = 'Specifies the value of the Canceled for BI field.';
                    ApplicationArea = All;
                }
                field("Cancel User"; Rec."Cancel User")
                {
                    ToolTip = 'Specifies the value of the Canceled (User) field.';
                    ApplicationArea = All;
                }
                field("Cancel Date"; Rec."Cancel Date")
                {
                    ToolTip = 'Specifies the value of the Canceled (Date) field.';
                    ApplicationArea = All;
                }
                field("Cancel Time"; Rec."Cancel Time")
                {
                    ToolTip = 'Specifies the value of the Canceled (Time()) field.';
                    ApplicationArea = All;
                }
            }
        }
    }
}