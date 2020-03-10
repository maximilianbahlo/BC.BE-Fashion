page 5232584 "Fashion Item Detail Part"
{
    // BEDAV TK 07.12.12: Felder ergänzt
    //   Warehouse Value Sale
    //   Reduction (Expected)
    //   Reduction (Actual)
    // beterna KWE 26.07.2019 - Control1119402016() ItemFunctions_GC verwendet

    // Caption = 'Fashion Item Detail Part';
    Caption = 'Item Details - BE-Fashion';
    PageType = CardPart;
    SourceTable = Item;

    layout
    {
        area(content)
        {
            group(Control1119402018)
            {
                ShowCaption = false;
                field(Inventory; Inventory)
                {
                }
                field("Warehouse Value Sale"; "Warehouse Value Sale")
                {
                }
                field("Reduction (Expected)"; "Reduction (Expected)")
                {
                }
                field("Reduction (Actual)"; "Reduction (Actual)")
                {
                }
                field("Qty. on Purch. Order"; "Qty. on Purch. Order")
                {
                }
                field("Qty. on Sales Order"; "Qty. on Sales Order")
                {
                }
                field("No. of Size Runs"; "No. of Size Runs")
                {
                }
                field("No. of Colours"; "No. of Colours")
                {
                }
                field("Used Sizes"; ItemFunctions_GC.ItemSizesInText_FN("No."))
                {
                    Caption = 'Used Sizes';
                }
                field("No. of Variants"; "No. of Variants")
                {
                    DrillDownPageID = "Item Variants";
                }
                field("No. of Lots"; "No. of Lots")
                {
                }
            }
        }
    }

    actions
    {
    }

    var
        ItemFunctions_GC: Codeunit "Item Functions";
}

