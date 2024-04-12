/// <summary>
/// [store-manager]
/// </summary>
page 5407573 "BET FN Mob Return Order Sub"
{
    PageType = ListPart;
    ApplicationArea = All;
    UsageCategory = None;
    SourceTable = "Purchase Line";
    Caption = 'Purchase Lines';
    Editable = false;

    ObsoleteState = Pending;
    ObsoleteTag = '22.2';
    ObsoleteReason = '#26273 Pending removal - page will be replaced by Scan Check Page.';

    layout
    {
        area(Content)
        {
            repeater(Lines)
            {
                field(" No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("Vendor Item No."; Rec."Vendor Item No.")
                {
                    ToolTip = 'Specifies the Vendor Item No.';
                    Visible = false;
                }
                field("BET FN Vendor Item No."; Rec."BET FN Vendor Item No.")
                {
                    ToolTip = 'Specifies the Vendor Item No.';

                    ObsoleteState = Pending;
                    ObsoleteReason = '#25694 Pending removal - field will be removed in future updates. Use field "Vendor Item No." instead.';
                    ObsoleteTag = '21.4';
                    Visible = false;
                    Enabled = false;
                }
                field("BET FN No 2"; Rec."BET FN No 2")
                {
                    ToolTip = 'Specifies the No. 2.';
                    Visible = false;
                }
                field("BET FN Colour"; Rec."BET FN Colour")
                {
                    ToolTip = 'Specifies the Colour.';
                }
                field("BET FN Colour Description"; Rec."BET FN Colour Description")
                {
                    ToolTip = 'Specifies the Colour Description.';
                }
                field("BET FN Size Run"; Rec."BET FN Size Run")
                {
                    ToolTip = 'Specifies the Size Run.';
                }
                field("BET FN Size"; Rec."BET FN Size")
                {
                    ToolTip = 'Specifies the Size.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the Quantity.';
                }
                field("Return Reason Code"; Rec."Return Reason Code")
                {
                    ToolTip = 'Specifies the code explaining why the item was returned.';
                }
                field("BET FN Cancel Reason Code"; Rec."BET FN Cancel Reason Code")
                {
                    ToolTip = 'Specifies the Cancel Reason Code.';
                    Visible = false;
                }
                field("Return Qty. to Ship"; Rec."Return Qty. to Ship")
                {
                    ToolTip = 'Specifies the quantity of items that remains to be shipped.';
                }
                field("Return Qty. to Invoice"; Rec."Qty. to Invoice")
                {
                    ToolTip = 'Specifies the quantity of items that remains to invoice.';
                    Visible = false;
                }
                field(Amount; Rec.Amount)
                {
                    ToolTip = 'Specifies the sum of amounts in the Line Amount field on the purchase order lines.';
                }
                field("BET FN EAN Code"; Rec."BET FN EAN Code")
                {
                    ToolTip = 'Specifies the EAN Code.';
                }
                field("Location Code"; Rec."Location Code")
                {
                    ToolTip = 'Specifies the Location Code.';
                    Visible = false;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the Item Variant Code.';
                    Visible = false;
                }
            }
        }
    }
}