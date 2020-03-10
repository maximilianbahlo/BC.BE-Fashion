page 5407831 "Purchase Component SubPage"
{
    // beterna MTH 25.07.18 KBS

    Caption = 'Component Line';
    PageType = ListPart;
    SourceTable = "Purchase Component Line";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Item No."; "Item No.")
                {
                    Editable = "Manual Created";
                }
                field("Item No. 2"; "Item No. 2")
                {
                    Editable = false;
                }
                field(Description; Description)
                {
                    Editable = false;
                }
                field("Variant Code"; "Variant Code")
                {
                    Editable = "Manual Created";
                    Visible = false;
                }
                field("Colour Code"; "Colour Code")
                {
                    Editable = "Manual Created";
                }
                field("Colour Description"; "Colour Description")
                {
                }
                field("Size Run"; "Size Run")
                {
                    Editable = "Manual Created";
                }
                field(Size; Size)
                {
                    Editable = "Manual Created";
                }
                field("Purchase Quantity"; "Purchase Quantity")
                {
                    Editable = false;
                }
                field("Purchase Outstanding Qty."; "Purchase Outstanding Qty.")
                {
                    Editable = false;
                }
                field("Component Quantity"; "Component Quantity")
                {
                }
                field("Unit of Measure Code"; "Unit of Measure Code")
                {
                    Editable = false;
                }
                field(Quantity; Quantity)
                {
                }
                field("Outstanding Quantity"; "Outstanding Quantity")
                {
                    Editable = false;
                }
                field("Quantity Provided"; "Quantity Provided")
                {
                    Editable = false;
                }
                field("Canceled Qty. to Provide"; "Canceled Qty. to Provide")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Consumed Quantity"; "Consumed Quantity")
                {
                    Editable = false;
                }
                field("Quantity Provided not Consumed"; "Quantity Provided not Consumed")
                {
                    Editable = false;
                }
                field("In Providing Document"; "In Providing Document")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Component Location Code"; "Component Location Code")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Vendor Component Location Code"; "Vendor Component Location Code")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Unit Cost (LCY)"; "Unit Cost (LCY)")
                {
                    Editable = false;
                }
                field("Unit Amount (LCY)"; "Unit Amount (LCY)")
                {
                    Editable = false;
                }
                field("Unit Cost last Invoice (LCY)"; "Unit Cost last Invoice (LCY)")
                {
                    Editable = false;
                }
                field("Unit Amount last Invoice (LCY)"; "Unit Amount last Invoice (LCY)")
                {
                    Editable = false;
                }
                field("Providing Date"; "Providing Date")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Manual changed"; "Manual changed")
                {
                }
                field("Manual Created"; "Manual Created")
                {
                    Editable = false;
                }
                field("Production BOM No."; "Production BOM No.")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Production BOM Version Code"; "Production BOM Version Code")
                {
                    Editable = false;
                    Visible = false;
                }
                field("Production BOM Line No."; "Production BOM Line No.")
                {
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
                Caption = 'Copy Line';
                Image = CopyBOMHeader;

                trigger OnAction()
                var
                    ProductionMgt_LC: Codeunit "Purchase Component Mgt.";
                begin
                    // beterna MTH 06.07.18...
                    Clear(ProductionMgt_LC);
                    ProductionMgt_LC.CopyComponentLine(Rec, true);
                    // ...beterna MTH 06.07.18
                end;
            }
            action(CompLines)
            {
                Caption = 'Component Providing Lines';
                Image = Line;
                RunObject = Page "Component Providing Lines";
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

