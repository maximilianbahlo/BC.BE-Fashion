/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5232577 "BET FN Model Variants FactB"
{
    // beterna KWE 26.07.2019 - Control1117300012() ItemFunctions_GC verwendet

    Caption = 'Model Variants';
    PageType = CardPart;
    SourceTable = Item;
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            field("No. of Variants"; Rec."BET FN No Of Variants")
            {
                ToolTip = 'Specifies the number of Variants.';
                DrillDownPageId = "Item Variants";
            }
            field("No. of Colours"; Rec."BET FN No Of Colours")
            {
                ToolTip = 'Specifies the number of Colours.';
                DrillDownPageId = "BET FN Model Assigned Colours";
            }
            field("Nos. of Washing Labels"; Rec."BET FN No Of Washing Labels")
            {
                ToolTip = 'Specifies the number of Washing Labels.';
            }
            field("No. of Size Runs"; Rec."BET FN No Of Size Runs")
            {
                ToolTip = 'Specifies the number of Size Runs.';
            }
            field("Used Sizes"; ItemFunctions_GC.ItemSizesInText_FN(Rec."No."))
            {
                ToolTip = 'Specifies the Used Sizes.';
                Caption = 'Used Sizes';
            }
        }
    }

    actions
    {
    }

    var
        ItemFunctions_GC: Codeunit "BET FN Item Functions";
}

