page 5407848 "BET FN EDI GTIN Information"
{
    Caption = 'EDI GTIN Information';
    PageType = CardPart;
    SourceTable = "Item Reference";
    ApplicationArea = All;
    Extensible = true;
    Editable = false;
    Permissions = tabledata "Item" = r,
                      tabledata "Item Variant" = r;

    layout
    {
        area(Content)
        {
            field("Code"; Rec."Reference No.")
            {
                Caption = 'GTIN', Locked = true;
                ToolTip = 'Specifies the GTIN.';
            }
            field("Item No."; Rec."Item No.")
            {
                Visible = false;
                ToolTip = 'Specifies the Item No.';
            }
            field("Vendor No."; Item."Vendor No.")
            {
                ToolTip = 'Specifies the Vendor No.';
                Caption = 'Vendor No.';
                TableRelation = Vendor."No.";
            }
            field("Vendor Item No. 50"; Item."Vendor Item No.")
            {
                Visible = false;
                ToolTip = 'Specifies the Vendor Item No.';
                Caption = 'Vendor Item No.';

            }
            field("Item Category Code"; Item."Item Category Code")
            {
                ToolTip = 'Specifies the Item Category Code.';
                Caption = 'Item Category Code';
                TableRelation = "Item Category".Code;
            }
            field("Item_GT.Brand"; Item."BET FN Brand")
            {
                Caption = 'Brand Code';
            }
            field("BET FN Colour Code"; Rec."BET FN Colour")
            {
            }
            field("BET FN Size Run"; Rec."BET FN Size Run")
            {
            }
            field("BET FN Size"; Rec."BET FN Size")
            {
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        if ItemVariant.Get(Rec."Item No.", Rec."Variant Code") then;

        if Item.Get(Rec."Item No.") then;
    end;

    var
        Item: Record Item;
        ItemVariant: Record "Item Variant";
}