page 5079362 Sets
{
    Caption = 'Sets';
    DataCaptionFields = "No.";
    PageType = ListPlus;
    SourceTable = Item;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                Editable = false;
                field("No."; "No.")
                {
                }
                field(Description; Description)
                {
                }
                field("Item Category Code"; "Item Category Code")
                {
                }
                field("No. of Size Runs"; "No. of Size Runs")
                {
                }
                field("No. of Colours"; "No. of Colours")
                {
                }
                field("No. of Variants"; "No. of Variants")
                {
                }
                field("Unit Cost"; "Unit Cost")
                {
                }
                field("Standard Cost"; "Standard Cost")
                {
                }
                field("Last Direct Cost"; "Last Direct Cost")
                {
                }
                field("Unit Price"; "Unit Price")
                {
                }
                field("Profit %"; "Profit %")
                {
                }
            }
            part(Control13; "Bill of Materials Subform")
            {
                SubPageLink = "Parent Item No." = FIELD("No.");
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Set")
            {
                Caption = '&Set';
                action("Set Variants")
                {
                    Caption = 'Set Variants';
                    RunObject = Page "Item Variants";
                    RunPageLink = "Item No." = FIELD("No.");
                    RunPageView = SORTING("Item No.", "Size Run", Size, Colour);
                }
            }
        }
        area(processing)
        {
            group("F&unctions")
            {
                Caption = 'F&unctions';
                action("Calculate Set Unit Cost")
                {
                    Caption = 'Calculate Set Unit Cost';

                    trigger OnAction()
                    var
                        BOMComponent_LT: Record "BOM Component";
                        CalcSetUnitCostNotPossibleErr: Label 'Calculate Set Unit Cost is not possible, if more then one Parent Variant exists.';
                    begin
                        BOMComponent_LT.Reset();
                        BOMComponent_LT.SetRange("Parent Item No.", "No.");
                        if BOMComponent_LT.Find('-') then begin
                            BOMComponent_LT.SetFilter("Parent Variant Code", '<>%1', BOMComponent_LT."Parent Variant Code");
                            if not BOMComponent_LT.IsEmpty() then
                                Error(CalcSetUnitCostNotPossibleErr)
                            else
                                CalculateStdCost_GC.CalcItem("No.", true);
                        end;
                    end;
                }
            }
        }
    }

    var
        CalculateStdCost_GC: Codeunit "Calculate Standard Cost";
}

