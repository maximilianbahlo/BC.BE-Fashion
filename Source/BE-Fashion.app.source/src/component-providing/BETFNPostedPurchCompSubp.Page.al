/// <summary>
/// [component-providing]
/// Modules: 
/// </summary>
page 5407836 "BET FN Posted Purch Comp Subp"
{
    // beterna MTH 25.07.18 KBS

    Caption = 'Component Line';
    Editable = false;
    PageType = ListPart;
    SourceTable = "BET FN Posted Purchase Comp Ln";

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
                    Editable = "Manual Created";
                }
                field("Variant Code"; "Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Variant Code.';
                    Editable = "Manual Created";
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
                field("Purchase Quantity"; "Purchase Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchase Quantity.';
                    Editable = false;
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
                field("Quantity Provided"; "Quantity Provided")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity Provided.';
                    Editable = false;
                }
                field("Consumed Quantity"; "Consumed Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Consumed Quantity.';
                    Editable = false;
                }
                field("Component Location Code"; "Component Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Component Location Code.';
                    Editable = false;
                }
                field("Vendor Component Location Code"; "Vendor Component Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Component Location Code.';
                    Editable = false;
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
                    Editable = false;
                }
                field("Providing Date"; "Providing Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Providing Date.';
                    Editable = false;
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
                    Editable = false;
                }
                field("Production BOM No."; "Production BOM No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Production BOM No.';
                    Editable = false;
                }
                field("Production BOM Version Code"; "Production BOM Version Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Production BOM Version Code.';
                    Editable = false;
                    Visible = false;
                }
                field("Production BOM Line No."; "Production BOM Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Production BOM Line No.';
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

