/// <summary>
/// [sets]
/// Modules: 
/// </summary>
page 5079362 "BET FN Sets"
{
    ObsoleteState = Pending;
    ObsoleteReason = 'AB#49919: Pending removal - This module is no longer used.';
    ObsoleteTag = '28.4';
    ApplicationArea = All;
    UsageCategory = None;
    Caption = 'Sets';
    DataCaptionFields = "No.";
    PageType = ListPlus;
    SourceTable = Item;
    Extensible = true;
    Permissions = tabledata "BOM Component" = r;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                Editable = false;
                field("No."; Rec."No.")
                {
                    ToolTip = 'Specifies the No.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the Description.';
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ToolTip = 'Specifies the Item Category Code.';
                }
                field("No. of Size Runs"; Rec."BET FN No Of Size Runs")
                {
                }
                field("No. of Colours"; Rec."BET FN No Of Colours")
                {
                }
                field("No. of Variants"; Rec."BET FN No Of Variants")
                {
                    ToolTip = 'Specifies the number of Variants.';
                }
                field("Unit Cost"; Rec."Unit Cost")
                {
                    ToolTip = 'Specifies the Unit Cost.';
                }
                field("Standard Cost"; Rec."Standard Cost")
                {
                    ToolTip = 'Specifies the Standard Cost.';
                }
                field("Last Direct Cost"; Rec."Last Direct Cost")
                {
                    ToolTip = 'Specifies the Last Direct Cost.';
                }
                field("Unit Price"; Rec."Unit Price")
                {
                    ToolTip = 'Specifies the Unit Price.';
                }
                field("Profit %"; Rec."Profit %")
                {
                    ToolTip = 'Specifies the Profit %.';
                }
            }
            part(Control13; "BET FN BOM Subpage")
            {
                ObsoleteState = Pending;
                ObsoleteReason = 'AB#49919: Pending removal - This module is no longer used.';
                ObsoleteTag = '28.4';
                SubPageLink = "Parent Item No." = field("No.");
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group("&Set")
            {
                Caption = 'Set';
                action("Set Variants")
                {
                    Caption = 'Set Variants';
                    ToolTip = 'Set Variants';
                    Image = ItemVariant;
                    RunObject = page "Item Variants";
                    RunPageLink = "Item No." = field("No.");
                }
            }
        }
        area(Processing)
        {
            group("F&unctions")
            {
                Caption = 'Functions';
                action("Calculate Set Unit Cost")
                {
                    Caption = 'Calculate Set Unit Cost';
                    ToolTip = 'Calculate Set Unit Cost';
                    Image = CalculateCost;

                    trigger OnAction()
                    var
                        BOMComponent_LT: Record "BOM Component";
                        CalcSetUnitCostNotPossibleErr: Label 'Calculate Set Unit Cost is not possible, if more then one Parent Variant exists.';
                    begin
                        BOMComponent_LT.Reset();
                        BOMComponent_LT.SetRange("Parent Item No.", Rec."No.");
                        if BOMComponent_LT.Find('-') then begin
                            BOMComponent_LT.SetFilter("BET FN Parent Variant Code", '<>%1', BOMComponent_LT."BET FN Parent Variant Code");
                            if not BOMComponent_LT.IsEmpty() then
                                Error(CalcSetUnitCostNotPossibleErr)
                            else
                                CalculateStdCost_GC.CalcItem(Rec."No.", true);
                        end;
                    end;
                }
            }
        }
    }

    var
        CalculateStdCost_GC: Codeunit "Calculate Standard Cost";
}

