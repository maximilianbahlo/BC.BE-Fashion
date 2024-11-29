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
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Item No."; Rec."Item No.")
                {
                    Editable = Rec."Manual Created";
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    Editable = Rec."Manual Created";
                }
                field("Colour Code"; Rec."Colour Code")
                {
                }
                field("Size Run"; Rec."Size Run")
                {
                }
                field(Size; Rec.Size)
                {
                }
                field("Purchase Quantity"; Rec."Purchase Quantity")
                {
                    Editable = false;
                }
                field("Component Quantity"; Rec."Component Quantity")
                {
                }
                field(Quantity; Rec.Quantity)
                {
                }
                field("Quantity Provided"; Rec."Quantity Provided")
                {
                    Editable = false;
                }
                field("Consumed Quantity"; Rec."Consumed Quantity")
                {
                    Editable = false;
                }
                field("Component Location Code"; Rec."Component Location Code")
                {
                    Editable = false;
                }
                field("Vendor Component Location Code"; Rec."Vendor Component Location Code")
                {
                    Editable = false;
                }
                field("Unit Cost (LCY)"; Rec."Unit Cost (LCY)")
                {
                }
                field("Unit Amount (LCY)"; Rec."Unit Amount (LCY)")
                {
                    Editable = false;
                }
                field("Providing Date"; Rec."Providing Date")
                {
                    Editable = false;
                }
                field("Manual changed"; Rec."Manual changed")
                {
                }
                field("Manual Created"; Rec."Manual Created")
                {
                    Editable = false;
                }
                field("Production BOM No."; Rec."Production BOM No.")
                {
                    Editable = false;
                }
                field("Production BOM Version Code"; Rec."Production BOM Version Code")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Production BOM Line No."; Rec."Production BOM Line No.")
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
        Rec."Manual Created" := true;
    end;
}

