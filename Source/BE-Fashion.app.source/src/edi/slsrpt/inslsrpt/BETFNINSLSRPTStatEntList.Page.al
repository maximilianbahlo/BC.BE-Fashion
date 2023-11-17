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
        area(Content)
        {
            repeater(Control1)
            {

                field("Entry No."; Rec."Entry No.")
                {
                    ToolTip = 'Specifies the value of the Entry No. field.';
                }
                field("Statistic Only"; Rec."Statistic Only")
                {
                    ToolTip = 'Specifies the value of the Statistic Only field.';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ToolTip = 'Specifies the value of the Posting Date field.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the value of the Location Code field.';
                }
                field("IN SLSRPT Document No."; Rec."IN SLSRPT Document No.")
                {
                    ToolTip = 'Specifies the value of the Document No. field.';
                }
                field("IN SLSRPT Line No."; Rec."IN SLSRPT Line No.")
                {
                    ToolTip = 'Specifies the value of the Line No. field.';
                }
                field("IN SLSPRT Position No."; Rec."IN SLSPRT Position No.")
                {
                    ToolTip = 'Specifies the value of the Position No. field.';
                }
                field("Destination Document Type"; Rec."Destination Document Type")
                {
                    ToolTip = 'Specifies the value of the Document Type field.';
                }
                field("Destination Document No."; Rec."Destination Document No.")
                {
                    ToolTip = 'Specifies the value of the Document No. field.';
                }
                field("Destination Line No."; Rec."Destination Line No.")
                {
                    ToolTip = 'Specifies the value of the Destination Line No. field.';
                }
                field("Sales Period Beginning"; Rec."Sales Period Beginning")
                {
                    ToolTip = 'Specifies the value of the Sales Period Beginning (int.) field.';
                }
                field("Sales Period End"; Rec."Sales Period End")
                {
                    ToolTip = 'Specifies the value of the Sales Period End (internal) field.';
                }
                field("Sales Quantity"; Rec."Sales Quantity")
                {
                    ToolTip = 'Specifies the value of the Sales Quantity (internal) field.';
                }
                field("Realized Sales Price (LCY)"; Rec."Realized Sales Price (LCY)")
                {
                    ToolTip = 'Specifies the value of the Realized Sales Price (LCY) field.';
                }
                field("Original Sales Price (LCY)"; Rec."Original Sales Price (LCY)")
                {
                    ToolTip = 'Specifies the value of the Original Sales Price (LCY) field.';
                }
                field("Discount Amount Gross (LCY)"; Rec."Discount Amount Gross (LCY)")
                {
                    ToolTip = 'Specifies the value of the Discount Amount Gross (LCY) field.';
                }
                field("Amount Gross (LCY)"; Rec."Amount Gross (LCY)")
                {
                    ToolTip = 'Specifies the value of the Amount Gross (LCY) field.';
                }
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the value of the Item No. field.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the value of the Variant Code field.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ToolTip = 'Specifies the value of the Size Run Code field.';
                }
                field(Size; Rec.Size)
                {
                    ToolTip = 'Specifies the value of the Size field.';
                }
                field(Colour; Rec.Colour)
                {
                    ToolTip = 'Specifies the value of the Colour Code field.';
                }
                field(EAN; Rec.EAN)
                {
                    ToolTip = 'Specifies the value of the EAN Code field.';
                }
                field("Item Layout"; Rec."Item Layout")
                {
                    ToolTip = 'Specifies the value of the Item Layout field.';
                }
                field("Sell-to Customer No."; Rec."Sell-to Customer No.")
                {
                    ToolTip = 'Specifies the value of the Sell-to Customer No. field.';
                }
                field("Bill-to Customer No."; Rec."Bill-to Customer No.")
                {
                    ToolTip = 'Specifies the value of the Bill-to Customer No. field.';
                }
                field("Currency Code"; Rec."Currency Code")
                {
                    ToolTip = 'Specifies the value of the Currency Code field.';
                }
                field("Realized Sales Price"; Rec."Realized Sales Price")
                {
                    ToolTip = 'Specifies the value of the Realized Sales Price field.';
                }
                field("Original Sales Price"; Rec."Original Sales Price")
                {
                    ToolTip = 'Specifies the value of the Original Sales Price field.';
                }
                field("Currency Factor"; Rec."Currency Factor")
                {
                    ToolTip = 'Specifies the value of the Currency Factor field.';
                }
                field(Canceled; Rec.Canceled)
                {
                    ToolTip = 'Specifies the value of the Canceled for BI field.';
                }
                field("Cancel User"; Rec."Cancel User")
                {
                    ToolTip = 'Specifies the value of the Canceled (User) field.';
                }
                field("Cancel Date"; Rec."Cancel Date")
                {
                    ToolTip = 'Specifies the value of the Canceled (Date) field.';
                }
                field("Cancel Time"; Rec."Cancel Time")
                {
                    ToolTip = 'Specifies the value of the Canceled (Time) field.';
                }
            }
        }
    }
}