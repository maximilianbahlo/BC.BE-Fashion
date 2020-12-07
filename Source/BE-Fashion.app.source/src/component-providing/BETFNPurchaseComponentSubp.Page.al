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
                field("Item No."; "Item No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No.';
                    Editable = "Manual Created";
                }
                field("Item No. 2"; "Item No. 2")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item No. 2.';
                    Editable = false;
                }
                field(Description; Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                    Editable = false;
                }
                field("Variant Code"; "Variant Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Variant Code.';
                    Editable = "Manual Created";
                    Visible = false;
                }
                field("Colour Code"; "Colour Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Code.';
                    Editable = "Manual Created";
                }
                field("Colour Description"; "Colour Description")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Colour Description.';
                }
                field("Size Run"; "Size Run")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size Run.';
                    Editable = "Manual Created";
                }
                field(Size; Size)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Size.';
                    Editable = "Manual Created";
                }
                field("Purchase Quantity"; "Purchase Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchase Quantity.';
                    Editable = false;
                }
                field("Purchase Outstanding Qty."; "Purchase Outstanding Qty.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Purchase Outstanding Qty.';
                    Editable = false;
                }
                field("Component Quantity"; "Component Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Component Quantity.';
                }
                field("Unit of Measure Code"; "Unit of Measure Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit of Measure Code.';
                    Editable = false;
                }
                field(Quantity; Quantity)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity.';
                }
                field("Outstanding Quantity"; "Outstanding Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Outstanding Quantity.';
                    Editable = false;
                }
                field("Quantity Provided"; "Quantity Provided")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity Provided.';
                    Editable = false;
                }
                field("Canceled Qty. to Provide"; "Canceled Qty. to Provide")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Canceled Qty. to Provide.';
                    Editable = false;
                    Visible = false;
                }
                field("Consumed Quantity"; "Consumed Quantity")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Consumed Quantity.';
                    Editable = false;
                }
                field("Quantity Provided not Consumed"; "Quantity Provided not Consumed")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity Provided not Consumed.';
                    Editable = false;
                }
                field("In Providing Document"; "In Providing Document")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the In Providing Document.';
                    Editable = false;
                    Visible = false;
                }
                field("Component Location Code"; "Component Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Component Location Code.';
                    Editable = false;
                    Visible = false;
                }
                field("Vendor Component Location Code"; "Vendor Component Location Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Vendor Component Location Code.';
                    Editable = false;
                    Visible = false;
                }
                field("Unit Cost (LCY)"; "Unit Cost (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Cost (LCY).';
                    Editable = false;
                }
                field("Unit Amount (LCY)"; "Unit Amount (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Amount (LCY).';
                    Editable = false;
                }
                field("Unit Cost last Invoice (LCY)"; "Unit Cost last Invoice (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Cost last Invoice (LCY).';
                    Editable = false;
                }
                field("Unit Amount last Invoice (LCY)"; "Unit Amount last Invoice (LCY)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Amount last Invoice (LCY).';
                    Editable = false;
                }
                field("Providing Date"; "Providing Date")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Providing Date.';
                    Editable = false;
                    Visible = false;
                }
                field("Manual changed"; "Manual changed")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Manual changed.';
                }
                field("Manual Created"; "Manual Created")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Manual Created.';
                    Editable = false;
                }
                field("Production BOM No."; "Production BOM No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Production BOM No.';
                    Editable = false;
                    Visible = false;
                }
                field("Production BOM Version Code"; "Production BOM Version Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Production BOM Version Code.';
                    Editable = false;
                    Visible = false;
                }
                field("Production BOM Line No."; "Production BOM Line No.")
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
                    // beterna MTH 06.07.18...
                    Clear(ProductionMgt_LC);
                    ProductionMgt_LC.CopyComponentLine(Rec, true);
                    // ...beterna MTH 06.07.18
                end;
            }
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
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        "Manual Created" := true;
    end;
}

