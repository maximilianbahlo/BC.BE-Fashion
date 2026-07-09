namespace BeTerna.Fashion.WAIRConnector;
using Microsoft.Inventory.Ledger;

query 5241083 "Item Stock Pr SKU and Loc"
{
    Access = Public;
    Permissions =
        tabledata "Item Ledger Entry" = r;
    Caption = 'Item Stock Per SKU and Location';

    elements
    {
        dataitem(Item_Ledger_Entry; "Item Ledger Entry")
        {
            DataItemTableFilter = Open = const(true), "Item No." = filter(<> ''), "Variant Code" = filter(<> ''), "Location Code" = filter(<> '');

            column(Item_No_; "Item No.")
            {
            }
            column(Variant_Code; "Variant Code")
            {
            }
            column(Location_Code; "Location Code")
            {
            }
            column(OnHandQuantity; "Remaining Quantity")
            {
                Method = Sum;
            }
        }
    }

}