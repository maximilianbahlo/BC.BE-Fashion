/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5232562 "BET FN Sales Info Pane FN Mgt"
{


    /// <summary>
    /// GetItem.
    /// </summary>
    /// <param name="SalesLine_PT">VAR Record "Sales Line".</param>
    /// <param name="Item_PT">VAR Record Item.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure GetItem(var SalesLine_PT: Record "Sales Line"; var Item_PT: Record Item): Boolean
    begin
        // beterna KWE 22.07.2019
        // Artikel holen
        // Übernommen aus TAB27 "Item" GetItem()
        if (SalesLine_PT.Type <> SalesLine_PT.Type::Item) or (SalesLine_PT."No." = '') then
            exit(false);

        if SalesLine_PT."No." <> Item_PT."No." then
            Item_PT.Get(SalesLine_PT."No.");
        exit(true);

    end;

    /// <summary>
    /// LookupItem_FN.
    /// </summary>
    /// <param name="SalesLine">VAR Record "Sales Line".</param>
    /// <param name="Item">Record Item.</param>
    /// <param name="IsHandled">VAR Boolean.</param>
    procedure LookupItem_FN(var SalesLine: Record "Sales Line"; Item: Record Item; var IsHandled: Boolean)
    var
        ItemFunctions_LC: Codeunit "BET FN Item Functions";
    begin
        // beterna KWE 22.07.2019
        // Item Details öffnen
        SalesLine.TestField(Type, SalesLine.Type::Item);
        SalesLine.TestField("No.");
        GetItem(SalesLine, Item);
        ItemFunctions_LC.OpenItemDetailsPage(Item);
        IsHandled := true;
    end;
}

