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
                field("Item No."; Rec."Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Editable = Rec."Manual Created";
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Variant Code.';
                    Editable = Rec."Manual Created";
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
                field("Purchase Quantity"; Rec."Purchase Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchase Quantity.';
                    Editable = false;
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
                field("Quantity Provided"; Rec."Quantity Provided")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity Provided.';
                    Editable = false;
                }
                field("Consumed Quantity"; Rec."Consumed Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Consumed Quantity.';
                    Editable = false;
                }
                field("Component Location Code"; Rec."Component Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Component Location Code.';
                    Editable = false;
                }
                field("Vendor Component Location Code"; Rec."Vendor Component Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Component Location Code.';
                    Editable = false;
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
                    Editable = false;
                }
                field("Providing Date"; Rec."Providing Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Providing Date.';
                    Editable = false;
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
                    Editable = false;
                }
                field("Production BOM No."; Rec."Production BOM No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Production BOM No.';
                    Editable = false;
                }
                field("Production BOM Version Code"; Rec."Production BOM Version Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Production BOM Version Code.';
                    Editable = false;
                    Visible = false;
                }
                field("Production BOM Line No."; Rec."Production BOM Line No.")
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
        Rec."Manual Created" := true;
    end;
}

