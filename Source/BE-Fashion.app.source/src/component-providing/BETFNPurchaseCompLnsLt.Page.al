/// <summary>
/// [component-providing]
/// Modules: 
/// </summary>
page 5407838 "BET FN Purchase Comp Lns Lt"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Purchase Component Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Purchase Component Line";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    ToolTip = 'Specifies the Item No. 2.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the Item Variant Code.';
                    Visible = false;
                }
                field("Component Buy-from Vendor No."; Rec."Component Buy-from Vendor No.")
                {
                    ToolTip = 'Specifies the Component Buy-from Vendor No.';
                    Visible = false;
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    ToolTip = 'Specifies the Unit of Measure Code.';
                }
                field("Qty. per Unit of Measure"; Rec."Qty. per Unit of Measure")
                {
                    ToolTip = 'Specifies the quantity per Unit of Measure.';
                    Visible = false;
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    ToolTip = 'Specifies the Colour Code.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ToolTip = 'Specifies the Size Run.';
                }
                field(Size; Rec.Size)
                {
                    ToolTip = 'Specifies the Size.';
                }
                field("Ident Numbers Type"; Rec."Ident Numbers Type")
                {
                    ToolTip = 'Specifies the Ident Numbers Type.';
                    Visible = false;
                }
                field("Purchase Quantity"; Rec."Purchase Quantity")
                {
                    ToolTip = 'Specifies the Purchase Quantity.';
                }
                field("Component Quantity"; Rec."Component Quantity")
                {
                    ToolTip = 'Specifies the Component Quantity.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the Quantity.';
                }
                field("Outstanding Quantity"; Rec."Outstanding Quantity")
                {
                    ToolTip = 'Specifies the Outstanding Quantity.';
                }
                field("Quantity Provided"; Rec."Quantity Provided")
                {
                    ToolTip = 'Specifies the Quantity Provided.';
                }
                field("Canceled Qty. to Provide"; Rec."Canceled Qty. to Provide")
                {
                    ToolTip = 'Specifies the Canceled Qty. to Provide.';
                }
                field("Consumed Quantity"; Rec."Consumed Quantity")
                {
                    ToolTip = 'Specifies the Consumed Quantity.';
                }
                field("Quantity Provided not Consumed"; Rec."Quantity Provided not Consumed")
                {
                    ToolTip = 'Specifies the Quantity Provided not Consumed.';
                }
                field("Purchase Outstanding Qty."; Rec."Purchase Outstanding Qty.")
                {
                    ToolTip = 'Specifies the Purchase Outstanding Qty.';
                }
                field("Purchase Quantity (Base)"; Rec."Purchase Quantity (Base)")
                {
                    ToolTip = 'Specifies the Purchase Quantity (Base).';
                    Visible = false;
                }
                field("Component Quantity (Base)"; Rec."Component Quantity (Base)")
                {
                    ToolTip = 'Specifies the Component Quantity (Base).';
                    Visible = false;
                }
                field("Quantity (Base)"; Rec."Quantity (Base)")
                {
                    ToolTip = 'Specifies the Quantity (Base).';
                    Visible = false;
                }
                field("Outstanding Quantity (Base)"; Rec."Outstanding Quantity (Base)")
                {
                    ToolTip = 'Specifies the Outstanding Quantity (Base).';
                    Visible = false;
                }
                field("Quantity Provided (Base)"; Rec."Quantity Provided (Base)")
                {
                    ToolTip = 'Specifies the Quantity Provided (Base).';
                    Visible = false;
                }
                field("Cancel. Qty. to Provide (Base)"; Rec."Cancel. Qty. to Provide (Base)")
                {
                    ToolTip = 'Specifies the Cancel. Qty. to Provide (Base).';
                    Visible = false;
                }
                field("Consumed Quantity (Base)"; Rec."Consumed Quantity (Base)")
                {
                    ToolTip = 'Specifies the Consumed Quantity (Base).';
                    Visible = false;
                }
                field("Qty. Prov. not Consumed (Base)"; Rec."Qty. Prov. not Consumed (Base)")
                {
                    ToolTip = 'Specifies the Quantity Prov. not Consumed (Base).';
                    Visible = false;
                }
                field("Purch. Outstanding Qty. (Base)"; Rec."Purch. Outstanding Qty. (Base)")
                {
                    ToolTip = 'Specifies the Purch. Outstanding Qty. (Base).';
                    Visible = false;
                }
                field("Component Location Code"; Rec."Component Location Code")
                {
                    ToolTip = 'Specifies the Component Location Code.';
                    Visible = false;
                }
                field("Vendor Component Location Code"; Rec."Vendor Component Location Code")
                {
                    ToolTip = 'Specifies the Vendor Component Location Code.';
                    Visible = false;
                }
                field("In Providing Document"; Rec."In Providing Document")
                {
                    ToolTip = 'Specifies the In Providing Document.';
                }
                field("Unit Cost (LCY)"; Rec."Unit Cost (LCY)")
                {
                    ToolTip = 'Specifies the Unit Cost (LCY).';
                }
                field("Unit Amount (LCY)"; Rec."Unit Amount (LCY)")
                {
                    ToolTip = 'Specifies the Unit Amount (LCY).';
                }
                field("Outstanding Unit Amount (LCY)"; Rec."Outstanding Unit Amount (LCY)")
                {
                    ToolTip = 'Specifies the Outstanding Unit Amount (LCY).';
                }
                field("Unit Cost last Invoice (LCY)"; Rec."Unit Cost last Invoice (LCY)")
                {
                    ToolTip = 'Specifies the Unit Cost last Invoice (LCY).';
                    Visible = false;
                }
                field("Unit Amount last Invoice (LCY)"; Rec."Unit Amount last Invoice (LCY)")
                {
                    ToolTip = 'Specifies the Unit Amount last Invoice (LCY).';
                    Visible = false;
                }
                field("Manual changed"; Rec."Manual changed")
                {
                    ToolTip = 'Specifies the Manual changed.';
                }
                field("Manual Created"; Rec."Manual Created")
                {
                    ToolTip = 'Specifies the Manual Created.';
                }
                field("Production BOM No."; Rec."Production BOM No.")
                {
                    ToolTip = 'Specifies the Production BOM No.';
                    Visible = false;
                }
                field("Production BOM Version Code"; Rec."Production BOM Version Code")
                {
                    ToolTip = 'Specifies the Production BOM Version Code.';
                    Visible = false;
                }
                field("Production BOM Line No."; Rec."Production BOM Line No.")
                {
                    ToolTip = 'Specifies the Production BOM Line No.';
                    Visible = false;
                }
            }
        }
    }

    actions
    {
    }
}

