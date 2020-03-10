page 5232577 "Model Variants FactBox"
{
    // beterna KWE 26.07.2019 - Control1117300012() ItemFunctions_GC verwendet

    Caption = 'Model Variants';
    PageType = CardPart;
    SourceTable = Item;

    layout
    {
        area(content)
        {
            field("No. of Variants"; "No. of Variants")
            {
                DrillDownPageID = "Item Variants";
            }
            field("No. of Colours"; "No. of Colours")
            {
                DrillDownPageID = "Model Assigned Colours";
            }
            field("Nos. of Washing Labels"; "Nos. of Washing Labels")
            {
            }
            field("No. of Size Runs"; "No. of Size Runs")
            {
            }
            field("Used Sizes"; ItemFunctions_GC.ItemSizesInText_FN("No."))
            {
                Caption = 'Used Sizes';
            }
        }
    }

    actions
    {
    }

    var
        ItemFunctions_GC: Codeunit "Item Functions";
}

