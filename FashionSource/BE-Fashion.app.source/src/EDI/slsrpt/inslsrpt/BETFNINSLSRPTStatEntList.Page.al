page 5079338 "BET FN IN SLSRPT Stat Ent List"
{
    AccessByPermission = tabledata "BET FN EDI Setup" = r;
    ApplicationArea = All;
    Caption = 'IN SLSRPT Statistic Entries';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN IN SLSRPT Statistic Ent";
    UsageCategory = Lists;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Control1)
            {

                field("Entry No."; Rec."Entry No.")
                {
                }
                field("Statistic Only"; Rec."Statistic Only")
                {
                }
                field("Posting Date"; Rec."Posting Date")
                {
                }
                field("Location Code"; Rec."Location Code")
                {
                }
                field("IN SLSRPT Document No."; Rec."IN SLSRPT Document No.")
                {
                }
                field("IN SLSRPT Line No."; Rec."IN SLSRPT Line No.")
                {
                }
                field("IN SLSPRT Position No."; Rec."IN SLSPRT Position No.")
                {
                }
                field("Destination Document Type"; Rec."Destination Document Type")
                {
                }
                field("Destination Document No."; Rec."Destination Document No.")
                {
                }
                field("Destination Line No."; Rec."Destination Line No.")
                {
                }
                field("Sales Period Beginning"; Rec."Sales Period Beginning")
                {
                }
                field("Sales Period End"; Rec."Sales Period End")
                {
                }
                field("Sales Quantity"; Rec."Sales Quantity")
                {
                }
                field("Realized Sales Price (LCY)"; Rec."Realized Sales Price (LCY)")
                {
                }
                field("Original Sales Price (LCY)"; Rec."Original Sales Price (LCY)")
                {
                }
                field("Discount Amount Gross (LCY)"; Rec."Discount Amount Gross (LCY)")
                {
                }
                field("Amount Gross (LCY)"; Rec."Amount Gross (LCY)")
                {
                }
                field("Item No."; Rec."Item No.")
                {
                }
                field("Variant Code"; Rec."Variant Code")
                {
                }
                field("Size Run"; Rec."Size Run")
                {
                }
                field(Size; Rec.Size)
                {
                }
                field(Colour; Rec.Colour)
                {
                }
                field(EAN; Rec.EAN)
                {
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Replaced by GTIN. Swtich to the new field Immediately.';
                    ObsoleteTag = '26.3';
                    Visible = false;
                }
                field(GTIN; Rec.GTIN)
                {
                }
                field("Item Layout"; Rec."Item Layout")
                {
                }
                field("Sell-to Customer No."; Rec."Sell-to Customer No.")
                {
                }
                field("Bill-to Customer No."; Rec."Bill-to Customer No.")
                {
                }
                field("Currency Code"; Rec."Currency Code")
                {
                }
                field("Realized Sales Price"; Rec."Realized Sales Price")
                {
                }
                field("Original Sales Price"; Rec."Original Sales Price")
                {
                }
                field("Currency Factor"; Rec."Currency Factor")
                {
                }
                field(Canceled; Rec.Canceled)
                {
                }
                field("Cancel User"; Rec."Cancel User")
                {
                }
                field("Cancel Date"; Rec."Cancel Date")
                {
                }
                field("Cancel Time"; Rec."Cancel Time")
                {
                }
            }
        }
    }
}