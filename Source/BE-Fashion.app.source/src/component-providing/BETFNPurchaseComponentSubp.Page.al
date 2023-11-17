/// <summary>
/// [component-providing]
/// Modules: 
/// </summary>
page 5407831 "BET FN Purchase Component Subp"
{
    // beterna MTH 25.07.18 KBS

    Caption = 'Component Line';
    PageType = ListPart;
    SourceTable = "BET FN Purchase Component Line";
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Item No."; Rec."Item No.")
                {
                    ToolTip = 'Specifies the Item No.';
                    Editable = Rec."Manual Created";
                }
                field("Item No. 2"; Rec."Item No. 2")
                {
                    ToolTip = 'Specifies the Item No. 2.';
                    Editable = false;
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                    Editable = false;
                }
                field("Variant Code"; Rec."Variant Code")
                {
                    ToolTip = 'Specifies the Item Variant Code.';
                    Editable = Rec."Manual Created";
                    Visible = false;
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    ToolTip = 'Specifies the Colour Code.';
                    Editable = Rec."Manual Created";
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ToolTip = 'Specifies the Colour Description.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ToolTip = 'Specifies the Size Run.';
                    Editable = Rec."Manual Created";
                }
                field(Size; Rec.Size)
                {
                    ToolTip = 'Specifies the Size.';
                    Editable = Rec."Manual Created";
                }
                field("Purchase Quantity"; Rec."Purchase Quantity")
                {
                    ToolTip = 'Specifies the Purchase Quantity.';
                    Editable = false;
                }
                field("Purchase Outstanding Qty."; Rec."Purchase Outstanding Qty.")
                {
                    ToolTip = 'Specifies the Purchase Outstanding Qty.';
                    Editable = false;
                }
                field("Component Quantity"; Rec."Component Quantity")
                {
                    ToolTip = 'Specifies the Component Quantity.';
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    ToolTip = 'Specifies the Unit of Measure Code.';
                    Editable = false;
                }
                field(Quantity; Rec.Quantity)
                {
                    ToolTip = 'Specifies the Quantity.';
                }
                field("Outstanding Quantity"; Rec."Outstanding Quantity")
                {
                    ToolTip = 'Specifies the Outstanding Quantity.';
                    Editable = false;
                }
                field("Quantity Provided"; Rec."Quantity Provided")
                {
                    ToolTip = 'Specifies the Quantity Provided.';
                    Editable = false;
                }
                field("Canceled Qty. to Provide"; Rec."Canceled Qty. to Provide")
                {
                    ToolTip = 'Specifies the Canceled Qty. to Provide.';
                    Editable = false;
                    Visible = false;
                }
                field("Consumed Quantity"; Rec."Consumed Quantity")
                {
                    ToolTip = 'Specifies the Consumed Quantity.';
                    Editable = false;
                }
                field("Quantity Provided not Consumed"; Rec."Quantity Provided not Consumed")
                {
                    ToolTip = 'Specifies the Quantity Provided not Consumed.';
                    Editable = false;
                }
                field("In Providing Document"; Rec."In Providing Document")
                {
                    ToolTip = 'Specifies the In Providing Document.';
                    Editable = false;
                    Visible = false;
                }
                field("Component Location Code"; Rec."Component Location Code")
                {
                    ToolTip = 'Specifies the Component Location Code.';
                    Editable = false;
                    Visible = false;
                }
                field("Vendor Component Location Code"; Rec."Vendor Component Location Code")
                {
                    ToolTip = 'Specifies the Vendor Component Location Code.';
                    Editable = false;
                    Visible = false;
                }
                field("Unit Cost (LCY)"; Rec."Unit Cost (LCY)")
                {
                    ToolTip = 'Specifies the Unit Cost (LCY).';
                    Editable = false;
                }
                field("Unit Amount (LCY)"; Rec."Unit Amount (LCY)")
                {
                    ToolTip = 'Specifies the Unit Amount (LCY).';
                    Editable = false;
                }
                field("Unit Cost last Invoice (LCY)"; Rec."Unit Cost last Invoice (LCY)")
                {
                    ToolTip = 'Specifies the Unit Cost last Invoice (LCY).';
                    Editable = false;
                }
                field("Unit Amount last Invoice (LCY)"; Rec."Unit Amount last Invoice (LCY)")
                {
                    ToolTip = 'Specifies the Unit Amount last Invoice (LCY).';
                    Editable = false;
                }
                field("Providing Date"; Rec."Providing Date")
                {
                    ToolTip = 'Specifies the Providing Date.';
                    Editable = false;
                    Visible = false;
                }
                field("Manual changed"; Rec."Manual changed")
                {
                    ToolTip = 'Specifies the Manual changed.';
                }
                field("Manual Created"; Rec."Manual Created")
                {
                    ToolTip = 'Specifies the Manual Created.';
                    Editable = false;
                }
                field("Production BOM No."; Rec."Production BOM No.")
                {
                    ToolTip = 'Specifies the Production BOM No.';
                    Editable = false;
                    Visible = false;
                }
                field("Production BOM Version Code"; Rec."Production BOM Version Code")
                {
                    ToolTip = 'Specifies the Production BOM Version Code.';
                    Editable = false;
                    Visible = false;
                }
                field("Production BOM Line No."; Rec."Production BOM Line No.")
                {
                    ToolTip = 'Specifies the Production BOM Line No.';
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

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Manual Created" := true;
    end;
}

