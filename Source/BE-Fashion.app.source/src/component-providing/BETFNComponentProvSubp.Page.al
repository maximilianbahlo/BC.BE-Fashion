/// <summary>
/// [component-providing]
/// Modules: 
/// </summary>
page 5407835 "BET FN Component Prov Subp"
{
    // beterna MTH 25.07.18 KBS

    Caption = 'Lines';
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN Component Providing Ln";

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
                    Editable = false;
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. 2.';
                    Editable = false;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Editable = false;
                }
                field("Description 2"; Rec."Description 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description 2.';
                    Editable = false;
                }
                field("Component Base Unit of Measure"; Rec."Component Base Unit of Measure")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Component Base Unit of Measure.';
                    Editable = false;
                }
                field("Ident Numbers Type"; Rec."Ident Numbers Type")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Ident Numbers Type.';
                    Editable = false;
                    Visible = false;
                }
                field("Providing Unit of Measure"; Rec."Providing Unit of Measure")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Providing Unit of Measure.';
                    Editable = false;
                }
                field("Qty. per Unit of Measure"; Rec."Qty. per Unit of Measure")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the quantity per Unit of Measure.';
                    Editable = false;
                    Visible = false;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Variant Code.';
                    Editable = false;
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                    Editable = false;
                }
                field(Size; Rec.Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                    Editable = false;
                }
                field(Colour; Rec.Colour)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour.';
                    Editable = false;
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                    Editable = false;
                }
                field("Component Location Code"; Rec."Component Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Component Location Code.';
                    Editable = false;
                    Visible = false;
                }
                field("Quantity Reqiured (Base)"; Rec."Quantity Reqiured (Base)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity Reqiured (Base).';
                    Editable = false;
                }
                field("Inv. Qty. Comp. Loc. (Base)"; Rec."Inv. Qty. Comp. Loc. (Base)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inv. Qty. Comp. Loc. (Base).';
                    Editable = false;
                }
                field("Inv.Qty. Vend. Location (Base)"; Rec."Inv.Qty. Vend. Location (Base)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inv.Qty. Vend. Location (Base).';
                    Editable = false;
                }
                field("Qty. in Transf (Vendor) (Base)"; Rec."Qty. in Transf (Vendor) (Base)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity in Transf (Vendor) (Base).';
                    Editable = false;
                }
                field("Avail. Qty. (Vendor) (Base)"; Rec."Avail. Qty. (Vendor) (Base)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Avail. Qty. (Vendor) (Base).';
                    Editable = false;
                }
                field("Balance to Provide (Base)"; Rec."Balance to Provide (Base)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Balance to Provide (Base).';
                    Editable = false;
                    Visible = false;
                }
                field("Balance to Transfer (Base)"; Rec."Balance to Transfer (Base)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Balance to Transfer (Base).';
                    Editable = false;
                    Visible = false;
                }
                field("Balance to Provide"; Rec."Balance to Provide")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Balance to Provide.';
                    Editable = false;
                }
                field("Balance to Transfer"; Rec."Balance to Transfer")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Balance to Transfer.';
                    Editable = false;
                }
                field("Quantity to Provide"; Rec."Quantity to Provide")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity to Provide.';
                    Style = Attention;
                    StyleExpr = AttentionProviding_G;

                    trigger OnValidate()
                    begin
                        CheckAttention();
                    end;
                }
                field("Quantity to Transfer"; Rec."Quantity to Transfer")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity to Transfer.';
                    Style = Attention;
                    StyleExpr = AttentionTransfer_G;

                    trigger OnValidate()
                    begin
                        CheckAttention();
                    end;
                }
                field("Quantity Provided"; Rec."Quantity Provided")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity Provided.';
                    Editable = false;
                }
                field("Quantity Provided (Base)"; Rec."Quantity Provided (Base)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity Provided (Base).';
                    Editable = false;
                    Visible = false;
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetCurrRecord()
    begin
        CheckAttention();
    end;

    trigger OnAfterGetRecord()
    begin
        CheckAttention();
    end;

    var
        AttentionTransfer_G: Boolean;
        AttentionProviding_G: Boolean;

    local procedure CheckAttention()
    begin
        AttentionTransfer_G := Rec."Quantity to Transfer" mod 1 <> 0;
        AttentionProviding_G := Rec."Quantity to Provide" mod 1 <> 0;
    end;
}

