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
                    Editable = Rec."Manual Created";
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
                field("Variant Code"; Rec."Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Variant Code.';
                    Editable = Rec."Manual Created";
                    Visible = false;
                }
                field("Colour Code"; Rec."Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Code.';
                    Editable = Rec."Manual Created";
                }
                field("Colour Description"; Rec."Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                }
                field("Size Run"; Rec."Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                    Editable = Rec."Manual Created";
                }
                field(Size; Rec.Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                    Editable = Rec."Manual Created";
                }
                field("Purchase Quantity"; Rec."Purchase Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchase Quantity.';
                    Editable = false;
                }
                field("Purchase Outstanding Qty."; Rec."Purchase Outstanding Qty.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchase Outstanding Qty.';
                    Editable = false;
                }
                field("Component Quantity"; Rec."Component Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Component Quantity.';
                }
                field("Unit of Measure Code"; Rec."Unit of Measure Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit of Measure Code.';
                    Editable = false;
                }
                field(Quantity; Rec.Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                }
                field("Outstanding Quantity"; Rec."Outstanding Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Outstanding Quantity.';
                    Editable = false;
                }
                field("Quantity Provided"; Rec."Quantity Provided")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity Provided.';
                    Editable = false;
                }
                field("Canceled Qty. to Provide"; Rec."Canceled Qty. to Provide")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Canceled Qty. to Provide.';
                    Editable = false;
                    Visible = false;
                }
                field("Consumed Quantity"; Rec."Consumed Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Consumed Quantity.';
                    Editable = false;
                }
                field("Quantity Provided not Consumed"; Rec."Quantity Provided not Consumed")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity Provided not Consumed.';
                    Editable = false;
                }
                field("In Providing Document"; Rec."In Providing Document")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the In Providing Document.';
                    Editable = false;
                    Visible = false;
                }
                field("Component Location Code"; Rec."Component Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Component Location Code.';
                    Editable = false;
                    Visible = false;
                }
                field("Vendor Component Location Code"; Rec."Vendor Component Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Component Location Code.';
                    Editable = false;
                    Visible = false;
                }
                field("Unit Cost (LCY)"; Rec."Unit Cost (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Cost (LCY).';
                    Editable = false;
                }
                field("Unit Amount (LCY)"; Rec."Unit Amount (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Amount (LCY).';
                    Editable = false;
                }
                field("Unit Cost last Invoice (LCY)"; Rec."Unit Cost last Invoice (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Cost last Invoice (LCY).';
                    Editable = false;
                }
                field("Unit Amount last Invoice (LCY)"; Rec."Unit Amount last Invoice (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Amount last Invoice (LCY).';
                    Editable = false;
                }
                field("Providing Date"; Rec."Providing Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Providing Date.';
                    Editable = false;
                    Visible = false;
                }
                field("Manual changed"; Rec."Manual changed")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Manual changed.';
                }
                field("Manual Created"; Rec."Manual Created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Manual Created.';
                    Editable = false;
                }
                field("Production BOM No."; Rec."Production BOM No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Production BOM No.';
                    Editable = false;
                    Visible = false;
                }
                field("Production BOM Version Code"; Rec."Production BOM Version Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Production BOM Version Code.';
                    Editable = false;
                    Visible = false;
                }
                field("Production BOM Line No."; Rec."Production BOM Line No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Production BOM Line No.';
                    Editable = false;
                    Visible = false;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            group("&Line")
            {
                Caption = 'Line';
                Image = Line;
                action(CompLines)
                {
                    ApplicationArea = All;
                    Caption = 'Component Providing Lines';
                    Tooltip = 'Component Providing Lines';
                    Image = Line;
                    RunObject = Page "BET FN Component Providing Lns";
                    RunPageLink = "Item No." = FIELD("Item No."),
                                "Variant Code" = FIELD("Variant Code");
                    RunPageView = SORTING("Item No.", "Variant Code");
                }
                action(CompDetailLines)
                {
                    ApplicationArea = All;
                    Caption = 'Component Providing Lines';
                    Tooltip = 'show the Component Providing Lines for this purchase order';
                    Image = Line;
                    RunObject = Page "BET FN Comp.Prov.Detail.Lines";
                    RunPageLink = "Purch. Comp. Document Type" = FIELD("Document Type"),
                                "Purch. Comp. Document No." = FIELD("Document No."),
                                "Purch. Comp. Document Line No." = FIELD("Document Line No."),
                                "Purch. Comp. Line No." = FIELD("Line No.");
                }

            }
            group("&Function")
            {
                Caption = 'Function';
                Image = Action;
                action(CopyLine)
                {
                    ApplicationArea = All;
                    Caption = 'Copy Line';
                    Tooltip = 'Copy Line';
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
                    ApplicationArea = All;
                    Caption = 'Allocate new Quantity';
                    Tooltip = 'Allocate new Quantity on the same purchase component variants';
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

