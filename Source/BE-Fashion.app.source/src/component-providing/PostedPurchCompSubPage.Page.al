page 5407836 "Posted Purch. Comp. SubPage"
{
    // beterna MTH 25.07.18 KBS

    Caption = 'Component Line';
    Editable = false;
    PageType = ListPart;
    SourceTable = "Posted Purchase Component Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Item No."; "Item No.")
                {
                    Editable = "Manual Created";
                }
                field("Variant Code"; "Variant Code")
                {
                    Editable = "Manual Created";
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
                field("Purchase Quantity"; "Purchase Quantity")
                {
                    Editable = false;
                }
                field("Component Quantity"; "Component Quantity")
                {
                }
                field(Quantity; Quantity)
                {
                }
                field("Quantity Provided"; "Quantity Provided")
                {
                    Editable = false;
                }
                field("Consumed Quantity"; "Consumed Quantity")
                {
                    Editable = false;
                }
                field("Component Location Code"; "Component Location Code")
                {
                    Editable = false;
                }
                field("Vendor Component Location Code"; "Vendor Component Location Code")
                {
                    Editable = false;
                }
                field("Unit Cost (LCY)"; "Unit Cost (LCY)")
                {
                }
                field("Unit Amount (LCY)"; "Unit Amount (LCY)")
                {
                    Editable = false;
                }
                field("Providing Date"; "Providing Date")
                {
                    Editable = false;
                }
                field("Manual changed"; "Manual changed")
                {
                }
                field("Manual Created"; "Manual Created")
                {
                    Editable = false;
                }
                field("Production BOM No."; "Production BOM No.")
                {
                    Editable = false;
                }
                field("Production BOM Version Code"; "Production BOM Version Code")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Production BOM Line No."; "Production BOM Line No.")
                {
                    Editable = false;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        "Manual Created" := true;
    end;
}

