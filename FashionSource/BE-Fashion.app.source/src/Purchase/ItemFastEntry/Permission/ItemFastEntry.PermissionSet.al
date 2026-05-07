namespace BeTerna.Fashion.Inventory.ItemFastEntry.Permission;

using BeTerna.Fashion.Inventory.ItemFastEntry.Document;
using BeTerna.Fashion.Inventory.ItemFastEntry.Setup;

permissionset 5079204 "Item Fast Entry"
{
    Caption = 'Item Fast Entry', MaxLength = 30;
    Assignable = true;
    Access = Public;

    Permissions =
        table "Item Fast Entry Setup" = x,
        tabledata "Item Fast Entry Setup" = rim,
        page "Item Fast Entry Setup" = x,
        page "Item Fast Entry" = x;
}