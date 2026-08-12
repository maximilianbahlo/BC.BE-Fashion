/// <summary>
/// [component-providing]
/// Modules: 
/// </summary>
page 5407831 "BET FN Purchase Component Subp"
{

    Caption = 'Component Line';
    PageType = ListPart;
    SourceTable = "BET FN Purchase Component Line";
    ApplicationArea = All;
    Extensible = true;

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
                field("Item No. 2"; Rec."Item No. 2")
                {
                    Editable = false;
                }
                field(Description; Rec.Description)
                {
                    Editable = false;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    Editable = Rec."Manual Created";
                    Visible = false;
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    Editable = Rec."Manual Created";
                }
                field("Colour Description"; Rec."Colour Description")
                {
                }
                field("Size Run"; Rec."Size Run")
                {
                    Editable = Rec."Manual Created";
                }
                field(Size; Rec.Size)
                {
                    Editable = Rec."Manual Created";
                }
                field("Lot No."; Rec."Lot No.")
                {
                    Editable = Rec."Manual Created";
                    Visible = false;
                }
                field("Purchase Quantity"; Rec."Purchase Quantity")
                {
                    Editable = false;
                }
                field("Purchase Outstanding Qty."; Rec."Purchase Outstanding Qty.")
                {
                    Editable = false;
                }
                field("Component Quantity"; Rec."Component Quantity")
                {
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    Editable = false;
                }
                field(Quantity; Rec.Quantity)
                {
                }
                field("Outstanding Quantity"; Rec."Outstanding Quantity")
                {
                    Editable = false;
                }
                field("Quantity Provided"; Rec."Quantity Provided")
                {
                    Editable = false;
                }
                field("Additional Prov. Qty."; Rec."Additional Prov. Qty.")
                {
                    ToolTip = 'Specifies the value of the Additional Providing Quantity field.', Comment = '%';
                }
                field("Cons. Add. Prov. Qty."; Rec."Cons. Add. Prov. Qty.")
                {
                }
                field("Canceled Qty. to Provide"; Rec."Canceled Qty. to Provide")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Consumed Quantity"; Rec."Consumed Quantity")
                {
                    Editable = false;
                }
                field("Quantity Provided not Consumed"; Rec."Quantity Provided not Consumed")
                {
                    Editable = false;
                }
                field("In Providing Document"; Rec."In Providing Document")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Component Location Code"; Rec."Component Location Code")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Vendor Component Location Code"; Rec."Vendor Component Location Code")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Unit Cost (LCY)"; Rec."Unit Cost (LCY)")
                {
                    Editable = false;
                }
                field("Unit Amount (LCY)"; Rec."Unit Amount (LCY)")
                {
                    Editable = false;
                }
                field("Unit Cost last Invoice (LCY)"; Rec."Unit Cost last Invoice (LCY)")
                {
                    Editable = false;
                }
                field("Unit Amount last Invoice (LCY)"; Rec."Unit Amount last Invoice (LCY)")
                {
                    Editable = false;
                }
                field("Providing Date"; Rec."Providing Date")
                {
                    Editable = false;
                    Visible = false;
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
                    Visible = false;
                }
                field("Production BOM Version Code"; Rec."Production BOM Version Code")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Production BOM Line No."; Rec."Production BOM Line No.")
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
            group("&Line")
            {
                Caption = 'Line';
                Image = Line;
                action(CompLines)
                {
                    Caption = 'Component Providing Lines';
                    ToolTip = 'Component Providing Lines';
                    Image = Line;
                    RunObject = page "BET FN Component Providing Lns";
                    RunPageLink = "Item No." = field("Item No."),
                                "Variant Code" = field("Variant Code");
                    RunPageView = sorting("Item No.", "Variant Code");
                }
                action(CompDetailLines)
                {
                    Caption = 'Component Providing Lines';
                    ToolTip = 'show the Component Providing Lines for this purchase order';
                    Image = Line;
                    RunObject = page "BET FN Comp.Prov.Detail.Lines";
                    RunPageLink = "Purch. Comp. Document Type" = field("Document Type"),
                                "Purch. Comp. Document No." = field("Document No."),
                                "Purch. Comp. Document Line No." = field("Document Line No."),
                                "Purch. Comp. Line No." = field("Line No.");
                }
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
            group("&Function")
            {
                Caption = 'Function';
                Image = Action;
                action(CopyLine)
                {
                    Caption = 'Copy Line';
                    ToolTip = 'Copy Line';
                    Image = CopyBOMHeader;

                    trigger OnAction()
                    var
                        ProductionMgt_LC: Codeunit "BET FN Purchase Component Mgt";
                    begin
                        Clear(ProductionMgt_LC);
                        ProductionMgt_LC.CopyComponentLine(Rec, true);
                    end;
                }
                action(AllocatNewQty)
                {
                    Caption = 'Allocate new Quantity';
                    ToolTip = 'Allocate new Quantity on the same purchase component variants';
                    Image = AllocatedCapacity;

                    trigger OnAction()
                    var
                        BETFNPurchaseComponentMgt: Codeunit "BET FN Purchase Component Mgt";
                    begin
                        Clear(BETFNPurchaseComponentMgt);
                        BETFNPurchaseComponentMgt.UpdateQuantityOnPurchaseComponentLine(Rec, true, 0);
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

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Manual Created" := true;
    end;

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

