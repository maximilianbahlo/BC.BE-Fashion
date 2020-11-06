/// <summary>
/// [factboxes]
/// Modules: 
/// </summary>
page 5232584 "Fashion Item Detail Part"
{
    // BEDAV TK 07.12.12: Felder ergänzt
    //   Warehouse Value Sale
    //   Reduction (Expected)
    //   Reduction (Actual)
    // beterna KWE 26.07.2019 - Control1119402016() ItemFunctions_GC verwendet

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
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory.';
                }
                field("Warehouse Value Sale"; "Warehouse Value Sale")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Warehouse Value Sale.';
                }
                field("Reduction (Expected)"; "Reduction (Expected)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Expected Reduction.';
                }
                field("Reduction (Actual)"; "Reduction (Actual)")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Actual Reduction.';
                }
                field("Qty. on Purch. Order"; "Qty. on Purch. Order")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity assigned to Purchase Orders.';
                }
                field("Qty. on Sales Order"; "Qty. on Sales Order")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity assigned to Sales Orders.';
                }
                field("No. of Size Runs"; "No. of Size Runs")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Size Runs.';
                }
                field("No. of Colours"; "No. of Colours")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Colours.';
                }
                field("Used Sizes"; ItemFunctions_GC.ItemSizesInText_FN("No."))
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Used Sizes.';
                    Caption = 'Used Sizes';
                }
                field("No. of Variants"; "No. of Variants")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Item Variants.';
                    DrillDownPageID = "Item Variants";
                }
                field("No. of Lots"; "No. of Lots")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Lots.';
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

