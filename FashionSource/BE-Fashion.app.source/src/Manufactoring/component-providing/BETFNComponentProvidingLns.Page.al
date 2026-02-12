/// <summary>
/// [component-providing]
/// Modules: 
/// </summary>
page 5407837 "BET FN Component Providing Lns"
{
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Component Providing Lines';
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    SourceTable = "BET FN Component Providing Ln";
    Extensible = true;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Document No."; Rec."Document No.")
                {
                }
                field("Line No."; Rec."Line No.")
                {
                    Visible = false;
                }
                field("Item No."; Rec."Item No.")
                {
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Description 2"; Rec."Description 2")
                {
                    Visible = false;
                }
                field("Component Base Unit of Measure"; Rec."Component Base Unit of Measure")
                {
                }
                field("Ident Numbers Type"; Rec."Ident Numbers Type")
                {
                    Visible = false;
                    Enabled = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Replaced by Ident Numbers Type Enum field to support extensibility';
                    ObsoleteTag = '27.0';
                }
                field("Ident Numbers Type Enum"; Rec."Ident Numbers Type Enum")
                {
                    Visible = false;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    Visible = false;
                }
                field("Size Run"; Rec."Size Run")
                {
                }
                field(Size; Rec.Size)
                {
                }
                field(Colour; Rec.Colour)
                {
                }
                field("Colour Description"; Rec."Colour Description")
                {
                }
                field("Quantity Reqiured (Base)"; Rec."Quantity Reqiured (Base)")
                {
                }
                field("Inv. Qty. Comp. Loc. (Base)"; Rec."Inv. Qty. Comp. Loc. (Base)")
                {
                }
                field("Inv.Qty. Vend. Location (Base)"; Rec."Inv.Qty. Vend. Location (Base)")
                {
                }
                field("Qty. in Transf (Vendor) (Base)"; Rec."Qty. in Transf (Vendor) (Base)")
                {
                }
                field("Avail. Qty. (Vendor) (Base)"; Rec."Avail. Qty. (Vendor) (Base)")
                {
                }
                field("Quantity to Provide (Base)"; Rec."Quantity to Provide (Base)")
                {
                }
                field("Quantity to Transfer (Base)"; Rec."Quantity to Transfer (Base)")
                {
                }
                field("Quantity Provided (Base)"; Rec."Quantity Provided (Base)")
                {
                }
                field("Providing Registered"; Rec."Providing Registered")
                {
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

