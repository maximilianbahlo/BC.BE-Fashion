/// <summary>
/// [pullback]
/// </summary>
report 5594101 "BET FN Pull Back Get Item"
{
    UsageCategory = None;
    Caption = 'Pull Back Get Item Colour';
    ProcessingOnly = true;
    Extensible = true;
    Permissions = tabledata Item = r;

    dataset
    {
        dataitem(Item; Item)
        {
            DataItemTableView = sorting("No.");
            RequestFilterFields = "BET FN Collection", "No.", "No. 2", "BET FN Colour Filter", "BET FN Season Filter", "Vendor No.";

            trigger OnPreDataItem()
            begin
                RunOk_G := true;
                CurrReport.Break();
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(Content)
            {
                field(AllowItemsWithNOS_G2; AllowItemsWithNOS_G)
                {
                    ApplicationArea = All;
                    Caption = 'Allow Items with NOS';
                    ToolTip = 'Specifies the Allow Items with NOS.';
                }
                field(AllowItemsWithKeepInStock_G2; AllowItemsWithKeepInStock_G)
                {
                    ApplicationArea = All;
                    Caption = 'Allow Item Colours with Keep In Stock Qty.';
                    ToolTip = 'Specifies the Allow Item Colours with Keep In Stock Qty..';
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        AllowItemsWithKeepInStock_G: Boolean;
        AllowItemsWithNOS_G: Boolean;
        RunOk_G: Boolean;

    procedure GetItemFilter(var Item_PT: Record Item): Boolean
    begin
        Clear(Item_PT);
        Item_PT.CopyFilters(Item);
        exit(RunOk_G);
    end;

    procedure AllowItemsWithNOS(): Boolean
    begin
        exit(AllowItemsWithNOS_G);
    end;

    procedure AllowItemsWithKeepInStock(): Boolean
    begin
        exit(AllowItemsWithKeepInStock_G);
    end;
}

