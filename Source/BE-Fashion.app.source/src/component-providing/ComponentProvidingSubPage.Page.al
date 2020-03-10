page 5407835 "Component Providing SubPage"
{
    // beterna MTH 25.07.18 KBS

    Caption = 'Lines';
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "Component Providing Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Item No."; "Item No.")
                {
                    Editable = false;
                }
                field("Item No. 2"; "Item No. 2")
                {
                    Editable = false;
                }
                field(Description; Description)
                {
                    Editable = false;
                }
                field("Description 2"; "Description 2")
                {
                    Editable = false;
                }
                field("Component Base Unit of Measure"; "Component Base Unit of Measure")
                {
                    Editable = false;
                }
                field("Ident Numbers Type"; "Ident Numbers Type")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Providing Unit of Measure"; "Providing Unit of Measure")
                {
                    Editable = false;
                }
                field("Qty. per Unit of Measure"; "Qty. per Unit of Measure")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Variant Code"; "Variant Code")
                {
                    Editable = false;
                }
                field("Size Run"; "Size Run")
                {
                    Editable = false;
                }
                field(Size; Size)
                {
                    Editable = false;
                }
                field(Colour; Colour)
                {
                    Editable = false;
                }
                field("Colour Description"; "Colour Description")
                {
                    Editable = false;
                }
                field("Component Location Code"; "Component Location Code")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Quantity Reqiured (Base)"; "Quantity Reqiured (Base)")
                {
                    Editable = false;
                }
                field("Inv. Qty. Comp. Loc. (Base)"; "Inv. Qty. Comp. Loc. (Base)")
                {
                    Editable = false;
                }
                field("Inv.Qty. Vend. Location (Base)"; "Inv.Qty. Vend. Location (Base)")
                {
                    Editable = false;
                }
                field("Qty. in Transf (Vendor) (Base)"; "Qty. in Transf (Vendor) (Base)")
                {
                    Editable = false;
                }
                field("Avail. Qty. (Vendor) (Base)"; "Avail. Qty. (Vendor) (Base)")
                {
                    Editable = false;
                }
                field("Balance to Provide (Base)"; "Balance to Provide (Base)")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Balance to Transfer (Base)"; "Balance to Transfer (Base)")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Balance to Provide"; "Balance to Provide")
                {
                    Editable = false;
                }
                field("Balance to Transfer"; "Balance to Transfer")
                {
                    Editable = false;
                }
                field("Quantity to Provide"; "Quantity to Provide")
                {
                    Style = Attention;
                    StyleExpr = AttentionProviding_G;

                    trigger OnValidate()
                    begin
                        CheckAttention();
                    end;
                }
                field("Quantity to Transfer"; "Quantity to Transfer")
                {
                    Style = Attention;
                    StyleExpr = AttentionTransfer_G;

                    trigger OnValidate()
                    begin
                        CheckAttention();
                    end;
                }
                field("Quantity Provided"; "Quantity Provided")
                {
                    Editable = false;
                }
                field("Quantity Provided (Base)"; "Quantity Provided (Base)")
                {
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
        AttentionTransfer_G := "Quantity to Transfer" mod 1 <> 0;
        AttentionProviding_G := "Quantity to Provide" mod 1 <> 0;
    end;
}

