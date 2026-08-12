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
    Extensible = true;

    layout
    {
        area(Content)
        {
#pragma warning disable AL0432
            repeater(Group)
            {
                field("Item No."; Rec."Item No.")
                {
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                }
                field(Description; Rec.Description)
                {
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    Visible = false;
                }
                field("Lot No."; Rec."Lot No.")
                {
                    Visible = false;
                }
                field("Component Buy-from Vendor No."; Rec."Component Buy-from Vendor No.")
                {
                    Visible = false;
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                }
                field("Qty. per Unit of Measure"; Rec."Qty. per Unit of Measure")
                {
                    Visible = false;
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
                field("Ident Numbers Type"; Rec."Ident Numbers Type") { Visible = false; Enabled = false; ObsoleteState = Pending; ObsoleteReason = 'Replaced by Ident Numbers Type Enum field to support extensibility'; ObsoleteTag = '27.0'; }
                field("Ident Numbers Type Enum"; Rec."Ident Numbers Type Enum")
                {
                    Caption = 'Ident Numbers Type';
                    Visible = false;
                }
                field("Purchase Quantity"; Rec."Purchase Quantity")
                {
                }
                field("Component Quantity"; Rec."Component Quantity")
                {
                }
                field(Quantity; Rec.Quantity)
                {
                }
                field("Outstanding Quantity"; Rec."Outstanding Quantity")
                {
                }
                field("Quantity Provided"; Rec."Quantity Provided")
                {
                }

                field("Canceled Qty. to Provide"; Rec."Canceled Qty. to Provide")
                {
                }
                field("Consumed Quantity"; Rec."Consumed Quantity")
                {
                }
                field("Quantity Provided not Consumed"; Rec."Quantity Provided not Consumed")
                {
                }
                field("Additional Prov. Qty."; Rec."Additional Prov. Qty.")
                {
                    Visible = true;
                }
                field("Cons. Add. Prov. Qty."; Rec."Cons. Add. Prov. Qty.")
                {
                }
                field("Purchase Outstanding Qty."; Rec."Purchase Outstanding Qty.")
                {
                }
                field("Purchase Quantity (Base)"; Rec."Purchase Quantity (Base)")
                {
                    Visible = false;
                }
                field("Component Quantity (Base)"; Rec."Component Quantity (Base)")
                {
                    Visible = false;
                }
                field("Quantity (Base)"; Rec."Quantity (Base)")
                {
                    Visible = false;
                }
                field("Outstanding Quantity (Base)"; Rec."Outstanding Quantity (Base)")
                {
                    Visible = false;
                }
                field("Quantity Provided (Base)"; Rec."Quantity Provided (Base)")
                {
                    Visible = false;
                }
                field("Cancel. Qty. to Provide (Base)"; Rec."Cancel. Qty. to Provide (Base)")
                {
                    Visible = false;
                }
                field("Consumed Quantity (Base)"; Rec."Consumed Quantity (Base)")
                {
                    Visible = false;
                }
                field("Qty. Prov. not Consumed (Base)"; Rec."Qty. Prov. not Consumed (Base)")
                {
                    Visible = false;
                }
                field("Purch. Outstanding Qty. (Base)"; Rec."Purch. Outstanding Qty. (Base)")
                {
                    Visible = false;
                }
                field("Component Location Code"; Rec."Component Location Code")
                {
                    Visible = false;
                }
                field("Vendor Component Location Code"; Rec."Vendor Component Location Code")
                {
                    Visible = false;
                }
                field("In Providing Document"; Rec."In Providing Document")
                {
                }
                field("Unit Cost (LCY)"; Rec."Unit Cost (LCY)")
                {
                }
                field("Unit Amount (LCY)"; Rec."Unit Amount (LCY)")
                {
                }
                field("Outstanding Unit Amount (LCY)"; Rec."Outstanding Unit Amount (LCY)")
                {
                }
                field("Unit Cost last Invoice (LCY)"; Rec."Unit Cost last Invoice (LCY)")
                {
                    Visible = false;
                }
                field("Unit Amount last Invoice (LCY)"; Rec."Unit Amount last Invoice (LCY)")
                {
                    Visible = false;
                }
                field("Manual changed"; Rec."Manual changed")
                {
                }
                field("Manual Created"; Rec."Manual Created")
                {
                }
                field("Production BOM No."; Rec."Production BOM No.")
                {
                    Visible = false;
                }
                field("Production BOM Version Code"; Rec."Production BOM Version Code")
                {
                    Visible = false;
                }
                field("Production BOM Line No."; Rec."Production BOM Line No.")
                {
                    Visible = false;
                }
                field("Document No."; Rec."Document No.")
                {

                    Visible = false;
                }
                field("Document Line No."; Rec."Document Line No.")
                {
                    Visible = false;
                }
                field("Line No."; Rec."Line No.")
                {
                    Visible = false;
                }

            }
#pragma warning restore AL0432
        }
    }

    actions
    {
        area(Processing)
        {
            group("&Line")
            {
                Caption = 'Line';
                Image = Line;

                action(ItemTrackingLines)
                {
                    Caption = 'Item Tracking Lines';
                    ToolTip = 'View the generated item tracking lines for this purchase component line.';
                    Image = ItemTracking;
                    Visible = ItemTrackingVisible_G;

                    trigger OnAction()
                    begin
                        Rec.OpenItemTrackingLinesReadOnly();
                    end;
                }
            }
        }
    }

    trigger OnOpenPage()
    begin
        SetPageState();
    end;

    var
        ItemTrackingVisible_G: Boolean;

    local procedure SetPageState()
    var
        ProvidingSetup: Record "BET FN Providing Setup";
    begin
        if not ProvidingSetup.Get() then begin
            ItemTrackingVisible_G := false;
            exit;
        end;

        ItemTrackingVisible_G := ProvidingSetup."Enable Ext. Comp. Prov. Logic";
    end;
}

