/// <summary>
/// [sets]
/// Modules: 
/// </summary>
page 5079362 "BET FN Sets"
{
    ApplicationArea = All;
    UsageCategory = Lists;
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
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the No.';
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Description.';
                }
                field("Item Category Code"; Rec."Item Category Code")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Item Category Code.';
                }
                field("No. of Size Runs"; Rec."BET FN No Of Size Runs")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Size Runs.';
                }
                field("No. of Colours"; Rec."BET FN No Of Colours")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Colours.';
                }
                field("No. of Variants"; Rec."BET FN No Of Variants")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Variants.';
                }
                field("Unit Cost"; Rec."Unit Cost")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Cost.';
                }
                field("Standard Cost"; Rec."Standard Cost")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Standard Cost.';
                }
                field("Last Direct Cost"; Rec."Last Direct Cost")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Last Direct Cost.';
                }
                field("Unit Price"; Rec."Unit Price")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Unit Price.';
                }
                field("Profit %"; Rec."Profit %")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Profit %.';
                }
            }
            part(Control13; "BET FN BOM Subpage")
            {
                ApplicationArea = All;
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
                    ApplicationArea = All;
                    Caption = 'Set Variants';
                    Tooltip = 'Set Variants';
                    Image = ItemVariant;
                    RunObject = Page "Item Variants";
                    RunPageLink = "Item No." = FIELD("No.");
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
                    ApplicationArea = All;
                    Caption = 'Calculate Set Unit Cost';
                    Tooltip = 'Calculate Set Unit Cost';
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

