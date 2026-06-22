namespace BeTerna.Fashion.Purchase.OrderMatrix.Document;

using Microsoft.Inventory.Location;

pageextension 5618864 "Location List" extends "Location List"
{

    internal procedure SetSelection(var Location: Record Location)
    begin
        CurrPage.SetSelectionFilter(Location);
    end;
}
