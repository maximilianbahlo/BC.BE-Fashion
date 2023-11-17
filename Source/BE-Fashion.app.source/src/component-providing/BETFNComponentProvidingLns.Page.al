/// <summary>
/// [component-providing]
/// Modules: 
/// </summary>
page 5407837 "BET FN Component Providing Lns"
{
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Component Providing Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Component Providing Ln";

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Document No."; Rec."Document No.")
                {
                    ToolTip = 'Specifies the Document No.';
                }
                field("Line No."; Rec."Line No.")
                {
                    ToolTip = 'Specifies the Line No.';
                    Visible = false;
                }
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
                field("Description 2"; Rec."Description 2")
                {
                    ToolTip = 'Specifies the Description 2.';
                    Visible = false;
                }
                field("Component Base Unit of Measure"; Rec."Component Base Unit of Measure")
                {
                    ToolTip = 'Specifies the Component Base Unit of Measure.';
                }
                field("Ident Numbers Type"; Rec."Ident Numbers Type")
                {
                    ToolTip = 'Specifies the Ident Numbers Type.';
                    Visible = false;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the Item Variant Code.';
                    Visible = false;
                }
                field("Size Run"; Rec."Size Run")
                {
                    ToolTip = 'Specifies the Size Run.';
                }
                field(Size; Rec.Size)
                {
                    ToolTip = 'Specifies the Size.';
                }
                field(Colour; Rec.Colour)
                {
                    ToolTip = 'Specifies the Colour.';
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ToolTip = 'Specifies the Colour Description.';
                }
                field("Quantity Reqiured (Base)"; Rec."Quantity Reqiured (Base)")
                {
                    ToolTip = 'Specifies the Quantity Reqiured (Base).';
                }
                field("Inv. Qty. Comp. Loc. (Base)"; Rec."Inv. Qty. Comp. Loc. (Base)")
                {
                    ToolTip = 'Specifies the Inv. Qty. Comp. Loc. (Base).';
                }
                field("Inv.Qty. Vend. Location (Base)"; Rec."Inv.Qty. Vend. Location (Base)")
                {
                    ToolTip = 'Specifies the Inv.Qty. Vend. Location (Base).';
                }
                field("Qty. in Transf (Vendor) (Base)"; Rec."Qty. in Transf (Vendor) (Base)")
                {
                    ToolTip = 'Specifies the Quantity in Transf (Vendor) (Base).';
                }
                field("Avail. Qty. (Vendor) (Base)"; Rec."Avail. Qty. (Vendor) (Base)")
                {
                    ToolTip = 'Specifies the Avail. Qty. (Vendor) (Base).';
                }
                field("Quantity to Provide (Base)"; Rec."Quantity to Provide (Base)")
                {
                    ToolTip = 'Specifies the Quantity to Provide (Base).';
                }
                field("Quantity to Transfer (Base)"; Rec."Quantity to Transfer (Base)")
                {
                    ToolTip = 'Specifies the Quantity to Transfer (Base).';
                }
                field("Quantity Provided (Base)"; Rec."Quantity Provided (Base)")
                {
                    ToolTip = 'Specifies the Quantity Provided (Base).';
                }
                field("Providing Registered"; Rec."Providing Registered")
                {
                    ToolTip = 'Specifies if Providing is Registered.';
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            action(Card)
            {
                Caption = 'Card';
                ToolTip = 'Card';
                Image = View;
                RunObject = page "BET FN Component Providing Crd";
                RunPageLink = "No." = field("Document No.");
            }
        }
        area(Promoted)
        {
            group(Category_Process)
            {
                Caption = 'Process';

                actionref(Card_Promoted; Card)
                {
                }
            }
        }
    }
}

