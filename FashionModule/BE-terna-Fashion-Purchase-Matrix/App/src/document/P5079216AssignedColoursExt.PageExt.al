namespace BeTerna.Fashion.Purchase.OrderMatrix.Document;

pageextension 5618868 "P5079216 AssignedColours Ext" extends "BET FN Assigned Colours"
{
    internal procedure SetSelection(var BETFNColoursAssigned: Record "BET FN Colours Assigned")
    begin
        CurrPage.SetSelectionFilter(BETFNColoursAssigned);
    end;
}