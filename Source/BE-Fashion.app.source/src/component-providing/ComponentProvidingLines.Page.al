page 5407837 "Component Providing Lines"
{
    Caption = 'Component Providing Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Component Providing Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Document No."; "Document No.")
                {
                }
                field("Line No."; "Line No.")
                {
                    Visible = false;
                }
                field("Item No."; "Item No.")
                {
                }
                field("Item No. 2"; "Item No. 2")
                {
                }
                field(Description; Description)
                {
                }
                field("Description 2"; "Description 2")
                {
                    Visible = false;
                }
                field("Component Base Unit of Measure"; "Component Base Unit of Measure")
                {
                }
                field("Ident Numbers Type"; "Ident Numbers Type")
                {
                    Visible = false;
                }
                field("Variant Code"; "Variant Code")
                {
                    Visible = false;
                }
                field("Size Run"; "Size Run")
                {
                }
                field(Size; Size)
                {
                }
                field(Colour; Colour)
                {
                }
                field("Colour Description"; "Colour Description")
                {
                }
                field("Quantity Reqiured (Base)"; "Quantity Reqiured (Base)")
                {
                }
                field("Inv. Qty. Comp. Loc. (Base)"; "Inv. Qty. Comp. Loc. (Base)")
                {
                }
                field("Inv.Qty. Vend. Location (Base)"; "Inv.Qty. Vend. Location (Base)")
                {
                }
                field("Qty. in Transf (Vendor) (Base)"; "Qty. in Transf (Vendor) (Base)")
                {
                }
                field("Avail. Qty. (Vendor) (Base)"; "Avail. Qty. (Vendor) (Base)")
                {
                }
                field("Quantity to Provide (Base)"; "Quantity to Provide (Base)")
                {
                }
                field("Quantity to Transfer (Base)"; "Quantity to Transfer (Base)")
                {
                }
                field("Quantity Provided (Base)"; "Quantity Provided (Base)")
                {
                }
                field("Providing Registered"; "Providing Registered")
                {
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            action(Card)
            {
                Caption = 'Card';
                Image = View;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                RunObject = Page "Component Providing Card";
                RunPageLink = "No." = FIELD("Document No.");
            }
        }
    }
}

