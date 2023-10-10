/// <summary>
/// [factboxes]
/// Modules: 
/// </summary>
page 5232584 "BET FN Fashion Item Dtl Part"
{
    // BEDAV TK 07.12.12: Felder ergänzt
    //   Warehouse Value Sale
    //   Reduction (Expected)
    //   Reduction (Actual)
    // beterna KWE 26.07.2019 - Control1119402016() ItemFunctions_GC verwendet

    Caption = 'Item Details - BE-terna Fashion';
    PageType = CardPart;
    SourceTable = Item;

    layout
    {
        area(content)
        {
            group(Control1119402018)
            {
                ShowCaption = false;
                field(Inventory; Rec.Inventory)
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Inventory.';
                }
                field("Warehouse Value Sale"; Rec."BET FN Warehouse Value Sale")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Warehouse Value Sale.';
                }
                field("Reduction (Expected)"; Rec."BET FN Reduction Expected")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Expected Reduction.';
                }
                field("Reduction (Actual)"; Rec."BET FN Reduction Actual")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Actual Reduction.';
                }
                field("Qty. on Purch. Order"; Rec."Qty. on Purch. Order")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity assigned to Purchase Orders.';
                }
                field("Qty. on Sales Order"; Rec."Qty. on Sales Order")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Quantity assigned to Sales Orders.';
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
                field("Used Sizes"; ItemFunctions_GC.ItemSizesInText_FN(Rec."No."))
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the Used Sizes.';
                    Caption = 'Used Sizes';
                }
                field("No. of Variants"; Rec."BET FN No Of Variants")
                {
                    ApplicationArea = All;
                    Tooltip = 'Specifies the number of Item Variants.';
                    DrillDownPageID = "Item Variants";
                }
                field("No. of Lots"; Rec."BET FN No Of Lots")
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
        ItemFunctions_GC: Codeunit "BET FN Item Functions";
}

