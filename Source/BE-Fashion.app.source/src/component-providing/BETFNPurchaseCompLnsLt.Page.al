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
        area(content)
        {
            repeater(Group)
            {
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. 2.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Variant Code.';
                    Visible = false;
                }
                field("Component Buy-from Vendor No."; Rec."Component Buy-from Vendor No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Component Buy-from Vendor No.';
                    Visible = false;
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit of Measure Code.';
                }
                field("Qty. per Unit of Measure"; Rec."Qty. per Unit of Measure")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the quantity per Unit of Measure.';
                    Visible = false;
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Code.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                }
                field(Size; Rec.Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                }
                field("Ident Numbers Type"; Rec."Ident Numbers Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ident Numbers Type.';
                    Visible = false;
                }
                field("Purchase Quantity"; Rec."Purchase Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchase Quantity.';
                }
                field("Component Quantity"; Rec."Component Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Component Quantity.';
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                }
                field("Outstanding Quantity"; Rec."Outstanding Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Outstanding Quantity.';
                }
                field("Quantity Provided"; Rec."Quantity Provided")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity Provided.';
                }
                field("Canceled Qty. to Provide"; Rec."Canceled Qty. to Provide")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Canceled Qty. to Provide.';
                }
                field("Consumed Quantity"; Rec."Consumed Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Consumed Quantity.';
                }
                field("Quantity Provided not Consumed"; Rec."Quantity Provided not Consumed")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity Provided not Consumed.';
                }
                field("Purchase Outstanding Qty."; Rec."Purchase Outstanding Qty.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchase Outstanding Qty.';
                }
                field("Purchase Quantity (Base)"; Rec."Purchase Quantity (Base)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchase Quantity (Base).';
                    Visible = false;
                }
                field("Component Quantity (Base)"; Rec."Component Quantity (Base)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Component Quantity (Base).';
                    Visible = false;
                }
                field("Quantity (Base)"; Rec."Quantity (Base)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity (Base).';
                    Visible = false;
                }
                field("Outstanding Quantity (Base)"; Rec."Outstanding Quantity (Base)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Outstanding Quantity (Base).';
                    Visible = false;
                }
                field("Quantity Provided (Base)"; Rec."Quantity Provided (Base)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity Provided (Base).';
                    Visible = false;
                }
                field("Cancel. Qty. to Provide (Base)"; Rec."Cancel. Qty. to Provide (Base)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Cancel. Qty. to Provide (Base).';
                    Visible = false;
                }
                field("Consumed Quantity (Base)"; Rec."Consumed Quantity (Base)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Consumed Quantity (Base).';
                    Visible = false;
                }
                field("Qty. Prov. not Consumed (Base)"; Rec."Qty. Prov. not Consumed (Base)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity Prov. not Consumed (Base).';
                    Visible = false;
                }
                field("Purch. Outstanding Qty. (Base)"; Rec."Purch. Outstanding Qty. (Base)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purch. Outstanding Qty. (Base).';
                    Visible = false;
                }
                field("Component Location Code"; Rec."Component Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Component Location Code.';
                    Visible = false;
                }
                field("Vendor Component Location Code"; Rec."Vendor Component Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Component Location Code.';
                    Visible = false;
                }
                field("In Providing Document"; Rec."In Providing Document")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the In Providing Document.';
                }
                field("Unit Cost (LCY)"; Rec."Unit Cost (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Cost (LCY).';
                }
                field("Unit Amount (LCY)"; Rec."Unit Amount (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Amount (LCY).';
                }
                field("Outstanding Unit Amount (LCY)"; Rec."Outstanding Unit Amount (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Outstanding Unit Amount (LCY).';
                }
                field("Unit Cost last Invoice (LCY)"; Rec."Unit Cost last Invoice (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Cost last Invoice (LCY).';
                    Visible = false;
                }
                field("Unit Amount last Invoice (LCY)"; Rec."Unit Amount last Invoice (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Amount last Invoice (LCY).';
                    Visible = false;
                }
                field("Manual changed"; Rec."Manual changed")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Manual changed.';
                }
                field("Manual Created"; Rec."Manual Created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Manual Created.';
                }
                field("Production BOM No."; Rec."Production BOM No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Production BOM No.';
                    Visible = false;
                }
                field("Production BOM Version Code"; Rec."Production BOM Version Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Production BOM Version Code.';
                    Visible = false;
                }
                field("Production BOM Line No."; Rec."Production BOM Line No.")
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

