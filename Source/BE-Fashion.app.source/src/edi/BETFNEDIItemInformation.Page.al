/// <summary>
/// [edi]
/// Modules: 
/// </summary>
page 5407762 "BET FN EDI Item Information"
{
    Caption = 'EDI Item Information';
    PageType = CardPart;
    SourceTable = "BET FN EAN";
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            field("Code"; Rec.Code)
            {
                ToolTip = 'Specifies the Code.';
                Caption = 'Code';
            }
            field("Item No."; Rec."Item No.")
            {
                ToolTip = 'Specifies the Item No.';
                Visible = false;
            }
            field("Vendor No."; Rec."Vendor No.")
            {
                ToolTip = 'Specifies the Vendor No.';
            }
            field("Vendor Item No."; Rec."Vendor Item No.")
            {
                ToolTip = 'Specifies the Vendor Item No.';
                Visible = false;
                Enabled = false;
                ObsoleteState = Pending;
                ObsoleteReason = '#29271 Pending removal - field will be replaced with field Vendor Item No 50';
                ObsoleteTag = '23.1';
            }
            field("Vendor Item No. 50"; Rec."Vendor Item No. 50")
            {
                ToolTip = 'Specifies the Vendor Item No.';
                Visible = false;
            }
            field("Item Category Code"; Item_GT."Item Category Code")
            {
                ToolTip = 'Specifies the Item Category Code.';
                Caption = 'Item Category Code';
                TableRelation = "Item Category".Code;
            }
            field("Item_GT.Brand"; Item_GT."BET FN Brand")
            {
                ToolTip = 'Specifies the Brand.';
                Caption = 'Brand Code';
                TableRelation = "BET FN Brands Assigned"."Brand Code" where("Vendor No." = field("Vendor No."));
            }
            field("Size Run"; ItemVariant_GT."BET FN Size Run")
            {
                ToolTip = 'Specifies the Size Run.';
                Caption = 'Size Run Code';
            }
            field("ItemVariant_GT.Size"; ItemVariant_GT."BET FN Size")
            {
                ToolTip = 'Specifies the Size.';
                Caption = 'Size Code';
            }
            field("ItemVariant_GT.Colour"; ItemVariant_GT."BET FN Colour")
            {
                ToolTip = 'Specifies the Colour.';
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
        Item_GT: Record Item;
        ItemVariant_GT: Record "Item Variant";
}