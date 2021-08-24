#if ONPREM
/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407762 "BET FN EDI Item Information"
{
    Caption = 'EDI Item Information';
    PageType = CardPart;
    SourceTable = "BET FN EAN";

    layout
    {
        area(content)
        {
            field("Code"; Rec.Code)
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Code.';
                Caption = 'Code';
            }
            field("Item No."; Rec."Item No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Item No.';
                Visible = false;
            }
            field("Vendor No."; Rec."Vendor No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Vendor No.';
            }
            field("Vendor Item No."; Rec."Vendor Item No.")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Vendor Item No.';
                Visible = false;
            }
            field("Item Category Code"; Item_GT."Item Category Code")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Item Category Code.';
                Caption = 'Item Category Code';
                TableRelation = "Item Category".Code;
            }
            field("Item_GT.Brand"; Item_GT."BET FN Brand")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Brand.';
                Caption = 'Brand Code';
                TableRelation = "BET FN Brands Assigned"."Brand Code" WHERE("Vendor No." = FIELD("Vendor No."));
            }
            field("Size Run"; ItemVariant_GT."BET FN Size Run")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size Run.';
                Caption = 'Size Run Code';
            }
            field("ItemVariant_GT.Size"; ItemVariant_GT."BET FN Size")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Size.';
                Caption = 'Size Code';
            }
            field("ItemVariant_GT.Colour"; ItemVariant_GT."BET FN Colour")
            {
                ApplicationArea = All;
                Tooltip = 'Specifies the Colour.';
                Caption = 'Colour Code';
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        if ItemVariant_GT.Get(Rec."Item No.", Rec."Variant Code") then;
        if Item_GT.Get(Rec."Item No.") then;
    end;

    var
        ItemVariant_GT: Record "Item Variant";
        Item_GT: Record Item;
}
#endif