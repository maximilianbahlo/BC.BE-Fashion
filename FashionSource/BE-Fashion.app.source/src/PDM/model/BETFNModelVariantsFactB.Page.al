/// <summary>
/// [fn-core]
/// Modules: 
/// </summary>
page 5232577 "BET FN Model Variants FactB"
{

    Caption = 'Model Variants';
    PageType = CardPart;
    SourceTable = Item;
    ApplicationArea = All;
    Extensible = true;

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
                DrillDownPageId = "BET FN Model Assigned Colours";
            }
            field("Nos. of Washing Labels"; Rec."BET FN No Of Washing Labels")
            {
            }
            field("No. of Size Runs"; Rec."BET FN No Of Size Runs")
            {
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
        area(Processing)
        {
            action("BET FN Create &Variants")
            {
                ApplicationArea = All;
                Caption = 'Create Variants';
                ToolTip = 'Create Variants';
                Image = Add;

                trigger OnAction()
                begin
                    ItemFunctions_GC.OpenCreateVariants(Rec."No.");
                end;
            }
        }
    }

    var
        ItemFunctions_GC: Codeunit "BET FN Item Functions";
}

