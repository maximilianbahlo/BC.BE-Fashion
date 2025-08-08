/// <summary>
/// [store-manager]
/// Modules: 
/// </summary>
page 5407548 "BET FN Mob. Transf. Order Sub"
{
    PageType = ListPart;
    ApplicationArea = All;
    UsageCategory = None;
    SourceTable = "Transfer Line";
    Caption = 'Transfer Lines';
    Editable = false;
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Lines)
            {
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the number of the item that is transferred.';

                }
                field("BET FN Item No 2"; Rec."BET FN Item No 2")
                {
                    Visible = false;
                }
                field("BET FN Colour"; Rec."BET FN Colour")
                {
                }
                field("BET FN Size Run"; Rec."BET FN Size Run")
                {
                }
                field("BET FN Size"; Rec."BET FN Size")
                {
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the quantity of the item that will be processed as the document stipulates.';
                }
                field("Qty. to Ship"; Rec."Qty. to Ship")
                {
                    ToolTip = 'Specifies the quantity of items that remain to be shipped.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies a description of the item.';
                }
                field("BET FN EAN Code"; Rec."BET FN EAN Code")
                {
                    ObsoleteReason = '#32558 replaced by BET FN GTIN Code. Switch to the new field immediately.';
                    ObsoleteState = Pending;
                    ObsoleteTag = '26.3';
                }
                field("BET FN GTIN Code"; Rec."BET FN GTIN Code")
                {
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the variant of the item on the line.';
                    Visible = false;
                }
            }
        }
    }
}