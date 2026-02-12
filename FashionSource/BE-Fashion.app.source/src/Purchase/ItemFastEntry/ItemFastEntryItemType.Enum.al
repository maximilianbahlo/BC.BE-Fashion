namespace BeTerna.Fashion.Inventory.ItemFastEntry;
using BeTerna.Fashion.Inventory.ItemFastEntry.Document;

enum 5079368 "Item Fast Entry Item Type" implements "I Item Fast Entry", "I Item Fast Entry Colour", "I Item Fast Entry Variant"
{
    Extensible = true;
    Access = Public;
    Caption = 'Item Fast Entry Item Type';

    DefaultImplementation =
        "I Item Fast Entry" = "Item Fast Entry Default",
        "I Item Fast Entry Colour" = "Item Fast Entry Colour Default",
        "I Item Fast Entry Variant" = "Item Fast Entry Var Default";

    UnknownValueImplementation =
        "I Item Fast Entry" = "Item Fast Entry Default",
        "I Item Fast Entry Colour" = "Item Fast Entry Colour Default",
        "I Item Fast Entry Variant" = "Item Fast Entry Var Default";

    value(0; "BE-Fashion")
    {
        Caption = 'BE-Fashion', Locked = true;
        Implementation =
            "I Item Fast Entry" = "Item Fast Entry Default",
            "I Item Fast Entry Colour" = "Item Fast Entry Colour Default",
            "I Item Fast Entry Variant" = "Item Fast Entry Var Default";
    }
}