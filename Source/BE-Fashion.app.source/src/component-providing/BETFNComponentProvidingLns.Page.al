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
        area(content)
        {
            repeater(Group)
            {
                field("Document No."; Rec."Document No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Document No.';
                }
                field("Line No."; Rec."Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Line No.';
                    Visible = false;
                }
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
                field("Description 2"; Rec."Description 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description 2.';
                    Visible = false;
                }
                field("Component Base Unit of Measure"; Rec."Component Base Unit of Measure")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Component Base Unit of Measure.';
                }
                field("Ident Numbers Type"; Rec."Ident Numbers Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ident Numbers Type.';
                    Visible = false;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Variant Code.';
                    Visible = false;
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
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                }
                field("Quantity Reqiured (Base)"; Rec."Quantity Reqiured (Base)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity Reqiured (Base).';
                }
                field("Inv. Qty. Comp. Loc. (Base)"; Rec."Inv. Qty. Comp. Loc. (Base)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inv. Qty. Comp. Loc. (Base).';
                }
                field("Inv.Qty. Vend. Location (Base)"; Rec."Inv.Qty. Vend. Location (Base)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inv.Qty. Vend. Location (Base).';
                }
                field("Qty. in Transf (Vendor) (Base)"; Rec."Qty. in Transf (Vendor) (Base)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity in Transf (Vendor) (Base).';
                }
                field("Avail. Qty. (Vendor) (Base)"; Rec."Avail. Qty. (Vendor) (Base)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Avail. Qty. (Vendor) (Base).';
                }
                field("Quantity to Provide (Base)"; Rec."Quantity to Provide (Base)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity to Provide (Base).';
                }
                field("Quantity to Transfer (Base)"; Rec."Quantity to Transfer (Base)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity to Transfer (Base).';
                }
                field("Quantity Provided (Base)"; Rec."Quantity Provided (Base)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity Provided (Base).';
                }
                field("Providing Registered"; Rec."Providing Registered")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies if Providing is Registered.';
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
                ApplicationArea = All;
                Caption = 'Card';
                Tooltip = 'Card';
                Image = View;
                RunObject = Page "BET FN Component Providing Crd";
                RunPageLink = "No." = FIELD("Document No.");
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

