/// <summary>
/// [component-providing]
/// Modules: 
/// </summary>
page 5407838 "BET FN Purchase Comp Lns Lt"
{
    ApplicationArea = All;
    UsageCategory = Administration;
    Caption = 'Purchase Component Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Purchase Component Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Item No. 2"; "Item No. 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. 2.';
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Variant Code"; "Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Variant Code.';
                    Visible = false;
                }
                field("Component Buy-from Vendor No."; "Component Buy-from Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Component Buy-from Vendor No.';
                    Visible = false;
                }
                field("Unit of Measure Code"; "Unit of Measure Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit of Measure Code.';
                }
                field("Qty. per Unit of Measure"; "Qty. per Unit of Measure")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the quantity per Unit of Measure.';
                    Visible = false;
                }
                field("Colour Code"; "Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Code.';
                }
                field("Size Run"; "Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                }
                field(Size; Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                }
                field("Ident Numbers Type"; "Ident Numbers Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ident Numbers Type.';
                    Visible = false;
                }
                field("Purchase Quantity"; "Purchase Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchase Quantity.';
                }
                field("Component Quantity"; "Component Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Component Quantity.';
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                }
                field("Outstanding Quantity"; "Outstanding Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Outstanding Quantity.';
                }
                field("Quantity Provided"; "Quantity Provided")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity Provided.';
                }
                field("Canceled Qty. to Provide"; "Canceled Qty. to Provide")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Canceled Qty. to Provide.';
                }
                field("Consumed Quantity"; "Consumed Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Consumed Quantity.';
                }
                field("Quantity Provided not Consumed"; "Quantity Provided not Consumed")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity Provided not Consumed.';
                }
                field("Purchase Outstanding Qty."; "Purchase Outstanding Qty.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchase Outstanding Qty.';
                }
                field("Purchase Quantity (Base)"; "Purchase Quantity (Base)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchase Quantity (Base).';
                    Visible = false;
                }
                field("Component Quantity (Base)"; "Component Quantity (Base)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Component Quantity (Base).';
                    Visible = false;
                }
                field("Quantity (Base)"; "Quantity (Base)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity (Base).';
                    Visible = false;
                }
                field("Outstanding Quantity (Base)"; "Outstanding Quantity (Base)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Outstanding Quantity (Base).';
                    Visible = false;
                }
                field("Quantity Provided (Base)"; "Quantity Provided (Base)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity Provided (Base).';
                    Visible = false;
                }
                field("Cancel. Qty. to Provide (Base)"; "Cancel. Qty. to Provide (Base)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cancel. Qty. to Provide (Base).';
                    Visible = false;
                }
                field("Consumed Quantity (Base)"; "Consumed Quantity (Base)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Consumed Quantity (Base).';
                    Visible = false;
                }
                field("Qty. Prov. not Consumed (Base)"; "Qty. Prov. not Consumed (Base)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity Prov. not Consumed (Base).';
                    Visible = false;
                }
                field("Purch. Outstanding Qty. (Base)"; "Purch. Outstanding Qty. (Base)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purch. Outstanding Qty. (Base).';
                    Visible = false;
                }
                field("Component Location Code"; "Component Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Component Location Code.';
                    Visible = false;
                }
                field("Vendor Component Location Code"; "Vendor Component Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Component Location Code.';
                    Visible = false;
                }
                field("In Providing Document"; "In Providing Document")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the In Providing Document.';
                }
                field("Unit Cost (LCY)"; "Unit Cost (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Cost (LCY).';
                }
                field("Unit Amount (LCY)"; "Unit Amount (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Amount (LCY).';
                }
                field("Outstanding Unit Amount (LCY)"; "Outstanding Unit Amount (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Outstanding Unit Amount (LCY).';
                }
                field("Unit Cost last Invoice (LCY)"; "Unit Cost last Invoice (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Cost last Invoice (LCY).';
                    Visible = false;
                }
                field("Unit Amount last Invoice (LCY)"; "Unit Amount last Invoice (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Amount last Invoice (LCY).';
                    Visible = false;
                }
                field("Manual changed"; "Manual changed")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Manual changed.';
                }
                field("Manual Created"; "Manual Created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Manual Created.';
                }
                field("Production BOM No."; "Production BOM No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Production BOM No.';
                    Visible = false;
                }
                field("Production BOM Version Code"; "Production BOM Version Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Production BOM Version Code.';
                    Visible = false;
                }
                field("Production BOM Line No."; "Production BOM Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Production BOM Line No.';
                    Visible = false;
                }
            }
        }
    }

    actions
    {
    }
}

