query 5079221 "BET FN Comp. Prov. Inventory"
{
    Caption = 'Component Providing Inventory ';
    QueryType = Normal;
    Access = Public;
    Permissions =
        tabledata "Item Ledger Entry" = r;

    elements
    {
        dataitem(ItemLedgerEntry; "Item Ledger Entry")
        {
            filter(LotNoFilter; "Lot No.")
            {
            }
            column(ItemNo; "Item No.")
            {
            }
            column(VariantCode; "Variant Code")
            {
            }
            column(LocationCode; "Location Code")
            {
            }
            column(Quantity; Quantity)
            {
                Method = Sum;
            }
        }
    }

    trigger OnBeforeOpen()
    begin

    end;
}
