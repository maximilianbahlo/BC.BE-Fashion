page 5407762 "EDI Item Information"
{
    Caption = 'EDI Item Information';
    PageType = CardPart;
    SourceTable = EAN;

    layout
    {
        area(content)
        {
            field("Code"; Code)
            {
                Caption = 'Code';
            }
            field("Item No."; "Item No.")
            {
                Visible = false;
            }
            field("Vendor No."; "Vendor No.")
            {
            }
            field("Vendor Item No."; "Vendor Item No.")
            {
                Visible = false;
            }
            field("Item Category Code"; Item_GT."Item Category Code")
            {
                Caption = 'Item Category';
                TableRelation = "Item Category".Code;
            }
            field("Item_GT.Brand"; Item_GT.Brand)
            {
                Caption = 'Brand';
                TableRelation = "Brands Assigned"."Brand Code" WHERE("Vendor No." = FIELD("Vendor No."));
            }
            field("Size Run"; ItemVariant_GT."Size Run")
            {
                Caption = 'Size Run';
            }
            field("ItemVariant_GT.Size"; ItemVariant_GT.Size)
            {
                Caption = 'Size';
            }
            field("ItemVariant_GT.Colour"; ItemVariant_GT.Colour)
            {
                Caption = 'Colour Code';
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        if ItemVariant_GT.Get("Item No.", "Variant Code") then;
        if Item_GT.Get("Item No.") then;
    end;

    var
        ItemVariant_GT: Record "Item Variant";
        Item_GT: Record Item;
}

