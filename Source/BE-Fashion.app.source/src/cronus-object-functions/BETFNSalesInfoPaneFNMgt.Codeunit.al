/// <summary>
/// [cronus-object-functions]
/// Modules: 
/// </summary>
codeunit 5232562 "BET FN Sales Info Pane FN Mgt"
{
    // beterna SKe 19.09.2019 - created.


    trigger OnRun()
    begin
    end;

    [Scope('OnPrem')]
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

    [Scope('OnPrem')]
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

