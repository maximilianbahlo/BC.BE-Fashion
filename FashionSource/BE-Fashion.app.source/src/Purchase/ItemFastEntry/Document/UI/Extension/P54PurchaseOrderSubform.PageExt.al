namespace BeTerna.Fashion.Inventory.ItemFastEntry.Document;

using Microsoft.Inventory.Item;
using Microsoft.Purchases.Document;

pageextension 5079273 "P54 Purchase Order Subform" extends "Purchase Order Subform"
{
    actions
    {
        addafter(SelectMultiItems)
        {
            action("BET FN Item Fast Entry")
            {
                AccessByPermission = tabledata Item = rim;
                ApplicationArea = All;
                Caption = 'Item Fast Entry';
                Image = Item;
                ToolTip = 'Open the Item Fast Entry page to create an item.';
                Enabled = (Rec.Type = Rec.Type::Item) and (Rec."No." = '');

                trigger OnAction()
                var
                    ItemFastEntryMgt: Codeunit "Item Fast Entry Mgt";
                begin
                    ItemFastEntryMgt.OpenItemFastEntryPageFromPurchaseOrderLine(Rec);
                end;
            }
        }
    }
}