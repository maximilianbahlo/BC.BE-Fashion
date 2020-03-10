page 5407838 "Purchase Component Lines List"
{
    Caption = 'Purchase Component Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "Purchase Component Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Item No."; "Item No.")
                {
                }
                field("Item No. 2"; "Item No. 2")
                {
                }
                field(Description; Description)
                {
                }
                field("Variant Code"; "Variant Code")
                {
                    Visible = false;
                }
                field("Component Buy-from Vendor No."; "Component Buy-from Vendor No.")
                {
                    Visible = false;
                }
                field("Unit of Measure Code"; "Unit of Measure Code")
                {
                }
                field("Qty. per Unit of Measure"; "Qty. per Unit of Measure")
                {
                    Visible = false;
                }
                field("Colour Code"; "Colour Code")
                {
                }
                field("Size Run"; "Size Run")
                {
                }
                field(Size; Size)
                {
                }
                field("Ident Numbers Type"; "Ident Numbers Type")
                {
                    Visible = false;
                }
                field("Purchase Quantity"; "Purchase Quantity")
                {
                }
                field("Component Quantity"; "Component Quantity")
                {
                }
                field(Quantity; Quantity)
                {
                }
                field("Outstanding Quantity"; "Outstanding Quantity")
                {
                }
                field("Quantity Provided"; "Quantity Provided")
                {
                }
                field("Canceled Qty. to Provide"; "Canceled Qty. to Provide")
                {
                }
                field("Consumed Quantity"; "Consumed Quantity")
                {
                }
                field("Quantity Provided not Consumed"; "Quantity Provided not Consumed")
                {
                }
                field("Purchase Outstanding Qty."; "Purchase Outstanding Qty.")
                {
                }
                field("Purchase Quantity (Base)"; "Purchase Quantity (Base)")
                {
                    Visible = false;
                }
                field("Component Quantity (Base)"; "Component Quantity (Base)")
                {
                    Visible = false;
                }
                field("Quantity (Base)"; "Quantity (Base)")
                {
                    Visible = false;
                }
                field("Outstanding Quantity (Base)"; "Outstanding Quantity (Base)")
                {
                    Visible = false;
                }
                field("Quantity Provided (Base)"; "Quantity Provided (Base)")
                {
                    Visible = false;
                }
                field("Cancel. Qty. to Provide (Base)"; "Cancel. Qty. to Provide (Base)")
                {
                    Visible = false;
                }
                field("Consumed Quantity (Base)"; "Consumed Quantity (Base)")
                {
                    Visible = false;
                }
                field("Qty. Prov. not Consumed (Base)"; "Qty. Prov. not Consumed (Base)")
                {
                    Visible = false;
                }
                field("Purch. Outstanding Qty. (Base)"; "Purch. Outstanding Qty. (Base)")
                {
                    Visible = false;
                }
                field("Component Location Code"; "Component Location Code")
                {
                    Visible = false;
                }
                field("Vendor Component Location Code"; "Vendor Component Location Code")
                {
                    Visible = false;
                }
                field("In Providing Document"; "In Providing Document")
                {
                }
                field("Unit Cost (LCY)"; "Unit Cost (LCY)")
                {
                }
                field("Unit Amount (LCY)"; "Unit Amount (LCY)")
                {
                }
                field("Outstanding Unit Amount (LCY)"; "Outstanding Unit Amount (LCY)")
                {
                }
                field("Unit Cost last Invoice (LCY)"; "Unit Cost last Invoice (LCY)")
                {
                    Visible = false;
                }
                field("Unit Amount last Invoice (LCY)"; "Unit Amount last Invoice (LCY)")
                {
                    Visible = false;
                }
                field("Manual changed"; "Manual changed")
                {
                }
                field("Manual Created"; "Manual Created")
                {
                }
                field("Production BOM No."; "Production BOM No.")
                {
                    Visible = false;
                }
                field("Production BOM Version Code"; "Production BOM Version Code")
                {
                    Visible = false;
                }
                field("Production BOM Line No."; "Production BOM Line No.")
                {
                    Visible = false;
                }
            }
        }
    }

    actions
    {
    }
}

