/// <summary>
/// [component-providing]
/// Modules: 
/// </summary>
page 5407835 "BET FN Component Prov Subp"
{

    Caption = 'Lines';
    InsertAllowed = false;
    PageType = ListPart;
    SourceTable = "BET FN Component Providing Ln";
    ApplicationArea = All;
    Extensible = true;
    Permissions =
        tabledata "BET FN Component Providing Hdr" = r,
        tabledata "BET FN Component Providing Ln" = rmd;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Item No."; Rec."Item No.")
                {
                    Editable = false;
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    Editable = false;
                }
                field(Description; Rec.Description)
                {
                    Editable = false;
                }
                field("Description 2"; Rec."Description 2")
                {
                    Editable = false;
                }
                field("Component Base Unit of Measure"; Rec."Component Base Unit of Measure")
                {
                    Editable = false;
                }
                field("Ident Numbers Type"; Rec."Ident Numbers Type")
                {
                    Editable = false;
                    Visible = false;
                    ObsoleteState = Pending;
                    ObsoleteReason = 'Replaced by Ident Numbers Type Enum field to support extensibility';
                    ObsoleteTag = '27.0';
                }
                field("Ident Numbers Type Enum"; Rec."Ident Numbers Type Enum")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Providing Unit of Measure"; Rec."Providing Unit of Measure")
                {
                    Editable = false;
                }
                field("Qty. per Unit of Measure"; Rec."Qty. per Unit of Measure")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    Editable = false;
                }
                field("Size Run"; Rec."Size Run")
                {
                    Editable = false;
                }
                field(Size; Rec.Size)
                {
                    Editable = false;
                }
                field(Colour; Rec.Colour)
                {
                    Editable = false;
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    Editable = false;
                }
                field("Lot No."; Rec."Lot No.")
                {
                    Editable = false;
                }
                field("Component Location Code"; Rec."Component Location Code")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Quantity Reqiured (Base)"; Rec."Quantity Reqiured (Base)")
                {
                    Editable = false;
                }
                field("Inv. Qty. Comp. Loc. (Base)"; Rec."Inv. Qty. Comp. Loc. (Base)")
                {
                    Editable = false;
                }
                field("Inv.Qty. Vend. Location (Base)"; Rec."Inv.Qty. Vend. Location (Base)")
                {
                    Editable = false;
                }
                field("Qty. in Transf (Vendor) (Base)"; Rec."Qty. in Transf (Vendor) (Base)")
                {
                    Editable = false;
                }
                field("Avail. Qty. (Vendor) (Base)"; Rec."Avail. Qty. (Vendor) (Base)")
                {
                    Editable = false;
                }
                field("Balance to Provide (Base)"; Rec."Balance to Provide (Base)")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Balance to Transfer (Base)"; Rec."Balance to Transfer (Base)")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Balance to Provide"; Rec."Balance to Provide")
                {
                    Editable = false;
                }
                field("Balance to Transfer"; Rec."Balance to Transfer")
                {
                    Editable = false;
                }
                field("Quantity to Provide"; Rec."Quantity to Provide")
                {
                    Style = Attention;
                    StyleExpr = AttentionProviding_G;
                    Editable = false;

                    trigger OnValidate()
                    begin
                        CheckAttention();
                    end;
                }


                field("Qty. To Provide"; Rec."Qty. To Provide")
                {
                    Editable = LineEditable;
                    MinValue = 0;
                }
                field("Additional Prov. Qty."; Rec."Additional Prov. Qty.")
                {
                    Editable = false;
                }
                field("Storage Quantity"; Rec."Storage Quantity")
                {
                    Editable = LineEditable;
                    MinValue = 0;
                }

                field("Quantity to Transfer"; Rec."Quantity to Transfer")
                {
                    Style = Attention;
                    StyleExpr = AttentionTransfer_G;
                    Editable = LineEditable;

                    trigger OnValidate()
                    begin
                        CheckAttention();
                    end;
                }
                field("Quantity Provided"; Rec."Quantity Provided")
                {
                    Editable = false;

                    trigger OnDrillDown()
                    var
                        BETFNComponentProvidingMgt: Codeunit "BET FN Component Providing Mgt";
                    begin
                        BETFNComponentProvidingMgt.ShowProvidedQuantityDetails(Rec);
                    end;
                }
                field("Quantity Provided (Base)"; Rec."Quantity Provided (Base)")
                {
                    Editable = false;
                    Visible = false;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action("Show Details")
            {
                ApplicationArea = All;
                Caption = 'Show Details';
                ToolTip = 'Show the assigned detail lines.';
                Image = ShowList;
                RunObject = page "BET FN Comp.Prov.Detail.Lines";
                RunPageLink = "Document No." = field("Document No."), "Document Line No." = field("Line No.");
                RunPageMode = View;
            }

            action("Add Item")
            {
                ApplicationArea = All;
                Caption = 'Add Item';
                ToolTip = 'Adds a new single item.';
                Image = Add;

                trigger OnAction()
                var
                    BETFNComponentProvidingMgt: Codeunit "BET FN Component Providing Mgt";
                begin
                    BETFNComponentProvidingMgt.AddNewSingleItem(Rec, false);
                end;
            }
            action("Replace Item")
            {
                ApplicationArea = All;
                Caption = 'Replace Item';
                ToolTip = 'Replaces an existing item.';
                Image = Add;

                trigger OnAction()
                var
                    BETFNComponentProvidingMgt: Codeunit "BET FN Component Providing Mgt";
                begin
                    BETFNComponentProvidingMgt.AddNewSingleItem(Rec, true);
                end;
            }
        }
    }

    trigger OnAfterGetCurrRecord()
    begin
        CheckAttention();
    end;

    trigger OnAfterGetRecord()
    var
        BETFNComponentProvidingHdr: Record "BET FN Component Providing Hdr";
    begin
        CheckAttention();

        BETFNComponentProvidingHdr.Get(Rec."Document No.");
        LineEditable := not BETFNComponentProvidingHdr."Providing Registered" and not BETFNComponentProvidingHdr."Weekly Planning";
    end;

    var
        AttentionProviding_G: Boolean;
        AttentionTransfer_G: Boolean;
        LineEditable: Boolean;

    local procedure CheckAttention()
    begin
        AttentionTransfer_G := Rec."Quantity to Transfer" mod 1 <> 0;
        AttentionProviding_G := Rec."Quantity to Provide" mod 1 <> 0;
    end;
}

