/// <summary>
/// [cronus-page-extensions]
/// Modules: 
/// </summary>
pageextension 5079267 "BET FN Item Lookup Ext" extends "Item Lookup"
{

    layout
    {
        addafter("No.")
        {
            field("BET FN No. 2"; Rec."No. 2")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the number of the item.';
            }
        }
    }
    /// <summary>
    /// BETFN_GetSelectionFilterItemNo2.
    /// </summary>
    /// <returns>Return value of type Text.</returns>
    procedure BETFN_GetSelectionFilterItemNo2(): Text
    var
        Item: Record Item;
        BETFNSelctnFltrMgtFuncs: Codeunit "BET FN Selctn Fltr Mgt Funcs";
    begin
        CurrPage.SetSelectionFilter(Item);
        exit(BETFNSelctnFltrMgtFuncs.GetSelectionFilter(Item, Item.FieldNo("No. 2")));
    end;

    /// <summary>
    /// BETFN_GetSelectionFilterVendorItemNo.
    /// </summary>
    /// <returns>Return value of type Text.</returns>
    procedure BETFN_GetSelectionFilterVendorItemNo(): Text
    var
        Item: Record Item;
        BETFNSelctnFltrMgtFuncs: Codeunit "BET FN Selctn Fltr Mgt Funcs";
    begin
        CurrPage.SetSelectionFilter(Item);
        exit(BETFNSelctnFltrMgtFuncs.GetSelectionFilter(Item, Item.FieldNo("Vendor Item No.")));
    end;

}
